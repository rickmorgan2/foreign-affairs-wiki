# Validation for the State Department organization registry (D-005). dos_validate() returns a
# character vector of problems, empty when all is well; the build stops on any problem. The
# rules are the "Validation" list in CLAUDE_README.md. An empty registry passes, so the checks
# can run on every build from Phase 1 on. Link checks are separate (dos_check_links(), rate
# limited) and are not part of the build.

dos_validate <- function(reg = dos_load()) {
  u <- reg$units; a <- reg$authorities; t <- reg$amendment_targets; s <- reg$sources; v <- reg$vocab
  out <- character(0)
  add <- function(ok, msg, ids = character(0)) {
    if (!ok) out <<- c(out, paste0(msg, if (length(ids)) paste0(": ", paste(utils::head(unique(ids), 20), collapse = ", "))))
  }

  # sources
  add(!anyDuplicated(s$source_id), "Duplicate source_id in sources.csv", s$source_id[duplicated(s$source_id)])
  add(all(!is.na(s$url) & !is.na(s$retrieved_date)), "Source without a url or retrieval date",
      s$source_id[is.na(s$url) | is.na(s$retrieved_date)])

  # units: identity and required fields
  add(!anyDuplicated(u$unit_id), "Duplicate unit_id", u$unit_id[duplicated(u$unit_id)])
  need <- c("unit_id", "official_name", "status", "as_of")
  miss <- u$unit_id[!stats::complete.cases(u[need])]
  add(!length(miss), paste("Unit missing one of", paste(need, collapse = ", ")), miss)
  # a unit still being built (status unverified) may lack its tier and authorities, but must be
  # on the review list with the reason; every other unit needs a tier
  pending <- u$status %in% "unverified"
  add(all(pending | !is.na(u$reorg_tier)), "Unit without a reorg_tier (only unverified units may lack one)",
      u$unit_id[!pending & is.na(u$reorg_tier)])
  add(all(u$unit_id[pending] %in% reg$unverified$item), "Unverified unit not listed in review/unverified.csv",
      setdiff(u$unit_id[pending], reg$unverified$item))
  active <- u$status %in% "active"
  sym <- u$office_symbol[active & !is.na(u$office_symbol)]
  add(!anyDuplicated(sym), "office_symbol repeated among active units", sym[duplicated(sym)])
  add(all(!active | !is.na(u$office_symbol)), "Active unit without an office_symbol",
      u$unit_id[active & is.na(u$office_symbol)])

  # controlled values fixed by the data model
  bad <- function(x, allowed) !is.na(x) & !x %in% allowed
  add(!any(bad(u$status, dos_status)), "Unknown status", u$unit_id[bad(u$status, dos_status)])
  add(!any(bad(u$reorg_tier, names(dos_tiers))), "reorg_tier must be 1 to 5", u$unit_id[bad(u$reorg_tier, names(dos_tiers))])
  add(!any(bad(u$senate_confirmed, dos_tristate)), "senate_confirmed must be TRUE, FALSE, or unknown",
      u$unit_id[bad(u$senate_confirmed, dos_tristate)])
  add(!any(bad(u$unit_scope, dos_scope)), "unit_scope must be domestic or post", u$unit_id[bad(u$unit_scope, dos_scope)])
  add(!any(bad(a$authority_type, names(dos_authority))), "Unknown authority_type",
      a$unit_id[bad(a$authority_type, names(dos_authority))])
  add(!any(bad(t$target_role, dos_target_role)), "target_role must be primary or conforming",
      t$unit_id[bad(t$target_role, dos_target_role)])

  # controlled values that come from sources (vocab.csv); checked once the field has rows
  for (f in unique(v$field)) {
    if (!f %in% names(u)) { add(FALSE, "vocab.csv names an unknown units field", f); next }
    vals <- u[[f]]; allowed <- v$value[v$field == f]
    add(!any(bad(vals, allowed)), paste0("Value of ", f, " not in vocab.csv"), u$unit_id[bad(vals, allowed)])
  }
  add(all(dos_split(v$source_id) |> unlist() %in% s$source_id), "vocab.csv cites an unknown source_id")

  # the tree: parents exist, one root (S), no cycles
  orphan <- u$unit_id[!is.na(u$parent_id) & !u$parent_id %in% u$unit_id]
  add(!length(orphan), "parent_id not found", orphan)
  roots <- u$unit_id[is.na(u$parent_id)]
  add(!nrow(u) || identical(u$office_symbol[is.na(u$parent_id)], "S"), "There must be exactly one root, the Secretary (office symbol S)", roots)
  if (nrow(u)) {
    par <- stats::setNames(u$parent_id, u$unit_id)
    cyc <- purrr::keep(u$unit_id, \(id) {
      seen <- id; p <- par[[id]]
      while (!is.na(p) && p %in% names(par)) { if (p %in% seen) return(TRUE); seen <- c(seen, p); p <- par[[p]] }
      FALSE
    })
    add(!length(cyc), "Cycle in parent_id", cyc)
  }
  succ <- u$unit_id[!is.na(u$successor_id) & !u$successor_id %in% u$unit_id]
  add(!length(succ), "successor_id not found", succ)
  add(all(!u$status %in% c("merged", "renamed") | !is.na(u$successor_id)), "Merged or renamed unit without a successor_id",
      u$unit_id[u$status %in% c("merged", "renamed") & is.na(u$successor_id)])

  # sources for every unit
  unit_src <- dos_split(u$source_ids)
  add(all(lengths(unit_src) > 0), "Unit without a source_id", u$unit_id[lengths(unit_src) == 0])
  unknown <- setdiff(unlist(unit_src), s$source_id)
  add(!length(unknown), "Unit cites an unknown source_id", unknown)
  add(all(a$source_id %in% s$source_id | is.na(a$source_id)), "Authority cites an unknown source_id",
      a$source_id[!a$source_id %in% s$source_id & !is.na(a$source_id)])

  # authorities: every active unit has one; administrative rows cite the general authority
  add(all(a$unit_id %in% u$unit_id), "authorities.csv names an unknown unit", setdiff(a$unit_id, u$unit_id))
  add(all(u$unit_id[active] %in% a$unit_id), "Active unit without an authority",
      setdiff(u$unit_id[active], a$unit_id))
  adm <- a$authority_type %in% "administrative"
  add(all(grepl("2651a\\(a\\)\\(4\\)", a$citation[adm]) & grepl("2656", a$citation[adm])),
      "An administrative authority must cite 22 U.S.C. 2651a(a)(4) and 2656", a$unit_id[adm])

  # tiers and amendment targets
  add(all(t$unit_id %in% u$unit_id), "amendment_targets.csv names an unknown unit", setdiff(t$unit_id, u$unit_id))
  low <- u$unit_id[u$reorg_tier %in% c("1", "2", "3") & !u$status %in% c("abolished")]
  prim <- t$unit_id[t$target_role %in% "primary"]
  add(all(low %in% prim), "Tier 1 to 3 unit without a primary amendment target", setdiff(low, prim))
  # the drafter form names the act section: "Section 1(g) of the State Department Basic
  # Authorities Act of 1956 (22 U.S.C. 2651a(g))", not just a Code section
  undrafted <- t$target_role %in% "primary" & !grepl("^Section \\S+ of ", dplyr::coalesce(t$drafter_cite, ""))
  add(!any(undrafted), "Primary target whose drafter_cite does not name an act section", t$unit_id[undrafted])
  approp <- grepl("[Aa]ppropriations", dplyr::coalesce(t$act_name, ""))
  add(all(!approp | (!is.na(t$expires) & !is.na(t$enacted_by))),
      "Appropriations-based target without expires and a public law", t$unit_id[approp & (is.na(t$expires) | is.na(t$enacted_by))])
  ops <- stringr::str_count(dplyr::coalesce(t$operative_text, ""), "\\S+")
  add(all(ops < 25), "operative_text is 25 words or more", t$unit_id[ops >= 25])

  # posts
  post <- u$unit_scope %in% "post"
  need_post <- !stats::complete.cases(u[post, c("post_id", "agency", "com_authority")])
  add(!any(need_post), "Post unit without post_id, agency, or com_authority", u$unit_id[post][need_post])
  st <- post & u$agency %in% "State"
  fp <- u$functional_parent_id[st]
  add(all(!is.na(fp) & fp %in% u$unit_id[u$unit_scope %in% "domestic"]),
      "State section at post without a domestic functional_parent_id", u$unit_id[st][is.na(fp) | !fp %in% u$unit_id[u$unit_scope %in% "domestic"]])

  # nothing active on pre-2025 sources alone: such units belong in review/unverified.csv
  # a source's own date is the latest year in its version_or_ct (for example a FAM chapter's
  # change transmittal date); a source with no year there is not counted either way
  src_year <- stats::setNames(purrr::map_int(stringr::str_extract_all(dplyr::coalesce(s$version_or_ct, ""), "\\b(19|20)\\d{2}\\b"),
                                             \(y) if (length(y)) max(as.integer(y)) else NA_integer_), s$source_id)
  stale <- purrr::map2_lgl(unit_src, active, \(src, act) {
    yrs <- src_year[src[src %in% names(src_year)]]
    act && length(yrs) > 0 && all(!is.na(yrs)) && max(yrs) < 2025
  })
  add(!any(stale), "Active unit whose sources all predate 2025 (list it in review/unverified.csv)", u$unit_id[stale])

  out
}

# check every url in authorities.csv and sources.csv, politely; not part of the build.
# Returns a tibble of url, status, and ok.
dos_check_links <- function(reg = dos_load(), pause = 3) {
  urls <- unique(stats::na.omit(c(reg$authorities$url, reg$sources$url)))
  purrr::map_dfr(urls, \(u) {
    Sys.sleep(pause)
    st <- tryCatch(httr2::request(u) |> httr2::req_user_agent(dos_user_agent) |> httr2::req_method("HEAD") |>
                     httr2::req_error(is_error = \(r) FALSE) |> httr2::req_perform() |> httr2::resp_status(),
                   error = \(e) NA_integer_)
    tibble::tibble(url = u, status = st, ok = !is.na(st) & st < 400)
  })
}
