# Log

Work log, newest first. One `### <task>` entry per unit of work under each date. Written by `/close-up-shop`. Decisions are in `DECISIONS.md`; current state is in `CLAUDE.md` and `wiki/CLAUDE_README.md`.

---

## 2026-12-15

### Organization section, Phase 5: authorities; and the national security wiki's handoff (uncommitted; D-003, D-005)

**Task:** On the owner's approval, Phase 5 of the organization section (authorities, with provisional administrative rows for every unit without a specific statute). Mid-session the owner added `handoff-foreign-affairs-wiki.md` (repo root, untracked), notes from the national security wiki's December 14 audit, and asked that it be addressed.

**What changed: the handoff**
- `R/helpers.R` `stat_pdfs`: four rows so cites in Statutes at Large volumes 139 and 140, which GovInfo has not posted (its link service answers HTTP 400), go to a page of the public law PDF: Pub. L. 119-28 (139 Stat. 467-470), 119-37 (139 Stat. 495-655), 119-75 (140 Stat. 173-739), 119-103 (140 Stat. 987-1010). Page ranges read from the PDFs' first and last pages with `pdftotext`; 139 Stat. 626 (sec. 5002 of div. E of 119-37), 140 Stat. 513, and 140 Stat. 1000 checked to land on the cited text. Six dead links on the site before the fix (139/626 four times, 140/1000, 140/1002); the handoff named only 119-75 and 119-103.
- `07_rights_orgs_agreements.yml` (`human-rights-reports`): the status note no longer implies the 1975 act created the country reports. Read in the 1975 scan (89 Stat. 860): sec. 116(b) let either foreign affairs committee require a written showing that aid benefits the needy, and 116(d) asked the President for a report on the steps taken under the section; the annual country report replaced 116(d) in 1977 (Pub. L. 95-88, sec. 111(a), per the uscode.house.gov amendment notes).
- The December 12, 2026 stopgap (funds the government through March 19, 2027) confirmed signed in news reports (CNBC, NBC, Time); not on GovInfo, whose newest law is Pub. L. 119-154 (December 2; 119-144 is missing). Updated `sfops-approps-annual` (status note, CNBC source), `food-for-peace-1954` and `irfa-1998` (whether the stopgap extends sec. 408 or USCIRF is unconfirmed), and the watch list.
- Coverage plan item 11 in `CLAUDE_README.md`: the laws the national security wiki added that this wiki lacks, as candidates for the owner to decide.

**Handoff report-back (for the national security wiki)**
- Applied: the volume 139/140 link fix (with two more laws, 119-28 and 119-37); the stopgap signing; the FAA sec. 116 point (see below).
- Did not apply, no such entry or wording here: Smith-Mundt's "what became the Voice of America" (our entry never said it); the Intelligence Oversight Act, PATRIOT Act, and Boland corrections; Defense appropriations 140 Stat. 174/175; the 1974 Turkey provision; the 1985/1986 Diplomatic Security Act date (ours says 1986). PEPFAR, the BUILD Act's 2031 date, and Sec. 7008 already matched.
- For the national security wiki to check: (1) its handoff says the 1975 act "does not require human rights reports"; the 1975 sec. 116(d) did require a report, on the President's steps to carry out the section, in the annual aid presentation, though not the country reports (89 Stat. 860). (2) It cites the Foreign Missions Act as "Title II of Pub. L. 97-241, 96 Stat. 273"; 96 Stat. 273 is the first page of the public law, while Title II's amendments begin at 96 Stat. 282 (sec. 202(a)), and the act's sec. 203 is at 96 Stat. 284 (uscode.house.gov source credits). (3) Pub. L. 119-28 and 119-37 links into volume 139 are dead too, if it cites them.

**What changed: Phase 5**
- Registry gap from Phase 3 fixed first: 40 units added (519 now). CN 25-032 rows with an empty action column (J/IRF, J/TIP, J/SEAS realigned under DRL; DRL/ILA renamed DRL/MNL; INR/ECON) and offices whose bureau symbol the import did not know (FSI and 27 schools and divisions realigned "to PERT", placed under HR; FSI/OH to A/SKS; five ISN offices kept "without change", placed under ACN and its renamed deputates ACN/CP and ACN/SA by inference from the renames, and listed for review as inferences; EUR-IO/EX under EUR). A/PRI/LS and CA/PPT/S/RM moved to A/SKS, where CN 25-032's table sends them. New conflict: CN 25-032's "PERT" against "Bureau of Human Resources" on the chart and in 2651a(q)(3).
- 27 U.S. Code sections fetched politely from uscode.house.gov and cached (`usc-5-5313` to `5315`, `usc-8-1104`, `usc-22-*`, `usc-31-901`, `usc-50-3003`); 22 U.S.C. 2654 returned 404. Every authority row was written from the cached text, with the public law that added the paragraph taken from the Law Revision Counsel's amendment notes.
- `authorities.csv`: 557 rows. 52 `establishing_statute`, 7 `functional_statute`, 20 delegations (from Phase 3), 478 `administrative`.
  - 2651a paragraphs mapped to units: (a)(2) D and D-MR; (b)(1) E and F (no paragraph of their own); (b)(2) T; (b)(3) R; (b)(4) M; (b)(5) P; (c)(2) DRL; (c)(3) INL; (c)(4) EEB; (c)(5)/(q)(1) A; (c)(6)/(g) CA; (c)(7)/(q)(3) HR; (c)(8)-(14)/(q)(4)-(10) the six regional bureaus and IO; (c)(15) ECA; (c)(16) DS; (e) CT; (f) GHSD (CN 25-032's chart titles its head the Global AIDS Coordinator); (h) PRM; (i) CDP; (l) S/SC; (p) MED; (q)(2) DT; (b)(3)(F) names GPA and R/PPR (functional, a mention).
  - Other statutes: 22 U.S.C. 2651 (S), 3928 (Director General, on HR), 3929 (OIG), 4021 (FSI), 4135 (Grievance Board), 4303(4) (OFM, permitted not required), 1741a (hostage envoy), 6411 (IRF), 7103(e) (TIP), 2731 (antisemitism envoy), 8 U.S.C. 1104(c) (Passport and Visa Offices, matched by name), and functional rows for 22 U.S.C. 2656 and 2651a(a)(3)-(4) (S), 4802 (DS), 4084 (MED), 50 U.S.C. 3003(4)(I) (INR).
  - Administrative rows, provisional until Phase 6, on every unit without an establishing statute; special notes for the Counselor, Legal Adviser, and Chief of Protocol, and for the eight Assistant Secretary-headed bureaus 2651a does not name (OES, ACN, PM, ET, GPA, DHR, INR, H).
- `conflicts.csv`: 9 new (46 in all): S/SC, IRF, and SEAS must report directly to the Secretary by statute but CN 25-032 put them under EEB or DRL; the Global AIDS Coordinator belongs in the Secretary's immediate office (2651a(f)); CDP's statutory line to the Deputy Secretary unless Congress gets 15 days' notice; MED's name; A/PRI/LS (CN 25-032 disagrees with itself); the North Korea envoy (22 U.S.C. 7817) and Tibet coordinator, with offices abolished.
- `unverified.csv`: 6 non-unit review items (Chief AI Officer, Pacific Islands Forum envoy, CFO, the two INA 104(c) matches, the Coordinator for International Energy Affairs) plus the 40 new units.
- Head titles from statute for the IRF, TIP, and antisemitism offices, FSI, and the hostage envoy; statute sources added to the units they establish.

**Coverage**

| | |
|---|---|
| Units | 519, all `unverified` |
| With a non-administrative authority | 48 (9.2%); 41 with an establishing statute |
| By depth (all / non-administrative) | 0: 1/1; 1: 28/12; 2: 102/27; 3: 180/8; 4: 148/0; 5: 60/0 |
| By family (all / non-administrative) | D 1/1, D-MR 1/1, E 30/3, F 16/8, M 257/12, P 66/8, R 28/4, S 78/6, T 42/5 |
| Sources | 65 (27 new U.S. Code sections) |
| Conflicts | 46 |

Link check (`dos_check_links()`, every URL in `authorities.csv` and `sources.csv`, 3 seconds apart): 85 URLs; 73 answered. The 9 state.gov URLs (the org chart, the telephone directory page, and the seven directory PDFs) returned 403, as expected for scripts; 3 Federal Register full-text URLs returned 429 (rate limit), and on a slower retry two answered 200 and one (2025-23458) was still rate-limited, with its cached copy in `data/raw/`. GovInfo check of the whole site (HEAD without redirects): all 275 GovInfo URLs in the built site and source lists resolve (an earlier pass had false failures from URLs extracted with trailing CSV fields or backslashes; rechecked clean). `deploy.R check`: 96 pages, 0 broken internal links; 12 phone pages, 0 problems; build line 'Built 76 statute pages, 2 executive order pages, 0 case pages, 14 who's who entries, 4 study units, 131 edges, 301 source links (285 official)'; 'Organization registry: 519 units, 557 authorities, 65 sources; validation passed'.

**Why / decisions**
- The owner approved the Phase 5 plan and adding the administrative rows now (D-005). Each says it is provisional, so a reader is not told a unit has no statute when Phase 6 has not yet searched.
- Where the reorganization conflicts with a statute, the registry follows the newer organizational record and the conflict says the statute is unchanged; deciding which is right is not ours.
- A unit got an authority row only when a cached source ties the statute to it. The CFO and the Counselor, Legal Adviser, and Chief of Protocol were left without a statute row because nothing cached says which officials fill the positions.

**What failed**
- 22 U.S.C. 1741b turned out to be the Hostage Recovery Fusion Cell and 1741c the Hostage Response Group; the envoy is 1741a.
- 22 U.S.C. 2654 returns 404; 2655 redirects to the combined repeal note for 2653 and 2655.
- The March 2026 directory files have no domestic office symbols, so the IRF and TIP offices keep CN 25-032's J/ symbols.

**Open threads**
- Phases 1 to 5 of the organization section and the handoff fixes are uncommitted; commit and publish only when the owner asks. The hidden section page goes live with them.
- FAM *Authorities* subsections (Phase 5) and all 1 FAM checks wait on fam.state.gov.
- Phase 6 next: tiers and amendment targets; the search of Title 22, defense authorization acts, and authorization acts for other establishing language (start with the Coordinator for International Energy Affairs, Global Women's Issues, Global Criminal Justice, the Arctic envoy, and the Historian's FRUS duties, 22 U.S.C. 4351, which no source yet ties to FSI/OH).
- The December 12 stopgap's public law number and text: add when on GovInfo, and check its extensions (sec. 408, USCIRF, farm bill).
- The handoff's shared-law candidates (coverage plan item 11) need the owner's decision.
- `handoff-foreign-affairs-wiki.md` sits untracked in the repo root; the owner decides whether to keep it.
- Carried forward from Phase 3: OIG reports and other downloads in `data/review/to_download.csv`; Phase 7 embassy choice (Accra by default); the national security wiki items (smith-mundt Fulbright-Hays record, fraa-1972 Deputy Secretary note, state-auth-2026 consular wording in both wikis); study units 5-8; `topics.yml` units; coverage batches 7-10; D-007.

**Notes for picking this up**
- Phase 5 scripts are in the scratchpad (`p5_gap.R`, `p5_auth.R`); the registry files are the record.
- `usctext.py` in the scratchpad prints a cached uscode.house.gov page's text and source credit; the page body starts after "Jump To:".

## 2026-12-14

### Organization section, Phase 3: the office level and more current sources (uncommitted; D-005)

**Task:** On the owner's instruction: parse CN 25-032's office table into the registry, and find more about the Department's current organization so the chart is useful, informative, and accurate.

**What changed**
- Office table: pages 108 to 131 of CN 25-032, 736 rows, parsed by word position (`pdftools::pdf_data`): U/S family, bureau, org code, symbol, name, type, disposition. Saved with page numbers to `data/review/cn25032_office_table.csv`. Dispositions: 410 no significant change, 124 abolish, 96 merge, 72 realign, 17 rename, 11 new, 6 other wording.
- `data/registry/units.csv`: 426 offices, deputates, and directorates added (kept, realigned, renamed, or new), all unverified, `as_of` 2025-05-29, under parents found by symbol prefix; 479 units in all. Renamed offices take the new name and symbol from the disposition. Offices realigned to M/GA, DT, F, T, or EEB were moved to those parents by hand from their dispositions.
- Cross-check with the March 2026 directory's country offices: 21 regional offices confirmed (source added, `as_of` 2026-03-02); 23 directory symbols not in CN 25-032 recorded as conflicts, with likely matches (EAP/K and EAP/KM, EAP/CM and EAP/CHINA, NEA/ELA and NEA/LEV, SA/AR and SCA/A).
- 21 Federal Register delegation texts (July 2025 to October 2026) cached; 20 recorded as `delegation_of_authority` rows on 12 units, and as sources on the units they name.
- H.R. 5248 (PROFIT Act of 2026): bill status and House-passed text cached from GovInfo. 'Under Secretary for Economic Affairs', the label on the June 2026 chart, was the introduced bill's title; the House-passed text and the Department's own 2025-2026 delegations keep 'Economic Growth, Energy, and the Environment', which is now the unit's official name. The bill is with Senate Foreign Relations (June 9, 2026).
- Conflicts: 35 in all (R resolved by CN's own table; F resolved by the delegations; E explained by the bill; CT's head recorded as both 'Coordinator for Counterterrorism' (statute, delegation No. 622) and the chart's rank; SCA/A given to two offices in CN 25-032).
- `data/review/to_download.csv`: State OIG reports (stateoig.gov refuses scripts): the July 2026 evaluation of USAID functions (AUD-FA-26-17), the IO report (ISP-I-26-03), a grant oversight report naming the Bureau of Global Acquisitions (WISP-26-03), the FY2026 work plan, and the 2026 inspection of Embassy Accra (for Phase 7).
- Coverage: 479 units, all unverified; 76 supported by a source dated after May 2025; 12 with an authority; depth 1 to 6 (1, 28, 101, 174, 134, 41). Registry validation passes: 479 units, 20 authorities, 38 sources.

**What failed**
- A first import used `sub()` with vector arguments and only the first pattern applied (R warned); the registry was restored to the 53-unit skeleton and the import rerun with a vectorized fix.
- stateoig.gov refuses scripts (HTTP 403), like state.gov.

**Open threads**
- Waiting on the owner: the OIG reports and the other pages in `data/review/to_download.csv`; 1 FAM if fam.state.gov returns.
- The five ISN offices kept by CN 25-032 have no clear parent; A/SKS (the destination of two realigned offices) is not yet a unit.
- Lineage: record abolished and merged offices as units with successors once a post-reorganization source confirms the change.
- Phases 4 to 6 (depth, authorities, tiers) and the embassy (Phase 7, Accra by default, pending the owner's choice).
- Commit and publish the organization work when the owner asks.

### Organization section, Phase 2 part 2 and Phase 3 begun: the official chart and a 53-unit skeleton (uncommitted; D-005)

**Task:** On the owner's choice (December 14): start the skeleton from the sources in hand, keep every unit unverified until 1 FAM can be checked, and use archived FAM copies as a fallback.

**What changed**
- Source: the official organization chart, "U.S. Department of State, June 2026" (one page, created June 15, 2026), which the owner saved from https://www.state.gov/department-of-state-organization-chart into `docs/state-dept/`; copied into `data/raw/` and recorded as `state-org-chart-2026-06-15` (the `docs/` copy is wiped by the next render).
- Read the chart's words with positions (`pdftools::pdf_data`) and looked at a rendered image for the connecting lines.
- `data/registry/units.csv`: 53 units: the Secretary; the Counselor and the Chief of Staff; the Deputy Secretary and the Deputy Secretary for Management and Resources; the Executive Secretariat; six Under Secretaries (P, E, T, R, M, F); their bureaus and offices (P 7, E 4, T 5, R 2, M 11, F 5); and seven offices on the Secretary's line (OCR, INR, OIG, H, L, S/P, S/CPR). Official names come from CN 25-032 where it matches the chart, otherwise the chart's label; head titles from the chart; all `unverified`, `as_of` 2026-06-15. The chart's asterisk note ("pursuant to statute ... report directly to the Secretary for certain purposes") is recorded for DT's Chief Information Officer and DS's Assistant Secretary.
- `data/review/unverified.csv`: one row per unit with the reason. `data/review/conflicts.csv`: 10 rows, including the E, R, and F Under Secretary titles, EUR, GA, CGFS, S/P, IO, the HR lineage (GTM, planned as PERT in May 2025, HR on the 2026 chart), and GHSD's parent (CN 25-032 planned a move to E; the chart shows F).
- `R/dos_validate.R`: units with status `unverified` may lack a tier until confirmed but must be on the review list; the root rule checks the office symbol `S`, since unit ids are lowercase slugs.
- Registry validation passes: 53 units, 0 authorities, 15 sources.
- The owner's saved Telephone Directory page (https://www.state.gov/telephone-directory/) and its seven PDFs (`data/raw/directory/`), all recorded as sources. The PDFs sit at 2019 upload paths, but each is a report generated by Global Information Services (A/GIS): five dated March 2, 2026 on their covers (Abbreviations and Symbols, Country Offices, Field Offices, Chanceries, Key Officers) and two September 16, 2025 (Geographic Index, Liaison Offices). Country Offices gives the country desks under each regional bureau by office symbol (no office names; a few symbols look stale, such as SA/AR for Afghanistan); Key Officers gives each post's positions and other agencies at post, for Phase 7 (names are never recorded). The page's "Office Symbols" link goes to 4 FAH-1 H-420 on fam.state.gov.
- A state.gov page of officials' biographies (policy-issues/department-organization, 382 items) was looked at by the owner and set aside: it lists people, not units.

**Why / decisions**
- Every unit stays `unverified` rather than `active`: the chart is official and current, but the plan requires reconciling against 1 FAM, and active units need authorities and tiers (Phases 5 and 6).
- CN 25-032 describes intent as of May 2025; where it differs from the June 2026 chart, the chart is used and the difference recorded, not settled.

**What failed**
- pdftotext here is the xpdf build and has no `-bbox` option; `pdftools::pdf_data()` gives word positions instead.
- fam.state.gov also fails for the owner in a browser. Its DNS record resolves (169.253.172.143, the same on Comcast, Google, and Cloudflare resolvers) but the server never answers. A second data.gov record (1 FAM 000-050, identifier 014D000156) also links only to fam.state.gov; it confirms the chapter list 010 to 050.

**Open threads**
- 1 FAM: retry fam.state.gov in a later session; otherwise archived copies (Library of Congress or Internet Archive) need either a permission change for scripted requests or the owner saving pages by hand.
- Next in Phase 3: parse CN 25-032's office-by-office action table (about 500 rows) into offices and lineage (abolished or merged units with successors), all unverified.
- Commit and publish Phases 1 to 3 when the owner asks (the section's page stays hidden).
- All other threads in the Phase 1 entry below stay open.

### Organization section, Phase 2: sources, part 1 (uncommitted; D-005)

**Task:** Fetch and cache the organization section's primary sources. The owner asked on December 14 to work through the remaining phases.

**What changed**
- Cached in `wiki/data/raw/` (ignored by git) and recorded in `data/registry/sources.csv` with retrieval date and SHA-256: 22 U.S.C. 2651, 2651a, and 2656 (uscode.house.gov, through Pub. L. 119-120); 22 CFR Part 5 (eCFR, up to date as of 2026-12-11); a Federal Register search of State notices titled "Delegation of Authority" (25 since January 2025); and CN 25-032, the May 2025 reorganization notification (136 pages).
- CN 25-032's copy is hosted by a third party (a Squarespace file found by web search), not on state.gov; its sources.csv title says so. It is marked "Sensitive But Unclassified" and names officials; the registry records facts from it, never names. Its text extracts cleanly with pdftotext: the transmittal letter (to the six foreign affairs and appropriations committees; legal basis sec. 7015 and 7063 of the FY2024 act as continued, and sec. 34 of the Basic Authorities Act, 22 U.S.C. 2706), bureau-by-bureau descriptions with office symbols, and org charts whose text comes out in layout order and will need page-by-page reading.
- `data/review/to_download.csv`: the pages the owner must save by hand (1 FAM contents, 1 FAM 010, the state.gov org chart, and the data.gov dataset's file).
- `R/dos_fetch.R`: `dos_sha256()` now uses `digest` (openssl's hash type would not combine with the CSV's text column).
- Registry validation passes: 0 units, 0 authorities, 6 sources.

**What failed**
- fam.state.gov: no connection from scripts (curl and httr2 time out). state.gov: HTTP 403 with a "Technical Difficulties" page, including `/data.json`. Per the fetch rule, no further tries; the owner downloads.
- catalog.data.gov: the dataset record (identifier 216300, modified 2026-08-17) exists but lists no distribution file; the catalog search page redirects to the home page for scripts; the old CKAN API path returned 404.
- The eCFR versioner API rejects `current` as a date; use the title's `up_to_date_as_of` date from `/api/versioner/v1/titles.json`.
- A check of whether the Internet Archive holds copies of the blocked pages was refused by the session's permission check; archived copies were not used.

**Open threads**
- Waiting on the owner: save the pages in `data/review/to_download.csv` and register them with `dos_register_local()`, or say where they are. 1 FAM 010 supplies the level vocabulary and the FAM link pattern; the 1 FAM contents page supplies the chapter list for the next round of downloads.
- Phase 3 (skeleton) can start from CN 25-032, 2651a, and the 2025-2026 delegations, but the plan requires reconciling against 1 FAM; units supported only by CN 25-032 (a statement of intent dated May 2025) should be confirmed by a later source before they are marked active.
- Commit and publish Phases 1 and 2 when the owner asks.
- All other threads in the Phase 1 entry below stay open.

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
