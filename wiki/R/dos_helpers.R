# State Department organization section (D-005): vocabularies, loaders, and link builders for
# the registry in data/registry/. Functions carry a dos_ prefix so they never clash with the
# wiki's own helpers (load_units() there means study units). Rules and the data model are in
# CLAUDE_README.md, "State Department organization section".

dos_dir <- list(registry = "data/registry", review = "data/review", raw = "data/raw")

# a generic client name for requests; never the owner's name or email
dos_user_agent <- "foreign-affairs-wiki research script (polite, cached)"

# columns of each registry and review file, in order; the files must have exactly these
dos_columns <- list(
  units = c("unit_id", "office_symbol", "official_name", "short_name", "unit_level", "unit_category",
            "parent_id", "family", "head_title", "senate_confirmed", "status", "successor_id",
            "fam_section", "fam_ct", "functions_summary", "source_ids", "unit_scope", "post_id",
            "agency", "functional_parent_id", "com_authority", "as_of", "notes", "reorg_tier",
            "reorg_instrument", "functions_movable_admin"),
  authorities = c("unit_id", "authority_type", "citation", "public_law", "url", "pinpoint_note",
                  "source_id"),
  amendment_targets = c("unit_id", "target_role", "act_name", "act_section", "usc_cite",
                        "usc_positive_law", "drafter_cite", "operative_text", "amendment_action",
                        "enacted_by", "expires", "comps_url", "usc_url", "source_id"),
  sources = c("source_id", "title", "issuing_body", "url", "retrieved_date", "version_or_ct",
              "local_path", "sha256"),
  # controlled values that must come from a source (unit levels from 1 FAM 010, families from
  # the current organization); a field with no rows here is not checked yet
  vocab = c("field", "value", "label", "source_id", "notes"),
  conflicts = c("item", "field", "value_a", "source_a", "value_b", "source_b", "noted", "resolution"),
  unverified = c("item", "field", "value", "source_id", "reason", "noted")
)

# where each file lives
dos_paths <- c(
  units = "data/registry/units.csv", authorities = "data/registry/authorities.csv",
  amendment_targets = "data/registry/amendment_targets.csv", sources = "data/registry/sources.csv",
  vocab = "data/registry/vocab.csv", conflicts = "data/review/conflicts.csv",
  unverified = "data/review/unverified.csv"
)

# vocabularies fixed by the data model itself (not facts about the Department)
dos_status        <- c("active", "abolished", "merged", "renamed", "unverified")
dos_authority     <- c(establishing_statute = "Establishing statute", functional_statute = "Functional statute",
                       delegation_of_authority = "Delegation of authority", executive_order = "Executive order",
                       regulation = "Regulation", fam = "Foreign Affairs Manual", administrative = "Administrative")
dos_tiers         <- c(`1` = "Statutory position or bureau in 22 U.S.C. 2651a",
                       `2` = "Established by another statute",
                       `3` = "Named or funded in appropriations law",
                       `4` = "Created under the Secretary's general authority",
                       `5` = "Whole agency")
dos_scope         <- c("domestic", "post")
dos_target_role   <- c("primary", "conforming")
dos_tristate      <- c("TRUE", "FALSE", "unknown")

# read one file as all-character columns, with blanks as NA; a missing file is an error,
# because the scaffold creates every file with its header
dos_read <- function(name) {
  path <- dos_paths[[name]]
  if (!file.exists(path)) stop("Missing ", path, "; the registry files must exist, even empty.")
  x <- readr::read_csv(path, col_types = readr::cols(.default = readr::col_character()), na = c("", "NA"),
                       progress = FALSE)
  if (!identical(names(x), dos_columns[[name]])) {
    stop(path, " has columns ", paste(names(x), collapse = ", "), "; expected ",
         paste(dos_columns[[name]], collapse = ", "), ".")
  }
  x
}

# the whole registry and review set as a named list of tibbles
dos_load <- function() purrr::set_names(names(dos_paths)) |> purrr::map(dos_read)

# write an empty file with the right header, without touching a file that exists
dos_init_file <- function(name) {
  path <- dos_paths[[name]]
  if (file.exists(path)) return(invisible(FALSE))
  dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE)
  writeLines(paste(dos_columns[[name]], collapse = ","), path)
  invisible(TRUE)
}

# split a semicolon-separated field into its parts
dos_split <- function(x) {
  x <- dplyr::coalesce(x, "")
  purrr::map(strsplit(x, ";", fixed = TRUE), \(p) stringr::str_trim(p[nzchar(stringr::str_trim(p))]))
}

# link builders --------------------------------------------------------------------------------

# "22 U.S.C. 2651a(b)(3)" -> the section's page at the Law Revision Counsel (current release)
dos_usc_url <- function(cite) {
  m <- stringr::str_match(dplyr::coalesce(cite, ""), "^(\\d+) U\\.S\\.C\\. (\\d+[a-z0-9-]*)")
  dplyr::if_else(is.na(m[, 1]), NA_character_,
                 paste0("https://uscode.house.gov/us/usc/119-120/t", m[, 2], "/s", m[, 3], "/"))
}

# "22 CFR 5.1" or "22 CFR Part 5" -> eCFR
dos_cfr_url <- function(cite) {
  cite <- dplyr::coalesce(cite, "")
  sec  <- stringr::str_match(cite, "^(\\d+) CFR (\\d+)\\.(\\d+)")
  part <- stringr::str_match(cite, "^(\\d+) CFR [Pp]art (\\d+)")
  dplyr::case_when(
    !is.na(sec[, 1])  ~ paste0("https://www.ecfr.gov/current/title-", sec[, 2], "/section-", sec[, 3], ".", sec[, 4]),
    !is.na(part[, 1]) ~ paste0("https://www.ecfr.gov/current/title-", part[, 2], "/part-", part[, 3]),
    .default = NA_character_
  )
}

# "Pub. L. 117-263" or "117-263" -> GovInfo's link service, which scripts can check
dos_plaw_url <- function(public_law) {
  m <- stringr::str_match(dplyr::coalesce(public_law, ""), "(\\d+)-(\\d+)")
  dplyr::if_else(is.na(m[, 1]), NA_character_,
                 paste0("https://www.govinfo.gov/link/plaw/", m[, 2], "/public/", m[, 3]))
}

# "1 FAM 241" -> the chapter page. The pattern is the plan's and is to be confirmed against the
# live site in Phase 2 before any page relies on it
dos_fam_url <- function(fam_section) {
  m <- stringr::str_match(dplyr::coalesce(fam_section, ""), "^(\\d+) FAM (\\d+)")
  dplyr::if_else(is.na(m[, 1]), NA_character_,
                 sprintf("https://fam.state.gov/fam/%02dfam/%02dfam%04d.html",
                         as.integer(m[, 2]), as.integer(m[, 2]), as.integer(m[, 3])))
}

# the best link for an authority row: its own url, else one built from the citation
dos_authority_url <- function(citation, url, public_law = NA_character_) {
  dplyr::coalesce(url, dos_usc_url(citation), dos_cfr_url(citation), dos_fam_url(citation),
                  dos_plaw_url(public_law))
}
