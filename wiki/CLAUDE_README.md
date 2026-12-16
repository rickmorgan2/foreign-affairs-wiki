# CLAUDE_README: U.S. Foreign Affairs and Assistance Legislation Wiki

Read this at the start of a session that works on the wiki. It describes the project, how the data is structured, and the rules for extending it. The engine is a copy of the national security wiki's (`../../NatSecLaw/natsec-wiki/`, D-001); its `CLAUDE_README.md` documents features this wiki has kept but not yet used, such as court cases, study units, and the NDAA records.

## What this project is

A Quarto website, rendered with R, that works as a wiki and knowledge graph of U.S. foreign affairs and foreign assistance statutes:

- One page per statute, linked to its official text on GovInfo, with a few executive orders.
- A "How foreign aid money moves" page (`aid-money.qmd`) that follows aid from the budget request to a payment overseas.
- A Who's who page of committees and agencies, a glossary with term popups, a timeline, a knowledge graph, a Laws in flux list, and a Sources page.
- A study guide with ordered units and flashcards, being written (D-006; see Study guide below).
- A State Department organization section, planned (D-005; see its chapter below).
- Not yet built: court cases.

## Audience and tone

The readers are congressional staff, interns, and newcomers, as in the national security wiki (NS D-010):

- Neutral and nonpartisan, in the manner of a Congressional Research Service product. Describe positions and attribute them; never argue one.
- Bottom line first: the first sentence of a summary says what the law does.
- Precise citations a staffer can draft from: section numbers, U.S. Code cites, public law numbers, Statutes at Large pages.
- Plain words and short sentences. Third person on statute pages; "you" only in study guide instructions. Define terms of art on first use in the study guide.
- No dollar amounts for programs (NS D-011); statutory caps and thresholds are fine.

## Architecture

```
data/statutes/*.yml         content, one entry per statute (source of truth)
data/edges.csv              graph edges (source of truth)
data/institutions.yml       Who's who entries (source of truth)
data/glossary.yml           glossary terms (source of truth)
data/topics.yml             what each topic covers, for the home page (source of truth)
data/changes.yml            later laws that changed an entry (source of truth)
data/cases.yml, data/study/units.yml, data/ndaa_acts.yml   empty for now; the engine still reads them
data/text_links.csv         readable text for laws whose official copy is a scan
data/reference_sources.csv  general sources
data/research_sources.csv   sources consulted for the current edition
R/helpers.R                 loaders, vocabularies, layers, eras, colors, official link builders
R/build_pages.R             validates data; writes statutes/*.qmd, _includes/wiki-data.html, manifests
R/deploy.R, R/publish.R     local runner and publish mode
R/check_site.R              `check` mode: internal links, and phone width and JS errors with chromote
R/dos_helpers.R             organization section (D-005): file layout, vocabularies, loaders, link builders
R/dos_validate.R            organization section: validation run by every build; dos_check_links() by hand
R/dos_fetch.R               organization section: polite, cached fetching (dos_fetch, dos_register_local); never run by the build
R/dos_pages.R               organization section: unit page generator (not wired to the render until Phase 8)
data/registry/*.csv         organization registry: units, authorities, amendment_targets, sources, vocab (source of truth)
data/review/*.csv           organization review lists: conflicts, unverified
data/raw/                   cached downloads for the organization section; ignored by git
state-dept/index.qmd        organization overview, a placeholder outside the menu and search until Phase 8
assets/*.js                 graph, statute table, statute-page graph
statutes/*.qmd              GENERATED, never edit
docs/                       GENERATED site; ignored by git
index.qmd aid-money.qmd graph.qmd whos-who.qmd in-flux.qmd sources.qmd manifest.qmd about.qmd   top-level pages
study/glossary.qmd study/timeline.qmd                                                            reference pages
```

To change content, edit YAML or CSV and render. The statute entry schema, official link rules, change-record rules, and glossary rules are the national security wiki's; see its `CLAUDE_README.md`. In short: every statute needs at least one of `public_law`, `stat`, `usc`, or `usc_path`; `[[id]]` links work in `summary`, `significance`, and `provisions`; a change record has `by` (a wiki id) or `law` with `public_law` and `date`; and every record with `by` needs an edge.

## Shared laws (D-003)

These entries also exist in the national security wiki, where their citations and change records were first verified: `faa-1961`, `aeca-1976`, `ieepa-1977`, `leahy-laws`, `sfops-approps-annual`, `impoundment-1974`, `state-basic-1956`, `fsa-1980`, `farra-1998`, `state-auth-2026`, `millennium-challenge-2003`, `glomag-2016`, `unpa-1945`, `case-zablocki-1972`, `title22-usc`, `state-auth-1983`, `fraa-1985`, `fraa-1972`, and `smith-mundt-1948`. Keep facts in step: when a status, citation, or change record changes in one wiki, change it in the other. The text (summary, significance, topics) is written for each wiki's readers and may differ.

## Controlled vocabularies

Topic keys (D-002): `foundations` (Constitution and the Code), `state-dept` (the State Department and the Foreign Service), `purse`, `development`, `humanitarian` (global health and humanitarian aid), `security-assistance`, `sanctions`, `human-rights`, `multilateral` (international organizations), `agreements` (treaties and international agreements). Each statute lists one or more, lead topic first. Adding a topic means editing `topic_labels`, `topic_short`, and `topic_colors` in `R/helpers.R`, the `$topics` map and `$t-` variables in `styles.scss`, `TOPIC_ORDER` in `assets/graph.js`, and `data/topics.yml`.

Layers: `constitution`, `framework`, `authorizing`, `provision`, `order`, `code` (descriptions in `layer_desc`). Status keys: `in-force`, `partly-expired`, `lapsed`, `repealed`, `superseded`. Edge relations: `amends`, `repeals`, `succeeds`, `relies_on`, `constrains`, `enacted_in`, `part_of`, `funded_by`, `related` (and `ruled_on`, built from cases).

## Accuracy rules

1. Verify every citation against the primary text: the current U.S. Code at uscode.house.gov (`/us/usc/119-120/t<title>/s<section>/`, current through Pub. L. 119-120 as of December 2026), the Statutes at Large on GovInfo (`govinfo.gov/link/statute/<vol>/<page>` opens the law; `pdftotext` reads the first page), GovInfo's public law text since 1995, and the Federal Register for orders.
2. Never write that a law depends on an order; an order draws its power from the Constitution or a statute.
3. Where the status of a law is changing, end its status note with "Check current status." and cite the source; it then appears on Laws in flux.
4. Attribute characterizations ("the State Department has called it ...") and contested facts.

## Study guide (D-006)

`data/study/units.yml` holds the units; `R/build_pages.R` writes `study/units/*.qmd` from it (GENERATED, never edit). `study/index.qmd` (the authority stack and the list of units) and `study/flashcards.qmd` (statutes, cases, and key terms, with spaced review) read it too. The unit schema is the national security wiki's (its `CLAUDE_README.md`, "Study units"):

- `id`, `number`, `title`, `question`, `overview` (two short paragraphs: what the unit covers, then how the readings fit together), `objectives`.
- `core`: the reading path, in order. `notes`: a study note for each core reading, keyed by statute id, saying what to read in it and how it connects; the build stops if a note names a statute not in `core`.
- `further`, optional `cases` and `pages` (extra links, `href` relative to `study/units/`).
- `terms` (`term`, `definition` of 30 words at most, `more` of two to four sentences, optional `aliases` and `hover: false`); unit terms join the glossary and popups ahead of `data/glossary.yml`, and a term two sources define keeps its first definition.
- `questions` (`q`, `a`), and `issues` (Issues for Congress: `q`, `context`, and two or more neutral `sides`, with no answer key).

Notes, answers, contexts, and sides may use `[[id]]` links, and must be supported by the linked entries. Every statute should be in at least one unit; the build lists any that are not. Reading progress and flashcard boxes are saved in the browser under `fa-wiki-read-<id>` and `fa-wiki-box-<id>`, prefixed because both wikis share the rickmorgan2.github.io origin.

Planned units (D-006): 1 Where foreign affairs powers come from; 2 Running the State Department and the Foreign Service; 3 Paying for foreign policy; 4 Development assistance; 5 Global health and humanitarian aid; 6 Security assistance and arms transfers; 7 Sanctions and human rights tools; 8 International organizations and agreements.

## State Department organization section (D-005)

A fully sourced map of the State Department's organization, from the Secretary down to the lowest publicly documented unit, plus one real embassy in detail. Each unit links to its statutory and legal authorities and says what it would take to abolish, merge, rename, or move it. It is a section of this wiki, built by this wiki's engine and published with it. Accuracy and sourcing matter more than polish: **never invent an office, office symbol, title, or citation.** Anything not verified from a primary source is recorded as unverified. Working rules for sessions on this section are in `CLAUDE.md`.

A reader must be able to:

1. Browse the full hierarchy as an interactive org chart.
2. Open any unit and see its official name, office symbol, head (by title), parent, subordinate units, functions, and authorities.
3. Click through to the primary-source text of every authority cited.
4. See where each fact came from and when it was retrieved.

### Terminology

Use the Department's own terms, from the Foreign Affairs Manual (FAM) and Department organization charts; not corporate terms ("department," "team," "division head") unless the Department uses them.

- **Organizational levels:** the hierarchy defined in **1 FAM 010** (bureau, office, division, branch, staff, unit, and so on). Take the exact definitions from 1 FAM 010 and cite them on the section's "About the structure" page; do not assume them.
- **Family:** an Under Secretary and the bureaus reporting to that Under Secretary ("P family," "M family").
- **Office symbols:** exactly as written (`S/P`, `S/ES`, `L`, `INR`, `CA`, `DS`, `PM`). Required for every unit.
- **Titles of heads:** whatever the source uses: Secretary, Deputy Secretary, Deputy Secretary for Management and Resources, Under Secretary, Assistant Secretary, Coordinator, Special Envoy, Special Representative, Ambassador-at-Large, Director, Principal Deputy Assistant Secretary (PDAS), Deputy Assistant Secretary (DAS), Office Director. No personal names; if they are ever added, they go in a separate dated file.
- **Kinds of authority** (`authority_type`), kept distinct:
  - `establishing_statute`: a law that creates the position or unit (for example 22 U.S.C. 2651a).
  - `functional_statute`: a law the unit administers or carries out.
  - `delegation_of_authority`: a numbered Delegation of Authority, usually published in the Federal Register as a Public Notice.
  - `executive_order`: an executive order or presidential memorandum.
  - `regulation`: 22 CFR and other CFR provisions.
  - `fam`: the unit's functional statement in the FAM or FAH.
  - `administrative`: the unit exists under the Secretary's general authority to organize the Department (22 U.S.C. 2651a(a)(4), 2656) and has no unit-specific statute. Label this explicitly; the authority field is never blank.

### Current structure, and the 2025 reorganization

The Department was substantially reorganized in 2025: bureaus were eliminated, merged, or renamed, and the former "J family" functions moved under a foreign assistance and humanitarian affairs Under Secretary. FAM chapters, older org charts, and secondary sources are often stale. For every unit, record whether it is `active`, `abolished`, `merged`, or `renamed` as of the latest source; keep abolished and renamed units with `status` and `successor_id` so the site shows lineage; stamp every page with an "as of" date. The families below are a sanity check only; verify every name, symbol, and reporting line:

- S: Office of the Secretary and offices reporting directly to the Secretary
- D: Deputy Secretary; D-MR: Deputy Secretary for Management and Resources (verify current status)
- P: Under Secretary for Political Affairs (regional bureaus, IO)
- E: Under Secretary for Economic Growth, Energy, and the Environment
- T: Under Secretary for Arms Control and International Security
- M: Under Secretary for Management
- R: Under Secretary for Public Diplomacy (and Public Affairs; verify current title)
- F: Under Secretary for Foreign Assistance and Humanitarian Affairs (verify exact title and symbol)

### Reorganization law: what it takes to change each unit

Each unit page answers two questions: what legal action would abolish, merge, rename, or move the unit, and exactly which provision Congress would have to amend. Every unit gets one `reorg_tier`; when several apply, use the most protected and record the others in `notes`.

- **Tier 1, statutory positions and bureaus in 22 U.S.C. 2651a (legislation required).** Section 1 of the State Department Basic Authorities Act of 1956 ([[state-basic-1956]]) requires specific positions and bureaus. Pub. L. 119-60 ([[state-auth-2026]], secs. 5111-5162) rewrote much of it in December 2025, so take every paragraph letter from the current text at uscode.house.gov, not from older lists. The owner's plan named, to be verified: the Deputy Secretary and Deputy Secretary for Management and Resources; Under Secretaries for Arms Control and International Security, Public Diplomacy, Management, and Political Affairs; named Assistant Secretaries; the Coordinator for Counterterrorism; the HIV/AIDS coordinator (2651a(f)); the Bureaus of Consular Affairs, Population, Refugees, and Migration, and Cyberspace and Digital Policy; the Office of Sanctions Coordination; a Chief AI Officer; a Special Envoy to the Pacific Islands Forum; the Office of Medical Services; and the bureaus listed in a later paragraph. Caps on the number of Under Secretaries and Assistant Secretaries (verify the current figures) also need legislation to exceed, plus conforming Executive Schedule changes (5 U.S.C. 5314, 5315). Functions are not units: under 2651a(a)(3) the Secretary may exercise any authority vested in a Department official except the Inspector General's and the Chief Financial Officer's, and under (a)(4) may delegate functions, so a statutory unit's functions can move administratively while the unit stays in law. State this on every Tier 1 page.
- **Tier 2, units established by other statutes (legislation required):** for example the Inspector General (22 U.S.C. 3929) and the offices created by subject-matter acts (coverage batch 6: [[irfa-1998]], [[tvpa-2000]], [[gasra-2004]], [[nkhra-2004]], [[tibetan-policy-2002]], [[sanctions-coordination-2020]], [[levinson-hostage-2020]]). Not the Coordinator for International Communications and Information Policy: Pub. L. 103-236 sec. 162(k) struck the office language of 22 U.S.C. 2707 in 1994, leaving the function with the Secretary, so a unit of that name today is Tier 4 unless another statute is found. Searching Title 22, NDAAs, and authorization acts for "establish within the Department of State" and similar language is a required Phase 6 task.
- **Tier 3, units named or funded in appropriations law (notification and funding conditions):** 22 U.S.C. 2706 (sec. 34 of the Basic Authorities Act; 15 days' notice to the foreign affairs and Appropriations Committees before covered reprogrammings and personnel reductions, with a health-and-welfare waiver and notice within 3 days; verify the text); sec. 7015 of the annual State-foreign operations act ([[sfops-approps-annual]]) and any section that sets a floor for or names an office (these expire with the act, so record the fiscal year and public law; report and explanatory statement language is not law and is tagged `report_language`); and the reorganization authorities of the [[farra-1998]] (22 U.S.C. 6611 and following).
- **Tier 4, administratively created units (Secretary's authority; most offices, divisions, and branches):** 22 U.S.C. 2651a(a)(4) and 2656; no statute needs amending. Instruments: a Congressional Notification if funds, programs, or positions move (Tier 3 rules); an update to the unit's 1 FAM chapter; new or revised Delegations of Authority; and, if positions are cut, reduction-in-force rules (5 U.S.C. 3502 and 5 CFR Part 351 for the Civil Service; the controlling sections of the [[fsa-1980]] for the Foreign Service, to be identified).
- **Tier 5, whole agencies:** historically abolished or moved into State by statute, such as the [[farra-1998]] for USIA and ACDA, under which a reorganization plan took effect no sooner than 90 days after it went to the committees (22 U.S.C. 6601). General presidential reorganization authority (5 U.S.C. 901 and following) has lapsed; verify when and say so on the site.

**Identifying the provision to amend.** Title 22 is not positive law, so Congress amends the underlying act. Every amendment target is written the way a drafter writes it: "Section 1(c)(6) of the State Department Basic Authorities Act of 1956 (22 U.S.C. 2651a(c)(6))". For each Tier 1 to 3 unit record: (1) the primary target, with the act section taken from the uscode.house.gov source credit and the Law Revision Counsel's classification tables; (2) the act's current text in GovInfo's Statute Compilations (COMPS), with the short operative phrase ("There shall be in the Department of State ..."); (3) the action (strike, redesignate, or amend) and a one-line effect, never bill text; (4) conforming provisions that also name the unit, found by full-text search (cross-references in 2651a, Executive Schedule entries, reporting requirements, appropriations provisions); and (5) the public law and section that added the provision, and later amendments.

### The embassy

Model one full overseas mission, a real post so every element can be sourced. Default exemplar: **U.S. Embassy Accra, Ghana**; alternates Dakar and Abidjan. At the start of Phase 7, compare the three on sources, especially the most recent Office of Inspector General inspection, recommend one, and wait for the owner's approval. Then build a generic "Embassy template" page that uses the exemplar as its worked example.

- **Sources:** 2 FAH-2 H-110 (Chief of Mission authority and overseas staffing) with the 2 FAM 110 series; OIG inspection reports (oig.state.gov; use the most recent and note its date); the embassy's website; 7 and 9 FAM (consular), 12 FAM (Diplomatic Security, including 12 FAM 430 on the Marine Security Guard Program), 6 FAH-5 (ICASS), 3 FAM (Locally Employed Staff); other agencies' pages for their element at post.
- **Terms:** mission, post, section, unit, office, agency at post, Country Team, constituent post, American Presence Post.
- **Structure to verify at the post:** the Chief of Mission (the Ambassador, or the Chargé d'affaires, a.i.), with authority from sec. 207 of the Foreign Service Act (22 U.S.C. 3927), the President's Letter of Instruction, and the act's appointment provisions (identify the section); the Front Office (Deputy Chief of Mission); the Country Team, modeled as a body, not a unit; State sections under the post's own names (political, economic, or combined; public diplomacy; consular with American Citizen Services, nonimmigrant and immigrant visas, and fraud prevention; management with its offices; the Regional Security Office with the local guard force, surveillance detection, and the Marine Security Guard Detachment under 10 U.S.C. 8183, the State-Marine Corps agreement, and 12 FAM 430; any INL or assistance office, and what assistance functions remain after USAID's absorption); other agencies under Chief of Mission authority, only those confirmed at the post, each with its own authority and home-agency parent (candidates: the Defense Attaché Office and Office of Security Cooperation, the Commercial Service, the Foreign Agricultural Service, CDC, Peace Corps, Justice, Homeland Security, and Treasury elements, the Millennium Challenge Corporation, regional offices); Locally Employed Staff (the authority for local compensation plans, and counts where the OIG gives them); and ICASS shared services, where sourced.
- **Two reporting lines:** sections report to the Chief of Mission through the DCM but take functional direction from a Washington bureau (consular to CA, the RSO to DS, management to the M family); other agencies report to their home agency. Record `parent_id` (post chain of command) and `functional_parent_id` (Washington bureau or home agency); the tree can show either.
- **Reorganizing a post:** the Chief of Mission's position and authority are statutory (target: sec. 207 of the Foreign Service Act, 22 U.S.C. 3927); State sections are Tier 4; changing another agency's staffing at post needs Chief of Mission approval through the NSDD-38 process recognized in 22 U.S.C. 3927a, which also requires periodic review of staff elements (record the cycle from current statute); the Marine detachment rests on 10 U.S.C. 8183, which is positive law, so the U.S. Code section is itself the drafter cite (`usc_positive_law = TRUE`); and opening, closing, or downgrading a post triggers notice under 22 U.S.C. 2706 and sec. 7015 of the appropriations act (verify that closure and downgrade are covered) plus any post-specific law.

### Primary sources, in priority order

1. **1 FAM (Organization and Functions):** https://fam.state.gov/Volumes/Details/01FAM. Bureau chapters have *Responsibilities*, *Organization*, and *Authorities* subsections (for example 1 FAM 241.3 for the Legal Adviser). Record the change transmittal (CT) number and date for each chapter.
2. **"State Organization Structure" dataset on data.gov**, from the Under Secretary for Management (catalog.data.gov, identifier 216300): the bureau and office skeleton.
3. **The official organization chart:** https://www.state.gov/department-of-state-organization-chart
4. **The 2025 reorganization notification (CN 25-032)**, its org charts, and Tab 2 descriptions; effective about July 1, 2025. Where it conflicts with an unrevised FAM chapter, record both and flag the conflict.
5. **Statutes:** uscode.house.gov first, then GovInfo. Core: 22 U.S.C. ch. 38 (2651a, 2656), the Basic Authorities Act, the Foreign Service Act (22 U.S.C. ch. 52), the Inspector General Act, the Foreign Assistance Act, the Arms Export Control Act, the Immigration and Nationality Act (consular), and the Omnibus Diplomatic Security and Antiterrorism Act of 1986.
6. **Regulations:** eCFR, starting with 22 CFR Part 5 (Organization).
7. **Delegations of Authority and executive orders:** the Federal Register.
8. **CRS reports:** context and cross-checks only, never the authority.

**Link formats.** U.S. Code: `https://uscode.house.gov/us/usc/119-120/t{title}/s{section}/` (the `view.xhtml?req=granuleid:...` form in the owner's original plan returns 404), with the subsection pinpoint in the cite text, e.g. `22 U.S.C. 2651a(b)(3)`. CFR: `https://www.ecfr.gov/current/title-{T}/section-{P}.{S}` or `/part-{P}`. FAM: `https://fam.state.gov/fam/01fam/01fam{NNNN}.html` (verify in Phase 2). Public laws: GovInfo's link service, `https://www.govinfo.gov/link/plaw/{congress}/public/{number}`, which scripts can check (Congress.gov refuses them). Federal Register: the document's federalregister.gov page. COMPS: the GovInfo compilation of the act.

**Banned sources:** Grokipedia, NewsTarget, NewsInsights, The Pricer. Wikipedia only to find a primary source, never as the authority. (Proposed for the whole wiki in D-007.)

### Data model

Flat files in `data/registry/` are the source of truth; pages are generated from them. Items for human review go in `data/review/` (`conflicts.csv`, `unverified.csv`). Cached source files go in `data/raw/` (ignored by git; `sources.csv` keeps each file's hash). Every file exists from Phase 1 with its header only; `dos_load()` stops if a file is missing or its columns differ from `dos_columns`. `vocab.csv` (`field`, `value`, `label`, `source_id`, `notes`) holds controlled values that must come from a source, such as unit levels from 1 FAM 010 and the current family codes; a field is checked only once it has rows, so nothing is assumed before Phase 2. A source's own date goes in `version_or_ct` (for a FAM chapter, its transmittal number and date): the rule against active units resting only on pre-2025 sources reads the latest year there. A unit still being built has status `unverified`, must be listed in `data/review/unverified.csv` with the reason, and may lack its tier and authorities until it is confirmed; every other unit needs a tier, and every active unit an authority. The root is the unit whose office symbol is `S`; unit ids are lowercase family-prefixed slugs (`s`, `p-af`, `m-ca`, `s-sp` for S/P).

`units.csv`: `unit_id` (stable slug, e.g. `m-ca-vo`), `office_symbol`, `official_name` (exactly as in the source), `short_name`, `unit_level` (per 1 FAM 010; `center`, `directorate`, `staff` only if the source uses them), `unit_category` (regional bureau, functional bureau, special envoy office, post-related ...), `parent_id` (blank only for `S`), `family` (S, D, P, E, T, M, R, F), `head_title`, `senate_confirmed` (TRUE, FALSE, unknown), `status` (active, abolished, merged, renamed, unverified), `successor_id`, `fam_section` (e.g. `1 FAM 241`), `fam_ct`, `functions_summary` (one to three sentences paraphrased from the FAM), `source_ids` (semicolon-separated), `unit_scope` (domestic or post), `post_id`, `agency` (State, or the home agency at post), `functional_parent_id`, `com_authority` (TRUE if under Chief of Mission authority), `as_of`, `notes`, `reorg_tier` (1 to 5), `reorg_instrument` (e.g. "Act of Congress amending BAA sec. 1(g)" or "Secretary's authority + CN under 22 U.S.C. 2706 + 1 FAM update"), `functions_movable_admin` (TRUE if 2651a(a)(3)-(4) lets functions move without legislation; FALSE for IG and CFO authorities).

`authorities.csv`, one row per unit and authority: `unit_id`, `authority_type`, `citation` (e.g. `22 U.S.C. 2651a(b)(3)`, `Delegation of Authority No. 311`, `E.O. 12163`), `public_law`, `url`, `pinpoint_note` (what the authority does for this unit), `source_id`.

`amendment_targets.csv`, one row per unit and provision (Tiers 1 to 3): `unit_id`, `target_role` (primary or conforming), `act_name`, `act_section`, `usc_cite`, `usc_positive_law`, `drafter_cite` (the full drafter form), `operative_text` (under 25 words), `amendment_action`, `enacted_by`, `expires` (appropriations provisions only), `comps_url`, `usc_url`, `source_id`.

`sources.csv`: `source_id`, `title`, `issuing_body`, `url`, `retrieved_date`, `version_or_ct`, `local_path` (in `data/raw/`), `sha256`.

### Pages (planned, under `state-dept/`)

- An overview with an interactive, collapsible tree of the whole Department (the vis-network library the knowledge graph already uses, unless it falls short); selecting a node opens the unit's page.
- One page per family (its subtree and a table of its units) and one per unit: name and symbol, level, head title, breadcrumb from the Secretary, subordinate units, functions, an Authorities table grouped by type with live links, sources with retrieval dates, status and lineage, and a "What it would take to reorganize" box (tier, instrument, whether functions can move administratively, and the primary and conforming amendment targets with drafter cite, operative text, action, and links to COMPS and the U.S. Code).
- A filterable table of units by tier, and every amendment target grouped by act and section, so a reader sees everything one amendment would touch.
- Embassy pages: the template explainer and the exemplar's tree, with a toggle between the post chain of command and the functional lines, each element linked to its Washington bureau or home agency, labeled with its "as of" date and sources.
- An authorities index: every citation, linked out, with the units that rely on it; where the authority's act has a statute entry in this wiki, link to it.
- About the structure (1 FAM 010 terms, kinds of authority, methods), Reorganization (the tiers, notification rules, reading an amendment target), and Changes (lineage).
- Footer on every section page: "Compiled from public sources. Not an official Department of State product." plus the build date.

### Validation

The build stops if any of these fails:

- Every `parent_id` exists; no cycles; exactly one root (`S`). `office_symbol` is unique among active units.
- Every active unit has at least one row in `authorities.csv`; without a specific authority, an `administrative` row citing 22 U.S.C. 2651a(a)(4) and 2656, with a note.
- Every unit has at least one `source_id`, and every `source_id` exists in `sources.csv`.
- Every unit has a `reorg_tier`; every Tier 1 to 3 unit has a `primary` row in `amendment_targets.csv` whose `drafter_cite` names an act section, not just a U.S. Code section. Every 2651a paragraph that creates a position or bureau maps to a unit, and every Tier 1 position in 2651a appears as a unit.
- Appropriations-based targets have `expires` and a public law number.
- Every post unit has `post_id`, `agency`, and `com_authority`; every State section at post has a `functional_parent_id` among the domestic units; no other-agency element appears without a source confirming it at the exemplar post.
- No unit is `active` if its only sources predate the 2025 reorganization without a later source confirming it; such units are listed in `data/review/unverified.csv`.

Separately, and rate-limited rather than on every build: every `url` in `authorities.csv` and `sources.csv` resolves (HTTP 200 or a documented redirect).

### Phases

Each starts with a short plan for the owner's approval (`CLAUDE.md`).

1. **Scaffold:** registry and review files with headers, the section's R files (loaders, link builders, polite fetching, generation, validation) wired into the build, a placeholder overview page outside the menu. **Done December 14, 2026:** the files and the four `R/dos_*.R` scripts; the validation runs in `R/build_pages.R` and passed on the empty registry; a throwaway test on fake data (kept out of the repo) confirmed that each rule catches its fault (16 of 16) and that a unit page generates. The FAM link pattern in `dos_fam_url()` is still to be confirmed in Phase 2.
2. **Source acquisition:** fetch and cache 1 FAM (all organization chapters and exhibits), the data.gov dataset, the current org chart, and CN 25-032; write `sources.csv`. **Partly done December 14, 2026:** cached 22 U.S.C. 2651, 2651a, 2656; 22 CFR Part 5; a Federal Register search of State delegations; CN 25-032 (a third-party-hosted copy, 136 pages); and the official organization chart dated June 2026, saved by the owner from state.gov. fam.state.gov has not answered since at least December 14, 2026, for scripts or the owner's browser (its DNS record resolves; the server does not respond); state.gov refuses scripts. The data.gov records for 1 FAM point back to fam.state.gov. Still needed: 1 FAM (or archived copies, approved by the owner as a fallback, each labeled with its capture date) and the data.gov dataset's file. List: `data/review/to_download.csv`.
3. **Skeleton registry:** families, bureaus, and offices from the dataset, the org chart, and the reorganization documents, reconciled against 1 FAM, with conflicts listed. **Begun December 14, 2026:** 53 units from the June 2026 chart (the Secretary, the Counselor, the Chief of Staff, both Deputy Secretaries, the Executive Secretariat, six Under Secretaries, their 41 bureaus and offices, and seven offices reporting to the Secretary), with full names from CN 25-032 where it matches; all `unverified` pending 1 FAM; 10 conflicts recorded. **Office level added December 14, 2026:** CN 25-032's office table (pages 108 to 131; 736 rows parsed by word position with `pdftools`, kept with page numbers in `data/review/cn25032_office_table.csv`) supplied 426 offices, deputates, and directorates that the notice keeps, realigns, renames, or creates, placed under their parents by symbol (EB offices under EEB, GTM offices under HR, offices realigned to M/GA or DT moved there). The 220 offices it abolishes or merges are in the review table only, for lineage once confirmed. 21 regional offices are confirmed by the March 2026 telephone directory; 23 directory symbols not in CN 25-032 are conflicts. Federal Register delegations of July 2025 to October 2026 are cached and recorded as 20 `delegation_of_authority` rows; they confirm, among others, the F, T, and E Under Secretaries, CDP, DHR, ET, EEB, PRM, CA (and its PDAS and visa DAS), PM, A, and the Office of Presidential Appointments (GTM/PAS in 2025). Totals: 479 units (all unverified; 76 supported by a source dated after May 2025), 20 authorities, 38 sources, 35 conflicts.
4. **Depth:** divisions, branches, and other sub-office units from FAM exhibits and bureau pages; anything below the office level found in only one source is `unverified`.
5. **Authorities:** parse each FAM *Authorities* subsection, normalize citations, build links, add establishing statutes from 2651a and bureau-specific statutes; run the link check. **Done December 15, 2026, except the FAM:** 22 U.S.C. 2651a read paragraph by paragraph from the cached Code page, and 26 other sections fetched from uscode.house.gov and read (cached as `usc-*` sources). 59 statute rows (52 establishing, 7 functional) on 48 units; 41 units have an establishing statute. Every other unit has a provisional `administrative` row (22 U.S.C. 2651a(a)(4) and 2656), noted as provisional until Phase 6's search, with special notes for the Counselor, the Legal Adviser, and the Chief of Protocol (their old sections, 22 U.S.C. 2654-2655, are gone; since Pub. L. 103-236 the Executive Schedule gives '4 other State Department officials' without naming them) and for Assistant Secretary-headed bureaus that 2651a does not name. Before the authorities, 40 units the Phase 3 import had missed were added (the IRF, TIP, and antisemitism offices, which CN 25-032 moves under DRL in rows with no action value; the Foreign Service Institute and its schools, realigned 'to PERT', placed under HR; five ISN offices under the renamed ACN deputates; DRL/MNL, INR/ECON, EUR-IO/EX), and two offices realigned to A/SKS were moved there. Nine conflicts between statutes and the 2025 reorganization or the chart were recorded (direct reporting to the Secretary for the Office of Sanctions Coordination, the IRF Ambassador, and the antisemitism envoy; the Global AIDS Coordinator's place in the Secretary's office; CDP's reporting line; the North Korea envoy and the Tibet coordinator with no unit; MED's name; CN 25-032's two answers for A/PRI/LS). Six review items: the Chief AI Officer and Pacific Islands Forum envoy (statutory positions with no unit), the CFO (no source ties it to CGFS), the Passport and Visa Office matches, and the Coordinator for International Energy Affairs. FAM *Authorities* subsections are still to do when fam.state.gov answers.
6. **Reorganization tiers and amendment targets:** assign every tier; parse 2651a paragraph by paragraph; search Title 22, NDAAs, and authorization acts for other establishing provisions; take the current appropriations act's sec. 7015 and any provisions naming units; map each U.S. Code cite to its act section; find conforming provisions; list ambiguous cases in `data/review/`.
7. **Embassy:** compare Accra, Dakar, and Abidjan and recommend one; after approval, build the mission's units, both reporting lines, authorities, and tiers, and the template page.
8. **Site generation:** unit, family, authority, reorganization, and post pages; the tree; the about page; add the section to the menu.
9. **Validation and publish:** every check passes, a coverage report, then `Rscript R/deploy.R publish`.
10. **Maintenance:** a script that re-fetches sources, compares them with the cache, and lists changed FAM chapters and new or removed units for review.

## Watch list (as of December 15, 2026)

- `sfops-approps-annual`: the continuing resolution (Pub. L. 119-103) ran through December 11, 2026; a second stopgap, signed December 12, 2026 (news reports), funds the government through March 19, 2027. Its public law number and text were not on GovInfo by December 15 (the newest was Pub. L. 119-154, December 2; 119-144 was missing). Add the number and check its extensions when it appears, and update when a full-year fiscal 2027 act passes.
- Farm bill food aid (`food-for-peace-1954`, `mcgovern-dole-2002`, `food-for-progress-1985`, `food-aid-local-procurement-2008`, `emerson-trust-1980`): the 2018 farm bill's authorities were continued through September 30, 2026 (Pub. L. 119-37, div. E, sec. 5002) and not further; Food for Peace's sec. 408 date was moved to December 11, 2026 (Pub. L. 119-103, sec. 2003). Check the December 12 stopgap's text, once on GovInfo, for farm bill or sec. 408 extensions, and any new farm bill.
- `farra-1998`, `eo-14169`: USAID wind-down litigation and any law on USAID's status.
- `intl-broadcasting-1994`, `eo-14238`: the reduction of the U.S. Agency for Global Media under the March 2025 order, and any litigation or legislation on it (no court ruling is cited in the entries yet).
- `irfa-1998`: the U.S. Commission on International Religious Freedom was to end December 11, 2026 (22 U.S.C. 6436, as amended by Pub. L. 119-103); check the December 12 stopgap's text once it is on GovInfo.
- Organization section: H.R. 5248 (PROFIT Act of 2026) passed the House and has been with Senate Foreign Relations since June 9, 2026; if enacted it writes the E Under Secretary, a Chief Economist, and Assistant Secretaries for sanctions policy, economic and business affairs, and water, environment, and space affairs into 22 U.S.C. 2651a.
- `impoundment-1974`, `rescissions-2025`: pocket rescission litigation and GAO decisions.
- `pepfar-2003`: reauthorization bills.
- `food-for-peace-1954`: the farm bill (House H.R. 7567 would move Title II to the Agriculture Department); the interagency agreement covers fiscal 2025 and 2026 only.
- `build-act-2018`: authorities end December 31, 2031.
- `millennium-challenge-2003`: status of the agency and its compacts after the 2025 review.

## Coverage plan (D-008)

The aim is every law that shapes the structure, organization, operations, and staffing of the State Department and the other foreign affairs elements, plus the State-relevant food aid funded through the Farm Bill. Add entries batch by batch, each verified against primary text. Cites marked "verified" were checked at uscode.house.gov (source credits, through Pub. L. 119-120) on December 14, 2026; everything else is a lead to verify, not a fact. Laws marked "NS" also have an entry in the national security wiki (D-003).

1. **Farm Bill food aid: done December 14, 2026** (`data/statutes/05b_food_aid.yml`): `mcgovern-dole-2002`, `food-for-progress-1985`, `emerson-trust-1980`, `food-aid-local-procurement-2008`, `section-416b-1949`, `cargo-preference-1954`, and a sec. 408 update to `food-for-peace-1954`. Farmer-to-Farmer (7 U.S.C. 1737) is Title V of the [[food-for-peace-1954]]. The Agricultural Trade Act of 1978 (7 U.S.C. 5601 and following; Pub. L. 95-501), for the Foreign Agricultural Service's attachés and offices abroad, moved to batch 7. Still open: whether to add a "Farm bill (series)" entry like the appropriations series.
2. **The Department's organic and structural laws: done December 14, 2026** (`data/statutes/02b_state_structure.yml`): `foreign-affairs-dept-1789` (with the September 1789 renaming as a change record), `rogers-act-1924`, `fsa-1946`, `foreign-service-buildings-1926`, `passport-act-1926`, `diplomatic-relations-1978`, `foreign-missions-1982` (NS candidate; Title II of the [[state-basic-1956]]), and `acda-1961`. Each checked against its enacted text in the Statutes at Large on GovInfo and the current Code at uscode.house.gov.
3. **Security and oversight: done December 14, 2026** (`data/statutes/02c_security_oversight.yml`): `diplomatic-security-1986` (Accountability Review Boards, renamed Security Review Committees in 2022), `secca-1999` (title VI of the Nance-Donovan act in Pub. L. 106-113; cited by its Statutes at Large page because an existing change record names that public law), `state-inspector-general` (Foreign Service Act sec. 209), and `ig-act-1978` (restated as 5 U.S.C. chapter 4 in 2022). The 2022 amendments (the Secure Embassy Construction and Counterterrorism Act of 2022 and the Diplomatic Support and Security Act of 2022, in Pub. L. 117-263, div. I) are change records.
4. **Authorization acts: done December 14, 2026, the full run since 1972** (`data/statutes/02d_authorization_acts.yml` and `02e_authorization_run.yml`), one entry per act: `fraa-1972`, `state-auth-1973`, `state-auth-1974`, `fraa-1975`, `fraa-1976`, `fraa-1977`, `fraa-1978`, `state-auth-1979`, `state-auth-1982`, `state-auth-1983` and `fraa-1985` (shared), `fraa-1987`, `fraa-1990`, `fraa-1991`, `fraa-1994`, `fraa-1998` (subdivision B of the [[farra-1998]] division), `fraa-1999` (Nance-Donovan), `fraa-2002`, `state-authorities-2006`, `state-authorities-2016`, `state-authorities-2017`, and the five carried in defense authorizations: `state-auth-2021` (Pub. L. 117-81, div. E), `state-auth-2022` (117-263, div. I), `state-auth-2023` (118-31, div. F), `state-auth-2024` (118-159, div. G), and [[state-auth-2026]] (119-60, div. E). The run starts in 1972 because Pub. L. 92-226 (February 7, 1972) made authorization by law a condition of the Department's appropriations (22 U.S.C. 2680). The list was built from the short-title notes under 22 U.S.C. 2651 and checked act by act on GovInfo; no act was found for fiscal 1996-97 or for 2003-2005 and 2008-2015, but that absence was not separately confirmed. `R/build_pages.R` lets records for the other divisions of the five defense authorizations keep `law:`.
5. **Public diplomacy, exchanges, and broadcasting: done December 14, 2026** (`data/statutes/02f_public_diplomacy.yml`): `smith-mundt-1948` (shared; its 2012 modernization is a change record, as in the national security wiki), `fulbright-hays-1961`, `intl-broadcasting-1994` (title III of the [[fraa-1994]]; USAGM), `gec-2016` (FY2017 NDAA sec. 1287; terminated December 23, 2024, so marked lapsed), and `eo-14238` (March 2025, USAGM cut to its statutory minimum). New Who's who entry `usagm`. Not added: the Board for International Broadcasting Act of 1973 and the Radio and Television Broadcasting to Cuba Acts.
6. **Offices created by subject-matter laws: done December 14, 2026** (`data/statutes/02g_statutory_offices.yml`): `irfa-1998`, `tvpa-2000`, `gasra-2004`, `nkhra-2004`, `tibetan-policy-2002` (provision of [[fraa-2002]]), `sanctions-coordination-2020` (provision of Pub. L. 116-260), and `levinson-hostage-2020`. The Bureau of Cyberspace and Digital Policy is covered by `state-auth-2022` (sec. 9502). Not added: the Global Health Security Act of 2022 (Pub. L. 117-263, div. E, title LV, subtitle D), which sets lead-agency roles for pandemic response but creates no State office (it mentions an Ambassador-at-Large for Global Health Security and Diplomacy without establishing one); it belongs in a humanitarian batch. Still to find in the organization section's Phase 6 search: other statutory envoys and offices (for example under the Women, Peace, and Security Act of 2017 and the Global Fragility Act).
7. **The other foreign affairs agencies and elements at post:** the Agricultural Trade Act of 1978 (the Foreign Agricultural Service abroad; moved from batch 1); the Peace Corps Act (1961); the Inter-American Foundation (1969) and the U.S. African Development Foundation (1980); the U.S. Trade and Development Agency (Foreign Assistance Act sec. 661); the Export Enhancement Act of 1988 (the Commercial Service); the Taiwan Relations Act (1979; the American Institute in Taiwan); the Marine Security Guard program (10 U.S.C. 8183); NSDD-38 staffing review (22 U.S.C. 3927a); shared administrative services (ICASS).
8. **Personnel and staffing law that reaches the Department:** the Federal Vacancies Reform Act of 1998; the Executive Schedule (5 U.S.C. 5313-5315); reduction in force (5 U.S.C. 3502, 5 CFR Part 351) beside the Foreign Service Act's own rules; Foreign Service family and benefits legislation (such as the Foreign Service Families Act of 2021).
9. **Executive orders that organize foreign affairs:** Executive Order 10973 (1961; USAID and the administration of foreign assistance) and Executive Order 12163 (1979; delegation of foreign assistance functions), and any others the organization section relies on.
10. **Earlier candidates, still open:** the Global Fragility Act (2019), the Countering America's Adversaries Through Sanctions Act (2017), Helms-Burton (1996), the Export Control Reform Act (2018), the Bretton Woods Agreements Act (1945) and the other international financial institution laws, the Foreign Agents Registration Act (1938), and Supreme Court cases such as United States v. Curtiss-Wright (1936), Zivotofsky v. Kerry (2015), Medellín v. Texas (2008), and Train v. City of New York (1975).
11. **Shared-law candidates from the national security wiki (its handoff of December 14, 2026; inclusion is the owner's call):** foreign aid authorizations of the 1970s and 1980s (the Foreign Assistance Acts of 1973, Pub. L. 93-189, and 1974, Pub. L. 93-559; the International Development and Food Assistance Act of 1975, Pub. L. 94-161; the International Security Assistance Acts of 1977, 1978, and 1979; the International Security and Development Cooperation Acts of 1981 and 1985); foreign operations appropriations that wrote standing law (FY1990 Pub. L. 101-167, FY1991 Pub. L. 101-513, FY1997 Pub. L. 104-208 with the first Leahy law, FY1998 Pub. L. 105-118, and the Consolidated Appropriations Acts of 2008, 2012, and 2022); the security assistance acts of 1996 (Pub. L. 104-164) and 2000 (Pub. L. 106-280); the 1984 Act to Combat International Terrorism (Pub. L. 98-533; Rewards for Justice); the Federal Employees' Retirement System Act of 1986 (Pub. L. 99-335; title IV, the Foreign Service Pension System); two UN Participation Act amendments (Pub. L. 81-341 and 95-12); sanctions and export laws (the Iran Freedom Support Act, the Iran Threat Reduction and Syria Human Rights Act, the 2012 Magnitsky act, the Hyde Act, the Chemical and Biological Weapons Control Act, the Anti-Terrorism and Arms Export Amendments Act, the Export Administration Act of 1979 and its 1985 amendments, the Naval Vessel Transfer Acts of 2008 and 2013, the Security Cooperation Act of 2010); FARA's 1942 and 1966 amendments, the Lobbying Disclosure Act, and the Honest Leadership and Open Government Act; and a continuing-resolutions series page.

## Current inventory

76 statutes, 2 executive orders, 131 edges, 14 Who's who entries, 106 change records (December 14, 2026).

| id | title | year | layer | status | topics |
|---|---|---|---|---|---|
| `constitution-foreign-affairs` | U.S. Constitution: Foreign Affairs, Treaty, and Spending Powers | 1788 | constitution | in-force | foundations, agreements, purse |
| `title22-usc` | Title 22, U.S. Code: Foreign Relations and Intercourse | 1926 | code | in-force | foundations |
| `foreign-affairs-dept-1789` | Act Establishing the Department of Foreign Affairs (1789) | 1789 | framework | in-force | state-dept, foundations |
| `rogers-act-1924` | Rogers Act (Act of May 24, 1924, reorganizing the Foreign Service) | 1924 | framework | superseded | state-dept |
| `foreign-service-buildings-1926` | Foreign Service Buildings Act, 1926 | 1926 | authorizing | in-force | state-dept |
| `passport-act-1926` | Passport Act of 1926 (Act of July 3, 1926) | 1926 | authorizing | in-force | state-dept |
| `fsa-1946` | Foreign Service Act of 1946 | 1946 | framework | superseded | state-dept |
| `smith-mundt-1948` | U.S. Information and Educational Exchange Act of 1948 (Smith-Mundt) | 1948 | framework | in-force | state-dept |
| `state-basic-1956` | State Department Basic Authorities Act of 1956 | 1956 | framework | in-force | state-dept |
| `acda-1961` | Arms Control and Disarmament Act | 1961 | framework | in-force | state-dept, agreements |
| `fulbright-hays-1961` | Mutual Educational and Cultural Exchange Act of 1961 (Fulbright-Hays Act) | 1961 | framework | in-force | state-dept |
| `fraa-1972` | Foreign Relations Authorization Act of 1972 | 1972 | authorizing | in-force | state-dept |
| `state-auth-1973` | Department of State Appropriations Authorization Act of 1973 | 1973 | authorizing | in-force | state-dept |
| `state-auth-1974` | State Department/USIA Authorization Act, Fiscal Year 1975 | 1974 | authorizing | in-force | state-dept |
| `fraa-1975` | Foreign Relations Authorization Act, Fiscal Year 1976 | 1975 | authorizing | in-force | state-dept |
| `fraa-1976` | Foreign Relations Authorization Act, Fiscal Year 1977 | 1976 | authorizing | in-force | state-dept |
| `fraa-1977` | Foreign Relations Authorization Act, Fiscal Year 1978 | 1977 | authorizing | in-force | state-dept, human-rights |
| `diplomatic-relations-1978` | Diplomatic Relations Act | 1978 | authorizing | in-force | state-dept, agreements |
| `fraa-1978` | Foreign Relations Authorization Act, Fiscal Year 1979 | 1978 | authorizing | in-force | state-dept |
| `ig-act-1978` | Inspector General Act of 1978 (now 5 U.S.C. chapter 4) | 1978 | framework | in-force | state-dept, development |
| `state-auth-1979` | Department of State Authorization Act, Fiscal Years 1980 and 1981 | 1979 | authorizing | in-force | state-dept |
| `fsa-1980` | Foreign Service Act of 1980 | 1980 | framework | in-force | state-dept |
| `state-inspector-general` | Inspector General of the Department of State and the Foreign Service (Foreign Service Act sec. 209) | 1980 | provision | in-force | state-dept |
| `state-auth-1982` | Department of State Authorization Act, Fiscal Years 1982 and 1983 | 1982 | authorizing | in-force | state-dept |
| `foreign-missions-1982` | Foreign Missions Act | 1982 | authorizing | in-force | state-dept |
| `state-auth-1983` | Department of State Authorization Act, Fiscal Years 1984 and 1985 | 1983 | authorizing | in-force | state-dept |
| `fraa-1985` | Foreign Relations Authorization Act, Fiscal Years 1986 and 1987 | 1985 | authorizing | in-force | state-dept |
| `diplomatic-security-1986` | Omnibus Diplomatic Security and Antiterrorism Act of 1986 | 1986 | framework | in-force | state-dept |
| `fraa-1987` | Foreign Relations Authorization Act, Fiscal Years 1988 and 1989 | 1987 | authorizing | in-force | state-dept |
| `fraa-1990` | Foreign Relations Authorization Act, Fiscal Years 1990 and 1991 | 1990 | authorizing | in-force | state-dept |
| `fraa-1991` | Foreign Relations Authorization Act, Fiscal Years 1992 and 1993 | 1991 | authorizing | in-force | state-dept |
| `fraa-1994` | Foreign Relations Authorization Act, Fiscal Years 1994 and 1995 | 1994 | authorizing | in-force | state-dept |
| `intl-broadcasting-1994` | United States International Broadcasting Act of 1994 | 1994 | framework | in-force | state-dept |
| `farra-1998` | Foreign Affairs Reform and Restructuring Act of 1998 | 1998 | framework | in-force | state-dept, development |
| `fraa-1998` | Foreign Relations Authorization Act, Fiscal Years 1998 and 1999 | 1998 | authorizing | in-force | state-dept |
| `fraa-1999` | Admiral James W. Nance and Meg Donovan Foreign Relations Authorization Act, Fiscal Years 2000 and 2001 | 1999 | authorizing | in-force | state-dept, multilateral |
| `secca-1999` | Secure Embassy Construction and Counterterrorism Act of 1999 | 1999 | authorizing | in-force | state-dept |
| `fraa-2002` | Foreign Relations Authorization Act, Fiscal Year 2003 | 2002 | authorizing | in-force | state-dept, security-assistance |
| `state-authorities-2006` | Department of State Authorities Act of 2006 | 2007 | authorizing | in-force | state-dept |
| `state-authorities-2016` | Department of State Authorities Act, Fiscal Year 2017 | 2016 | authorizing | in-force | state-dept |
| `gec-2016` | Global Engagement Center (FY2017 National Defense Authorization Act, sec. 1287) | 2016 | provision | lapsed | state-dept |
| `state-authorities-2017` | Department of State Authorities Act, Fiscal Year 2017, Improvements Act | 2017 | authorizing | in-force | state-dept |
| `levinson-hostage-2020` | Robert Levinson Hostage Recovery and Hostage-Taking Accountability Act | 2020 | authorizing | in-force | state-dept |
| `state-auth-2021` | Department of State Authorization Act of 2021 | 2021 | authorizing | in-force | state-dept |
| `state-auth-2022` | Department of State Authorization Act of 2022 | 2022 | authorizing | in-force | state-dept |
| `state-auth-2023` | Department of State Authorization Act of 2023 | 2023 | authorizing | in-force | state-dept |
| `state-auth-2024` | Department of State Authorization Act for Fiscal Year 2025 | 2024 | authorizing | in-force | state-dept |
| `state-auth-2026` | Department of State Authorization Act for Fiscal Year 2026 | 2025 | authorizing | in-force | state-dept |
| `eo-14238` | Executive Order 14238: Continuing the Reduction of the Federal Bureaucracy | 2025 | order | in-force | state-dept |
| `sfops-approps-annual` | State, Foreign Operations, and Related Programs Appropriations Act (annual series) | 1961 | authorizing | in-force | purse, development, security-assistance |
| `impoundment-1974` | Impoundment Control Act of 1974 | 1974 | framework | in-force | purse |
| `rescissions-2025` | Rescissions Act of 2025 | 2025 | authorizing | in-force | purse, development |
| `faa-1961` | Foreign Assistance Act of 1961 | 1961 | framework | in-force | development, security-assistance, human-rights |
| `food-for-progress-1985` | Food for Progress Act of 1985 | 1985 | authorizing | lapsed | development, humanitarian |
| `millennium-challenge-2003` | Millennium Challenge Act of 2003 | 2004 | authorizing | in-force | development |
| `build-act-2018` | Better Utilization of Investments Leading to Development Act of 2018 (BUILD Act) | 2018 | authorizing | in-force | development |
| `eo-14169` | Executive Order 14169: Reevaluating and Realigning United States Foreign Aid | 2025 | order | in-force | development, purse |
| `section-416b-1949` | Section 416(b) of the Agricultural Act of 1949 (overseas donations of surplus commodities) | 1949 | provision | in-force | humanitarian, development |
| `cargo-preference-1954` | Cargo Preference Act of 1954 (46 U.S.C. 55305, 55314) | 1954 | provision | in-force | humanitarian |
| `food-for-peace-1954` | Food for Peace Act (Agricultural Trade Development and Assistance Act of 1954) | 1954 | authorizing | in-force | humanitarian, development |
| `mraa-1962` | Migration and Refugee Assistance Act of 1962 | 1962 | authorizing | in-force | humanitarian |
| `emerson-trust-1980` | Bill Emerson Humanitarian Trust Act | 1980 | authorizing | partly-expired | humanitarian |
| `mcgovern-dole-2002` | McGovern-Dole International Food for Education and Child Nutrition Program | 2002 | authorizing | in-force | humanitarian, development |
| `pepfar-2003` | United States Leadership Against HIV/AIDS, Tuberculosis, and Malaria Act of 2003 | 2003 | authorizing | partly-expired | humanitarian |
| `food-aid-local-procurement-2008` | Local and Regional Food Aid Procurement Projects | 2008 | authorizing | in-force | humanitarian |
| `aeca-1976` | Arms Export Control Act | 1976 | framework | in-force | security-assistance |
| `ieepa-1977` | International Emergency Economic Powers Act | 1977 | framework | in-force | sanctions |
| `glomag-2016` | Global Magnitsky Human Rights Accountability Act | 2016 | authorizing | in-force | sanctions, human-rights |
| `sanctions-coordination-2020` | Office of Sanctions Coordination (Consolidated Appropriations Act, 2021, div. FF, sec. 361) | 2020 | provision | in-force | sanctions, state-dept |
| `human-rights-reports` | Country Reports on Human Rights Practices (Foreign Assistance Act secs. 116(d) and 502B(b)) | 1974 | provision | in-force | human-rights |
| `leahy-laws` | Leahy Laws | 1996 | provision | in-force | human-rights, security-assistance |
| `irfa-1998` | International Religious Freedom Act of 1998 | 1998 | authorizing | in-force | human-rights, state-dept |
| `tvpa-2000` | Trafficking Victims Protection Act of 2000 | 2000 | authorizing | in-force | human-rights, state-dept |
| `tibetan-policy-2002` | Tibetan Policy Act of 2002 (Foreign Relations Authorization Act, Fiscal Year 2003, secs. 611-621) | 2002 | provision | in-force | human-rights, state-dept |
| `gasra-2004` | Global Anti-Semitism Review Act of 2004 | 2004 | authorizing | in-force | human-rights, state-dept |
| `nkhra-2004` | North Korean Human Rights Act of 2004 | 2004 | authorizing | in-force | human-rights, state-dept |
| `unpa-1945` | United Nations Participation Act of 1945 | 1945 | framework | in-force | multilateral, sanctions |
| `case-zablocki-1972` | Case-Zablocki Act | 1972 | provision | in-force | agreements |
