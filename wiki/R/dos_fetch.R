# Polite fetching for the State Department organization section (D-005). Never run by the
# build: a session calls dos_fetch() by hand, phase by phase. Rules (CLAUDE.md):
#   - cache every file in data/raw/ and record it in data/registry/sources.csv with its
#     retrieval date and SHA-256 hash;
#   - never download a file that is already cached unless refresh = TRUE;
#   - wait at least dos_min_gap seconds between requests to the same host;
#   - if a site refuses scripts, stop and say so, so the owner can download the file by hand
#     and register it with dos_register_local().

dos_min_gap <- 5

# when each host was last asked, for the rate limit
dos_last_hit <- new.env()

dos_wait_for <- function(host) {
  last <- dos_last_hit[[host]]
  if (!is.null(last)) {
    gap <- dos_min_gap - as.numeric(difftime(Sys.time(), last, units = "secs"))
    if (gap > 0) Sys.sleep(gap)
  }
  assign(host, Sys.time(), envir = dos_last_hit)
}

# a file name in data/raw/ from the source id and the url's extension
dos_raw_path <- function(source_id, url) {
  ext <- tolower(tools::file_ext(sub("[?#].*$", "", url)))
  if (!nzchar(ext) || nchar(ext) > 5) ext <- "html"
  file.path(dos_dir$raw, paste0(source_id, ".", ext))
}

dos_sha256 <- function(path) as.character(openssl::sha256(file(path, open = "rb")))

# add or replace one row of sources.csv
dos_upsert_source <- function(row) {
  s <- dos_read("sources")
  s <- dplyr::bind_rows(dplyr::filter(s, source_id != row$source_id), tibble::as_tibble(row))
  s <- dplyr::arrange(s, source_id)
  readr::write_csv(s[dos_columns$sources], dos_paths[["sources"]], na = "")
  invisible(s)
}

# Fetch url into data/raw/ as source_id and record it. Returns the local path. Stops, with
# the url, when the site refuses (401, 403, 429) or answers with a challenge page instead of
# the document.
dos_fetch <- function(url, source_id, title, issuing_body, version_or_ct = NA_character_, refresh = FALSE) {
  stopifnot(grepl("^[a-z0-9][a-z0-9_.-]*$", source_id))
  s <- dos_read("sources")
  have <- s[s$source_id == source_id, ]
  if (nrow(have) && !refresh && !is.na(have$local_path) && file.exists(have$local_path)) {
    message("Cached: ", source_id, " (", have$retrieved_date, "); not downloaded again.")
    return(invisible(have$local_path))
  }
  dir.create(dos_dir$raw, recursive = TRUE, showWarnings = FALSE)
  dos_wait_for(httr2::url_parse(url)$hostname)
  resp <- httr2::request(url) |>
    httr2::req_user_agent(dos_user_agent) |>
    httr2::req_retry(max_tries = 2, backoff = \(i) 30) |>
    httr2::req_error(is_error = \(r) FALSE) |>
    httr2::req_perform()
  status <- httr2::resp_status(resp)
  body <- httr2::resp_body_raw(resp)
  challenge <- status < 400 && grepl("text/html", httr2::resp_content_type(resp)) &&
    grepl("(captcha|access denied|request blocked|enable javascript)", tolower(rawToChar(utils::head(body, 20000))))
  if (status %in% c(401, 403, 429) || challenge) {
    stop("The site refused a script for ", url, " (HTTP ", status, if (challenge) ", challenge page", ").\n",
         "Download it by hand, then register it with dos_register_local(\"<file>\", \"", source_id, "\", url = \"", url, "\", ...).")
  }
  if (status >= 400) stop("HTTP ", status, " for ", url)
  path <- dos_raw_path(source_id, url)
  writeBin(body, path)
  dos_upsert_source(list(source_id = source_id, title = title, issuing_body = issuing_body, url = url,
                         retrieved_date = format(Sys.Date()), version_or_ct = version_or_ct,
                         local_path = path, sha256 = dos_sha256(path)))
  message("Fetched: ", source_id, " -> ", path)
  invisible(path)
}

# Register a file the owner downloaded by hand: copy it into data/raw/ and record it.
dos_register_local <- function(file, source_id, url, title, issuing_body, version_or_ct = NA_character_,
                               retrieved_date = format(Sys.Date())) {
  stopifnot(file.exists(file), grepl("^[a-z0-9][a-z0-9_.-]*$", source_id))
  dir.create(dos_dir$raw, recursive = TRUE, showWarnings = FALSE)
  path <- dos_raw_path(source_id, file)
  file.copy(file, path, overwrite = TRUE)
  dos_upsert_source(list(source_id = source_id, title = title, issuing_body = issuing_body, url = url,
                         retrieved_date = retrieved_date, version_or_ct = version_or_ct,
                         local_path = path, sha256 = dos_sha256(path)))
  invisible(path)
}
