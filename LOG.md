# Log

Work log, newest first. One `### <task>` entry per unit of work under each date. Written by `/close-up-shop`. Decisions are in `DECISIONS.md`; current state is in `CLAUDE.md` and `wiki/CLAUDE_README.md`.

---

## 2026-12-14

### Organization section, Phase 1: scaffold (uncommitted; D-005)

**Task:** Build the frame for the State Department organization map (the owner's "complete breakdown of the Department"), with no Department data yet. Plan approved by the owner on December 14.

**What changed**
- `wiki/R/dos_helpers.R`: the column layout of every registry and review file (`dos_columns`), vocabularies fixed by the data model (statuses, kinds of authority, tiers 1 to 5, scope, target roles), loaders that stop on a missing file or wrong columns, and link builders for the U.S. Code (uscode.house.gov), eCFR, GovInfo public laws, and the FAM (pattern still to be confirmed). Functions carry a `dos_` prefix; the wiki already has a `load_units()` for study units.
- `wiki/R/dos_validate.R`: the README's validation rules: one root `S`, no cycles or orphans, unique active office symbols, sources for every unit, an authority for every active unit (administrative rows must cite 2651a(a)(4) and 2656), a tier for every unit, a primary amendment target in drafter form for Tiers 1 to 3, expiring appropriations targets, operative text under 25 words, complete post units, and no active unit on pre-2025 sources alone. `dos_check_links()` checks urls politely, by hand only.
- `wiki/R/dos_fetch.R`: `dos_fetch()` caches into `data/raw/`, records date and SHA-256 in `sources.csv`, never re-downloads unless told to, waits 5 seconds between requests to a host, uses a generic client name, and stops with the url when a site refuses (401, 403, 429, or a challenge page); `dos_register_local()` records a file the owner downloads by hand.
- `wiki/R/dos_pages.R`: the unit page generator (breadcrumb, details, units under it, authorities table, reorganization box with the Tier 1 note, sources, footer). Not wired to the render until Phase 8.
- `wiki/data/registry/` (units, authorities, amendment_targets, sources, vocab) and `wiki/data/review/` (conflicts, unverified): headers only. `vocab.csv` is new: controlled values that must come from a source (1 FAM 010 levels, family codes) are recorded there with their source instead of being hard-coded.
- `R/build_pages.R` runs the validation after the wiki's own checks and stops on any problem; `_quarto.yml` renders `state-dept/*.qmd`; `wiki/state-dept/index.qmd` is a placeholder overview, not in the menu, excluded from search, with a noindex tag; `.gitignore` ignores `wiki/data/raw/`.
- Tests: a throwaway script on fake data, kept in the scratchpad and out of the repo: the empty registry and a valid fake registry pass; 16 planted faults, one per rule, are all caught; a sample unit page generates. In the repo, one bad row added to `units.csv` stopped the build with five listed problems, and the build passed again once it was removed.
- Build: 76 statute pages, 2 executive order pages, 14 who's who entries, 131 edges, 300 source links (285 official); "Organization registry: 0 units, 0 authorities, 0 sources; validation passed." Check: 96 pages, 0 broken links; 12 phone pages, 0 problems.

**Why / decisions**
- No fetching and no units in this phase, as planned; Phase 2 (sources) gets its own plan for approval.
- The rule against stale units reads the source's own date from `version_or_ct`, since `retrieved_date` is always recent; a source with no year there is not counted either way.

**Open threads**
- Commit and publish Phase 1 (the placeholder page goes live but stays hidden).
- Phase 2 plan: fetch and cache 1 FAM's organization chapters and exhibits, the data.gov dataset, the official org chart, and CN 25-032; confirm the FAM link pattern; expect some State sites to refuse scripts, in which case the owner downloads by hand.
- Recheck the farm bill food aid entries, `irfa-1998` (USCIRF), and `sfops-approps-annual` when the December stopgap is published.
- The national security wiki's `smith-mundt-1948` could take the Fulbright-Hays sec. 111 record; `fraa-1972` there could note the Deputy Secretary (sec. 103).
- `state-auth-2026` (shared): reword "wrote ... consular affairs" in both wikis (the bureau came in 2021, sec. 5103).
- Study units 5 to 8; the build lists more than 60 statutes in no unit. `topics.yml` has `units: []` for every topic.
- Coverage batches 7 to 10; D-007.

### Coverage batch 6: offices created by subject-matter laws (committed in 942c428, published in b6083cd; D-008, D-005)

**Task:** Add the laws that created named State Department offices and envoys, which the organization section will cite as establishing statutes.

**What changed**
- New file `data/statutes/02g_statutory_offices.yml`: `irfa-1998`, `tvpa-2000`, `gasra-2004`, `nkhra-2004`, `tibetan-policy-2002` (provision of `fraa-2002`), `sanctions-coordination-2020` (provision of Pub. L. 116-260), `levinson-hostage-2020`.
- 8 change records (106 in all), including the life of the Coordinator for International Communications and Information Policy (created in 1983 by `state-auth-1983` sec. 124, office language struck in 1994 by `fraa-1994` sec. 162(k)); 11 edges (131); the State Department's Who's who entry, the human-rights topic summary, About's counts, the watch list (USCIRF), the coverage plan, and the inventory.
- `wiki/CLAUDE_README.md`, organization section, Tier 2: corrected. The plan named the Coordinator for International Communications and Information Policy (22 U.S.C. 2707) as a statutory office; its office language was repealed in 1994, so it is now Tier 4 unless another statute turns up. The batch 6 laws are listed there as Tier 2 examples.
- Verified on December 14: first pages of Pub. L. 105-292, 106-386, 108-332, and 108-333 on GovInfo; GovInfo's text of Pub. L. 107-228 (secs. 611 and 621) and 116-260 (div. FF, sec. 361 and the Levinson short title); the current text and source credits of 22 U.S.C. 1741, 1741a to 1741c, 2651a(l), 2707, 2731, 6401, 6411, 6412, 6431, 6436, 6901 notes, 7101, 7103, 7107, and 7817.
- Findings: the U.S. Commission on International Religious Freedom was set to end December 11, 2026 (Pub. L. 119-103, div. B, sec. 2016), the same deadline as Food for Peace sec. 408; the Office of Sanctions Coordination is permanent, but its direct-hire authority ended December 31, 2024.
- Build: 76 statute pages, 2 executive order pages, 0 case pages, 14 who's who entries, 4 study units, 131 edges, 300 source links (285 official). Check: 95 pages, 0 broken links; 12 phone pages, 0 problems.

**Why / decisions**
- The Global Health Security Act of 2022 was left out of this batch: it sets lead-agency roles for pandemic response but creates no State office. It belongs with global health.
- Section numbers not confirmed in the text read (IRFA sec. 102, Levinson sec. 302) were left off; the Code citation stands alone.

**Open threads**
- Organization section Phase 1: approved and done; see the entry above.
- Recheck the farm bill food aid entries, `irfa-1998` (USCIRF), and `sfops-approps-annual` when the December stopgap is published.
- The national security wiki's `smith-mundt-1948` could take the Fulbright-Hays sec. 111 record; `fraa-1972` there could note the Deputy Secretary (sec. 103).
- `state-auth-2026` (shared): reword "wrote ... consular affairs" in both wikis (the bureau came in 2021, sec. 5103).
- Study units 5 to 8; the build lists more than 60 statutes in no unit.
- `topics.yml` has `units: []` for every topic.
- Batches 7 to 10 of the coverage plan; D-007.

### Coverage batch 5: public diplomacy, exchanges, and broadcasting (committed in 0c17327, published in c6c2af7; D-008, D-003)

**Task:** Add the laws behind the State Department's public diplomacy and exchanges and U.S. international broadcasting.

**What changed**
- New file `data/statutes/02f_public_diplomacy.yml`: `smith-mundt-1948` (shared with the national security wiki; same citation, status, and change records), `fulbright-hays-1961`, `intl-broadcasting-1994` (title III of `fraa-1994`), `gec-2016` (status lapsed), and the order `eo-14238`.
- Shared `fraa-1972` aligned with the national security wiki's entry (its 22 U.S.C. 1461 cite, status note, and sec. 204 provision); `fraa-1985` gains its sec. 208 domestic-ban provision.
- 9 change records (98 in all), including the four Smith-Mundt records the national security wiki has (1972, 1985, 1998, and the 2012 modernization) and a new one for Fulbright-Hays sec. 111; 10 edges (120); readable-text links for the three scanned laws; a new Who's who entry `usagm` (14 in all); the State Department entry, the state-dept topic summary, About's counts, the watch list, the shared-laws list, the coverage plan, and the inventory.
- Verified on December 14: the enacted text of Pub. L. 80-402 (62 Stat. 6) and 87-256 (75 Stat. 527, sec. 111) and the 1972 and 1985 amendments (86 Stat. 494, 99 Stat. 431) on GovInfo; the current text and source credits of 22 U.S.C. 1431, 1461, 2451, 2452, 2456, 6201 to 6204, and the 2656 notes (Global Engagement Center, terminated eight years after December 23, 2016; the 2018 renaming to USAGM, effective August 22, 2018); Executive Order 14238 in the Federal Register (90 FR 13043, March 14, 2025).
- Build: 69 statute pages, 2 executive order pages, 0 case pages, 14 who's who entries, 4 study units, 120 edges, 271 source links (256 official). Check: 88 pages, 0 broken links; 12 phone pages, 0 problems.

**Why / decisions**
- The 2012 Smith-Mundt Modernization Act stays a change record, as in the national security wiki, rather than an entry.
- `eo-14238` gets a page because it is the instrument that cut USAGM, as `eo-14169` is for foreign aid; its status note asks to check current status, and no lawsuit is named because none was read.
- Corrected before the build: 22 U.S.C. 2452 still names the Director of the U.S. Information Agency (whose functions passed to State), not the President; a Global Engagement Center "Coordinator" and the Bureau of Educational and Cultural Affairs were cut as not read in the text. About's count was first written as 70 and fixed to 69.

**Open threads**
- The national security wiki's `smith-mundt-1948` could take the Fulbright-Hays sec. 111 record added here (D-003); `fraa-1972` there could note the Deputy Secretary (sec. 103).
- `state-auth-2026` (shared): reword "wrote ... consular affairs" in both wikis (the bureau came in 2021, sec. 5103).
- Recheck the farm bill food aid entries and `sfops-approps-annual` when the December stopgap is published.
- Study units 5 to 8; the build lists more than 50 statutes in no unit, most of them authorization acts.
- `topics.yml` has `units: []` for every topic.
- `foreign-missions-1982` and `diplomatic-security-1986` are national security wiki candidates (D-003).
- Batches 6 to 10 of the coverage plan; DoS Phase 1 plan; D-007.

### Coverage batch 4: State Department authorization acts, the full run since 1972 (committed in d89b7da, published in bc5fad9; D-008, D-003)

**Task:** Add the authorization acts that shaped the Department's structure, beside `state-auth-2026`.

**What changed**
- New file `data/statutes/02d_authorization_acts.yml` with eight entries: `state-auth-1983`, `fraa-1985` (both shared with the national security wiki, same ids and facts), `fraa-1994`, `fraa-1999` (Nance-Donovan), `fraa-2002`, `state-authorities-2016`, `state-auth-2022` (Pub. L. 117-263, div. I), `state-auth-2023` (Pub. L. 118-31, div. F).
- Twelve existing `law:` change records now use `by:` with these pages (three each for 103-236 and 107-228, one for 106-113, four for 117-263 div. I, one for 118-31 div. F); the 1994 Nuclear Proliferation Prevention Act record says it was title VIII. 8 new records (82 in all) and 24 new edges (85).
- `R/build_pages.R`: the "change names a law that has a page" rule now also exempts Pub. L. 117-263 and 118-31, since only one division of each defense authorization has a page; records for their other divisions (Case-Zablocki sec. 5947, AECA sec. 1343) keep `law:`.
- Who's who (State), the state-dept topic summary, About's counts, the shared-laws list, the coverage plan, and the inventory in `wiki/CLAUDE_README.md`.
- Verified on December 14: the enacted text of Pub. L. 98-164 (97 Stat. 1017; secs. 101, 125, 601-604), 99-93 (99 Stat. 405; secs. 115, 116, 136, 150), and 103-236 (108 Stat. 382; secs. 161, 163, 301) on GovInfo; GovInfo's text of Pub. L. 106-113 (appendix G short title, contents, secs. 301 and 303), 107-228 (contents, secs. 214(d) and 302), 114-323 (contents, secs. 101 and 418), 117-263 div. I (contents, secs. 9107, 9303, 9502), and 118-31 div. F (short title, contents, secs. 6303 and 6405); short-title notes under 22 U.S.C. 2651.
- Build: 48 statute pages, 1 executive order page, 0 case pages, 13 who's who entries, 4 study units, 85 edges, 211 source links (196 official). Check: 66 pages, 0 broken links; 12 phone pages, 0 problems.
- Full run, on the owner's request: a second file `data/statutes/02e_authorization_run.yml` with 17 more acts (`fraa-1972`, `state-auth-1973`, `state-auth-1974`, `fraa-1975` to `fraa-1978`, `state-auth-1979`, `state-auth-1982`, `fraa-1987`, `fraa-1990`, `fraa-1991`, `fraa-1998`, `state-authorities-2006`, `state-authorities-2017`, `state-auth-2021`, `state-auth-2024`), each checked against its first page and the cited sections on GovInfo. Two more records converted to `by:` (95-426 sec. 124, 117-81 sec. 5317), 7 new records, 26 new edges; Pub. L. 117-81 and 118-159 added to the build's exception list.
- Findings from the run: the 1972 act created the Deputy Secretary; the 1974 act first wrote chief of mission authority into law (Basic Authorities Act sec. 16); the 1977 act created the Assistant Secretary for Human Rights; the 1978 act the Under Secretary for Management; the 1998 act the Coordinator for Counterterrorism and caps of 6 and 24; the 2021 act, not the 2025 one, first wrote the Bureau of Consular Affairs into 2651a (sec. 5103). The terrorism report deadline is now October 31 (22 U.S.C. 2656f), not the March 31 enacted in 1987.
- Final build: 65 statute pages, 1 executive order page, 0 case pages, 13 who's who entries, 4 study units, 110 edges, 250 source links (235 official). Check: 83 pages, 0 broken links; 12 phone pages, 0 problems. 89 change records.

**Why / decisions**
- Individual entries rather than a series entry, so each act's "Changes it made" list shows the structural changes it carried.
- The two shared entries keep the national security wiki's ids, citations, and status; their summaries here are written about the Department's structure (D-003).
- Cut before the build as unsupported by the texts read: that the 2022 act was the first comprehensive authorization in two decades, that the 2016 act was written after Benghazi or was the first authorities act in years, that the Nance-Donovan act's "best known" parts were the UN arrears conditions, and a claim that most later structural changes amend the 1994 text. Two edges first drafted as `succeeds` between authorization acts are `related`, since one act does not replace another.
- The 1985 act's sec. 150(b) is described as written: it made the sec. 209 office a "Program Inspector General" limited to sec. 209(g), not a transition rule.

**What failed**
- Long regular-expression searches over the two defense authorization texts (2 to 3 MB on one line) timed out; a small R helper that slices around a fixed-string match was fast.

**Open threads**
- The national security wiki's `state-auth-1983` and `fraa-1985` entries could note the structural provisions found here (Foreign Missions Amendments, sec. 150); optional, since their facts already agree.
- Recheck the farm bill food aid entries and `sfops-approps-annual` when the December stopgap is published.
- Study units 5 to 8; the build now lists 49 statutes in no unit, most of them authorization acts (a unit on the Department's legislative history, or reading lists, would place them).
- `topics.yml` has `units: []` for every topic.
- `state-auth-2026` (shared): its provision says secs. 5111-5162 wrote the consular affairs bureau into section 1; the bureau came in 2021 (Pub. L. 117-81, sec. 5103), and sec. 5119 rewrote it. Reword in both wikis.
- `foreign-missions-1982` and `diplomatic-security-1986` are national security wiki candidates (D-003).
- Batches 5 to 10 of the coverage plan; DoS Phase 1 plan; D-007.

### Coverage batch 3: diplomatic security and oversight (committed in deca311, published in 473ceed; D-008)

**Task:** Add the laws on the security of posts abroad and on oversight of the Department.

**What changed**
- New file `data/statutes/02c_security_oversight.yml` with four entries: `diplomatic-security-1986`, `secca-1999`, `state-inspector-general` (a provision entry for Foreign Service Act sec. 209), and `ig-act-1978`.
- 4 change records (74 in all), 6 edges (61), readable-text links for the 1986 act, SECCA, and the Inspector General Act, three entries added to the State Department's Who's who entry, the state-dept topic summary, and About's counts. Coverage plan and inventory in `wiki/CLAUDE_README.md` updated.
- Verified on December 14: the enacted text of Pub. L. 99-399 (100 Stat. 853) and Pub. L. 95-452 (92 Stat. 1101) on GovInfo; GovInfo's text of Pub. L. 117-263 div. I (short title "Department of State Authorization Act of 2022"; secs. 9301 and 9302) and the title of Pub. L. 117-286; the current text, source credits, and amendment notes of 22 U.S.C. 3929, 4801, 4802, 4831, and 4865 and 5 U.S.C. 401, 402, and 403.
- Findings worth knowing: Accountability Review Boards are now Security Review Committees (Pub. L. 117-263, sec. 9302(d)); SECCA's colocation and setback rules now apply only in locations with certain minimum threat ratings, and its waiver no longer needs the other agencies' agreement (sec. 9301(e)); the Inspector General Act was repealed and reenacted as 5 U.S.C. chapter 4 (Pub. L. 117-286, secs. 3(b) and 7).
- Build: 40 statute pages, 1 executive order page, 0 case pages, 13 who's who entries, 4 study units, 61 edges, 186 source links (171 official). Check: 58 pages, 0 broken links; 12 phone pages, 0 problems.

**Why / decisions**
- `secca-1999` has no `public_law` field: an existing `unpa-1945` record names Pub. L. 106-113 by its law name, and the build forbids a `law:` record for a public law that has its own page. Its status note names the public law, and its enacted link goes to volume 113 of the Statutes at Large.
- `ig-act-1978` stays "in force as restated", like `cargo-preference-1954`, since the system it set up is current law.
- Left out for lack of a primary source in hand: examples of particular review boards (Nairobi and Dar es Salaam, Benghazi) and the 2025 removals of inspectors general.

**Open threads**
- Recheck the farm bill food aid entries and `sfops-approps-annual` when the December stopgap is published.
- Study units 5 to 8; the build now lists 24 statutes in no unit.
- `topics.yml` has `units: []` for every topic.
- `state-auth-2026` (shared): reword "wrote ... consular affairs" in both wikis (the bureau was already in 2651a(g); sec. 5119 rewrote it).
- `foreign-missions-1982` and `diplomatic-security-1986` are national security wiki candidates (D-003).
- Batches 4 to 10 of the coverage plan; DoS Phase 1 plan; D-007.

### Coverage batch 2: the Department's organic and structural laws (committed in 68da8b9, published in a528efa; D-008)

**Task:** Add the laws that created the State Department and the Foreign Service and that set its standing structural authorities.

**What changed**
- New file `data/statutes/02b_state_structure.yml` with eight entries: `foreign-affairs-dept-1789`, `rogers-act-1924` (superseded), `foreign-service-buildings-1926`, `passport-act-1926`, `fsa-1946` (superseded), `acda-1961`, `diplomatic-relations-1978`, `foreign-missions-1982`.
- 6 new change records, and the existing `state-basic-1956` record for the Foreign Missions Act now points to its page (`by: foreign-missions-1982`) instead of naming Pub. L. 97-241: 70 records in all. 9 new edges (55), including `fsa-1980` succeeds `fsa-1946` succeeds `rogers-act-1924`, and `farra-1998` amends `acda-1961`.
- Readable-text links for the six scanned laws still in force; six laws added to the State Department's Who's who entry; the state-dept topic summary; a link from `fsa-1980`'s up-or-out provision to `fsa-1946`; About's counts; the coverage plan and the inventory in `wiki/CLAUDE_README.md`.
- Verified on December 14: each act's enacted text in the Statutes at Large on GovInfo (1 Stat. 28 and 68; 43 Stat. 140; 44 Stat. 403 and 887; 60 Stat. 999; 75 Stat. 631; 92 Stat. 808; 96 Stat. 273), read with pdftotext; the current text and source credits of 22 U.S.C. 211a, 254a, 292, 2551, 2593a, 2651, 2651a, 2656, 3901, 3928, 4021, 4301 to 4303, and 6511 at uscode.house.gov; the short titles of Pub. L. 95-426 and 103-236.
- Build: 36 statute pages, 1 executive order page, 0 case pages, 13 who's who entries, 4 study units, 55 edges, 168 source links (153 official). Check: 54 pages, 0 broken links; 12 phone pages, 0 problems.

**Why / decisions**
- The 1789 act is marked in force: its words survive as Revised Statutes secs. 199 and 202, now 22 U.S.C. 2651 and 2656. The September 1789 renaming is a change record, not a separate entry.
- The Foreign Missions Act is a separate entry although it is Title II of the Basic Authorities Act: it has its own short title, and a `part_of` edge ties it to `state-basic-1956`.
- Cut before the build: that the Rogers Act is named for its House sponsor (it has no short title; the 1980 act calls it "commonly known as the Rogers Act"), a sentence that later embassy laws build on the 1926 buildings program, and "main statutory basis" for the Passport Act.
- Corrected before the build: the Bureau of Consular Affairs was already in 22 U.S.C. 2651a(g); Pub. L. 119-60 sec. 5119 rewrote that subsection rather than creating the bureau.

**What failed**
- The first check stopped with "change names a law that has a page": the Foreign Missions Act's public law (97-241) matched an existing `law:` record. Pointing that record at the new page fixed it.

**Open threads**
- Recheck the farm bill food aid entries and `sfops-approps-annual` when the December stopgap is published.
- Study units 5 to 8; the build now lists twenty statutes in no unit, eight of them from this batch (they belong in unit 2 or a new unit on the Department's history).
- `topics.yml` has `units: []` for every topic, though units 1 to 4 exist.
- `state-auth-2026` (shared with the national security wiki) says secs. 5111-5162 wrote the consular affairs bureau into the Basic Authorities Act; the bureau was already there (2651a(g)), and sec. 5119 rewrote it. Reword in both wikis.
- `foreign-missions-1982` is a national security wiki candidate (D-003).
- Batches 3 to 10 of the coverage plan; DoS Phase 1 plan; D-007.

### Coverage batch 1: Farm Bill food aid (committed in afeb6ae, published in feacf0f; D-008)

**Task:** Add the State-relevant food aid that runs through the Farm Bill and agriculture law, beside the Food for Peace Act.

**What changed**
- New file `data/statutes/05b_food_aid.yml` with six entries: `mcgovern-dole-2002`, `food-for-progress-1985`, `emerson-trust-1980`, `food-aid-local-procurement-2008`, `section-416b-1949`, `cargo-preference-1954`.
- `food-for-peace-1954`: status note and a new provision on sec. 408 (7 U.S.C. 1736b), the deadline for new agreements; checked date December 14.
- 9 change records (64 in all), 9 edges (46), readable-text links for the four scanned laws, the six laws added to the Foreign Agricultural Service in Who's who, the humanitarian topic summary, About's counts, the watch list, and the inventory in `wiki/CLAUDE_README.md`.
- Verified: section text and source credits at uscode.house.gov (through Pub. L. 119-120); first pages of the Agricultural Act of 1949 (63 Stat. 1051, Public Law 439) and the Cargo Preference Act of 1954 (68 Stat. 832) on GovInfo; the enacted text of Pub. L. 119-37 (div. E, sec. 5002, 139 Stat. 626) and Pub. L. 119-103 (sec. 2003, 140 Stat. 1000); the titles of Pub. L. 105-385 and 109-304.
- Status findings: the 2018 farm bill's authorities were continued through September 30, 2026 and not further, so Food for Progress (own end date December 31, 2023) is marked lapsed; Food for Peace's sec. 408 date was moved only to December 11, 2026; the Emerson Trust's replenishment authority ended in 2023. The December stopgap the Senate passed on December 11 was not on GovInfo by December 14 (newest: Pub. L. 119-143, November 20).
- Build: 28 statute pages, 1 executive order page, 0 case pages, 13 who's who entries, 4 study units, 46 edges, 138 source links (123 official). Check: 46 pages, 0 broken links; 12 phone pages, 0 problems.

**Why / decisions**
- The Agricultural Trade Act of 1978 (Foreign Agricultural Service abroad) moved to batch 7 with the other agencies at post; it is not food aid.
- Claims the sources did not support were cut before the build: that cargo preference is "the main reason" food aid costs more, that local procurement escapes cargo preference, and the percentage of the minimum-tonnage rule repealed in 2012.

**What failed**
- GovInfo answers HTTP 200 for public law numbers it does not have; check that the page has an "An Act" title instead of trusting the status code.

**Open threads**
- Recheck the farm bill food aid entries and `sfops-approps-annual` when the December stopgap is published.
- Study unit 5 (global health and humanitarian aid) should take in the six new entries; the build lists twelve statutes in no unit.
- Batches 2 to 10 of the coverage plan; DoS Phase 1 plan; study units 5 to 8.

### Organization plan folded in, study guide part 1, and a coverage plan (committed in f2a1303, published in 241d326; D-005 to D-008)

**Task:** Take in the owner's State Department organization plan, start a study guide like the national security wiki's, and plan the owner's request to cover every law that shapes the Department and the foreign affairs agencies, plus the Farm Bill's food aid.

**What changed**
- `CLAUDE_DoS-organization.md` folded into `wiki/CLAUDE_README.md` (new chapter "State Department organization section"), `CLAUDE.md` (working rules: explain Git steps, R style, plan each phase first, fetch politely, log conflicts, report coverage), and `DECISIONS.md`; then deleted (it is in 173ec60).
- Decisions: D-005 (the map is a section of this wiki, on this engine and publish path; no separate repo, `renv`, `testthat`, or `quarto-actions`), D-006 (study guide of eight units, alternating sessions with organization phases), D-007 Proposed (the plan's source rules for the whole wiki), D-008 (coverage of all structural law and Farm Bill food aid, in ten batches listed in `wiki/CLAUDE_README.md`, "Coverage plan"). D-001 and D-004 status lines record the first publish.
- Study guide part 1: `data/study/units.yml` units 1 to 4 (foundations, state-department, purse, development), each with notes, 3 or 4 new terms, 4 questions, and 2 Issues for Congress, written only from facts in the entries. New pages `study/index.qmd` and `study/flashcards.qmd`, adapted from the national security wiki; a "Study guide" menu (Glossary and Timeline moved into it); a Study guide card replaces the Glossary card on the home page; About updated; footer date December 14.
- Browser keys: reading progress and flashcard boxes are now `fa-wiki-read-` and `fa-wiki-box-` (`_includes/site.html`, the two study pages), because both wikis share the rickmorgan2.github.io origin. The court-case deck option shows only once cases exist.
- Plan changes adapted from the owner's original: U.S. Code links use `/us/usc/119-120/...` (its `view.xhtml` form returns 404); public law links use GovInfo; 2651a paragraph letters are marked to verify because Pub. L. 119-60 rewrote the section.
- Farm Bill source credits verified at uscode.house.gov for batch 1 (table in the coverage plan).
- Build: 22 statute pages, 1 executive order page, 0 case pages, 13 who's who entries, 4 study units, 37 edges, 113 source links (98 official). Check: 40 pages, 0 broken links; 12 phone pages, 0 problems. A separate chromote test of the study overview, flashcards, two unit pages, glossary, and home page at 390px: no overflow, no JavaScript errors; 61 flashcards (23 statutes, 38 terms).

**Why / decisions**
- Unit terms are new terms only, never a repeat of `data/glossary.yml`, so two definitions of one term cannot drift apart (`merge_glossary()` keeps the first).
- The "Current law only" switch keeps its shared key `wiki-hide-historic`; sharing that preference between the wikis is harmless.

**What failed**
- `python -` in a Bash command waited on standard input until it was stopped; there is no Python step in this repo.

**Open threads**
- Study guide part 2: units 5 to 8 (humanitarian; security assistance; sanctions and human rights tools; international organizations and agreements). Until then the build lists six statutes in no unit.
- Organization section Phase 1 (scaffold): plan for the owner's approval first.
- Coverage plan batch 1 (Farm Bill food aid): write and verify the entries; decide whether a farm bill series entry is wanted.
- D-007 awaits the owner.
- All threads in the entry below stay open.

### Accuracy corrections checked against sources, and the first publish (committed in 2d26f94 and f6bd72e, published in 5360e64; D-003)

**Task:** Check the review's five doubtful points against primary sources, apply the corrections in both wikis, push `main`, and publish the site.

**What changed**
- Corrections, each checked against the source named:

| Entry | Correction | Source |
|---|---|---|
| `leahy-laws` | Year 1996; new "enacted" record for the FY1997 act (Title II, International Narcotics Control heading); the FY1998 record is now "amended", extending the bar to all foreign operations funds. | Pub. L. 104-208, 110 Stat. 3009-133 (GovInfo text) |
| `fsa-1980` | Up-or-out is carried forward from the Foreign Service Act of 1946 (secs. 633-634), not created; sec. 607 extends it to the Senior Foreign Service. | 60 Stat. 999 (GovInfo scan); 22 U.S.C. 4007 |
| `aid-money.qmd` step 5 | Cut "does not apply to continuing resolutions"; added that sec. 7019(g) of the FY2026 act required the fiscal 2025 report, a continuing-resolution year. | 22 U.S.C. 2413; Pub. L. 119-75 div. F; Pub. L. 119-4 |
| `aid-money.qmd` Deferral row | The 2025 pause was never reported as a deferral. | Federal Register API: the six documents citing the Impoundment Control Act since Jan. 2025 are all rescission notices |
| `mraa-1962` | Cites INA sec. 412 (8 U.S.C. 1522) for resettlement in the U.S.; the existing sentence was right. | 22 U.S.C. 2601(b)(2); 8 U.S.C. 1522 |

- FY2026 account names: Pub. L. 119-75 div. F (Feb. 3, 2026) has no headings for Development Assistance, International Disaster Assistance, Economic Support Fund, or Migration and Refugee Assistance. "International Humanitarian Assistance" funds FAA sec. 491 and MRAA sec. 2(a)-(b); "National Security Investment Programs" funds FAA secs. 103, 105, 106 and chapter 4 of part II. Updated `sfops-approps-annual` (Title III), `mraa-1962` (status note, source, checked date), the `mraa-1962` and `faa-1961` funded_by edges, and the Economic Support Fund glossary entry. The other headings the entries name (Contributions to International Organizations and for International Peacekeeping Activities, FMF, IMET, Peacekeeping Operations, MCC, Diplomatic Programs, the DFC accounts) and secs. 7008 and 7015 are unchanged.
- `wiki/CLAUDE_README.md`: inventory year for `leahy-laws`; 55 change records.
- Build: 22 statute pages, 1 executive order page, 0 case pages, 13 who's who entries, 0 study units, 37 edges, 113 source links (98 official). Check: 34 pages, 0 broken links; 12 phone pages, 0 problems.
- Commits: the owner committed 173ec60 ("initial build", with the December 12 fixes) and 2d26f94 (most of these corrections, made mid-edit); f6bd72e has the rest and the regenerated pages.
- First publish: `Rscript R/deploy.R publish "First publish"` pushed `gh-pages` 2267cce and the publish record 5360e64; the Pages workflow succeeded and https://rickmorgan2.github.io/foreign-affairs-wiki/ answers 200.
- National security wiki (D-003): the same `leahy-laws` and `fsa-1980` fixes; its check passed; uncommitted there. See its log.

**What failed**
- The first wording of the new Leahy record's section, "101(c) of division A, title II", rendered as "secs. 101(c) …" (the comma triggers the plural in `sec_word()`). A section that starts with "Title" gets no prefix, so it reads "Title II, International Narcotics Control heading".
- Federal Register full-text searches for "rescission" and "deferral" are swamped by ITC and agency-rule notices; the quoted term `"Impoundment Control Act"` with a date filter returns only the impoundment notices.
- No GAO decision on the January 2025 pause was found by web search; gao.gov refuses scripts.

**Open threads**
- Commit and publish the national security wiki's Leahy and FSA fixes; its home or About page should now link to this wiki (D-003).
- Smaller review items not acted on:
  - shared entries with no `checked` date fall back to the review date, so their pages say "Last checked December 11, 2026";
  - `ieepa-1977` cites Wikipedia for *Learning Resources v. Trump*;
  - the `food-for-peace-1954` CRS link goes to everycrsreport.com;
  - `pepfar-2003` has no records for the 2008, 2013 and 2018 reauthorizations;
  - the cases-page subtitle (`R/build_pages.R`) says "national security statutes";
  - the statute list's "About this list" note (`R/build_pages.R`) cites the Elie Wiesel Act, which has no entry here.
- Not verified: Pub. L. 119-103, the December 2026 stopgap, H.R. 7567, section numbers in `state-auth-2026`, and most of the 52 change records carried over from the national security wiki.
- `CLAUDE_DoS-organization.md` (repo root, committed in 173ec60): a plan for a State Department organization section. The owner has since decided to fold it into this wiki's docs and build it as a section here, alternating sessions with a study guide (next entry).
- Carried forward: owner review of the live site; check the Devex, The Hill, Congress.gov, GAO and Supreme Court links by hand; the watch list in `wiki/CLAUDE_README.md`, starting with the stopgap through March 19, 2027; court cases and flashcards not built.
- No local server is running from this session.

**Notes for picking this up**
- GovInfo public-law HTML is hard-wrapped: strip tags and join lines before searching it. Division F of Pub. L. 119-75 starts at the second "DIVISION F--".
- `stat_url()` links a hyphenated page (e.g. 3009-133) to the whole volume, not the page.

## 2026-12-12

### Review of the first edition and three fixes (committed in 173ec60)

**Task:** Review the first edition at the owner's request and fix what had to be fixed before publishing.

**What changed**
- `styles.scss`: the phone top bar read "U.S. NatSec Law"; it now reads "U.S. Foreign Affairs Law".
- `data/changes.yml`: an AECA record ended "after chadha-1983", an id carried over from the national security wiki; it now names *INS v. Chadha* (1983). A scan found no other stray ids.
- `build-act-2018`: says the FAA Reauthorization Act of 2018 was a Federal Aviation Administration bill, since FAA means the Foreign Assistance Act everywhere else here.
- The review checked citations and dates in all 23 entries from memory. It flagged five points, checked on December 14.

**Why / decisions**
- The phone title was measured with chromote, not screenshotted. At 390px the top bar is 89px tall with two rows for the old title, the new one and "Foreign Affairs Law" alike, so the title doesn't change the layout and the new one fits.

## 2026-12-11

### First edition built locally (uncommitted; D-001 to D-004)

**Task:** Build a foreign affairs and assistance wiki like the national security wiki, in its own repository, and show it locally before publishing.

**What changed**
- Engine copied from `../NatSecLaw/natsec-wiki/` into `wiki/` and adapted: ten new topics (`R/helpers.R`, `styles.scss`, `assets/graph.js`), new layer descriptions and eras, NDAA, objections, member, and version-1 code removed or left dormant, cases left out of the render until there are some, paths and names changed in `R/deploy.R`, `R/publish.R`, the Pages workflow, `Open wiki.cmd`, and the ignore files.
- Content: 22 statutes and one executive order in `data/statutes/` (inventory in `wiki/CLAUDE_README.md`); 37 edges; 13 Who's who entries; 25 glossary terms; 54 change records (52 carried over from the national security wiki, converted to name-only records where the changing law has no page here, plus new PEPFAR and DFC records); a new page, `aid-money.qmd` ("How foreign aid money moves").
- Build: 22 statute pages, 1 executive order page, 13 Who's who entries, 37 edges, 112 source links (97 official). Check: 34 pages, 0 broken links; 12 phone pages, 0 problems. Of 103 outside links, all tested returned 200 except Devex (two) and The Hill (one), which refuse scripts; Congress.gov, GAO, the Supreme Court, and agency sites were not tested.

**What was verified, and against what**
- New entries (`fsa-1980` text, `food-for-peace-1954`, `pepfar-2003`, `mraa-1962`, `build-act-2018`, `human-rights-reports`, `glomag-2016`, `unpa-1945`, `rescissions-2025`, `eo-14169`, `constitution-foreign-affairs`): section text and source credits at uscode.house.gov (current through Pub. L. 119-120); the first page of each older law in the Statutes at Large on GovInfo; GovInfo public law text for Pub. L. 119-28, 119-60 (DFC title), and 117-110 (Magnitsky sunset repeal); the Federal Register API for EO 14169.
- Status facts from secondary sources: PEPFAR's lapse (KFF), Food for Peace's move to USDA (Devex, CRS IF13162), the December 11 stopgap (Government Executive), and the March 2025 Supreme Court order (SCOTUSblog, ACLU).
- Shared entries kept the national security wiki's verified citations; their text was rewritten for this wiki.

**Why / decisions**
- Own repository and a copied engine (D-001); ten topics (D-002); full entries for shared laws in both wikis (D-003); first edition shown locally first (D-004).
- Claims not confirmed were cut: that the MCC can suspend a compact for scorecard performance, that "83 percent" of USAID programs were cancelled, and that a free-standing State authorization had not passed "in years".

**What failed**
- The old uscode.house.gov URL form (`view.xhtml?req=granuleid:...`) returns 404; use `/us/usc/119-120/t<title>/s<section>/`.
- Headless chromote screenshots of the graph look wrong (one huge node here, blank for the national security wiki); measuring node positions showed both graphs fit their panels. Don't trust graph screenshots; measure.

**Open threads**
- Nothing is committed or published. Before the first publish: commit, set Settings > Pages > Source to "GitHub Actions" on GitHub, then run `Rscript R/deploy.R publish`.
- Owner review of the local site.
- Check by hand: the two Devex links and The Hill link, and the Congress.gov, GAO, and Supreme Court links.
- Watch list in `wiki/CLAUDE_README.md`, starting with the stopgap through March 19, 2027 (not yet reported signed on December 11).
- Not built: court cases, a study guide, flashcards; candidates listed in `wiki/CLAUDE_README.md`.
- Shared-law facts must be kept in step with the national security wiki (D-003).
