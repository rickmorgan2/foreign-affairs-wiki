# CLAUDE.md: U.S. Department of State Organization Wiki

## Mission

Build a public, searchable wiki on GitHub Pages that maps the **complete organizational structure of the U.S. Department of State**, from the Secretary down to the lowest publicly documented organizational unit. Each unit gets a link to its **statutory and legal authorities**. This will be a section in the overarching foreign-affairs-wiki. 

The finished site must let a reader:

1. Browse the full hierarchy as an interactive org chart.
2. Open any organizational unit and see its official name, office symbol, head (by title), parent unit, subordinate units, functions, and authorities.
3. Click through to the primary-source text of every authority cited.
4. See exactly where each fact came from and when it was retrieved.


Accuracy and sourcing matter more than polish. **Never invent an office, office symbol, title, or citation.** If something cannot be verified from a primary source, record it as unverified. Do not guess.

## Owner context and conventions

- The owner is an experienced R user. Use **R + Quarto** for the build. Use Python only if a step has no reasonable R path, and say so first.
- R style: native pipe `|>`, tidyverse, namespace-qualified calls (`dplyr::mutate()`), short line comments. Keep code simple but not simplistic. No em or en dashes as section dividers in R code.
- Use `renv` for package management.
- The owner is beginner-to-intermediate with Git and GitHub. Explain any Git or GitHub Actions step in one or two plain sentences before running it.
- Work in VS Code. Prefer small, reviewable commits with clear messages.
- **Banned sources:** Grokipedia, NewsTarget, NewsInsights, The Pricer. Do not use Wikipedia as an authority. It may only help find a primary source.

## Terminology (use the Department's own terms)

Use the vocabulary of the Foreign Affairs Manual (FAM) and Department organization charts. Do not use corporate terms ("department," "team," "division head") unless the Department itself does.

- **Organizational levels:** use the hierarchy defined in **1 FAM 010** (e.g., bureau, office, division, branch, staff, unit). Pull the exact definitions from 1 FAM 010 and cite them on the site's "About the structure" page. Do not assume them.
- **"Family":** Department shorthand for an Under Secretary and the bureaus reporting to that Under Secretary (e.g., "P family," "M family," "S family").
- **Office symbols:** use official symbols exactly as written (e.g., `S/P`, `S/ES`, `L`, `INR`, `CA`, `DS`, `PM`). Symbols are a required field.
- **Titles of heads:** Secretary, Deputy Secretary, Deputy Secretary for Management and Resources, Under Secretary, Assistant Secretary, Coordinator, Special Envoy, Special Representative, Ambassador-at-Large, Director, Principal Deputy Assistant Secretary (PDAS), Deputy Assistant Secretary (DAS), Office Director. Use whatever the source uses for each unit.
- **Kinds of authority** (keep these distinct; see the data model below):
  - *Establishing statute:* a law that creates the position or unit (e.g., 22 U.S.C. 2651a).
  - *Functional statute:* a law the unit administers or implements.
  - *Delegation of Authority:* a numbered Department of State Delegation of Authority (e.g., "Delegation of Authority No. 311"), usually published in the Federal Register as a Public Notice.
  - *Executive Order / Presidential memorandum.*
  - *Regulation:* 22 CFR and other CFR provisions.
  - *FAM / FAH provision:* the functional statement for the unit.
  - *Administrative creation:* the unit exists under the Secretary's general authority to organize the Department (22 U.S.C. 2651a(a)(4), 22 U.S.C. 2656) and has no unit-specific statute. **Label this explicitly. Never leave the authority field blank.**

## Overseas: organization of a well-staffed embassy in coastal West Africa

Besides the domestic structure, the wiki must model **one full overseas mission** in detail. It must be a real post, not a hypothetical, so every element can be sourced.

- **Default exemplar: U.S. Embassy Accra, Ghana** (gh.usembassy.gov). Alternates if Accra's public sourcing is thin: Embassy Dakar or Embassy Abidjan. At the start of the embassy phase, compare the three on available sources (especially the most recent OIG inspection report) and recommend one. Get my approval before building.
- Then build a generic **"Embassy template"** page that maps the standard structure and links to the exemplar as the worked example.

### Sources for the embassy

1. **2 FAH-2 H-110**, Chief of Mission Authority, Security Responsibility, and Overseas Staffing (Post Management Organization handbook): https://fam.state.gov/fam/02FAH02/02FAH020110.html. Use the 2 FAM 110 series alongside it.
2. **OIG inspection reports** for the exemplar post (oig.state.gov). These usually describe sections, staffing levels, and the agencies at post. Use the most recent report and note its date. Treat older reports as historical.
3. The embassy's own website: sections, offices, and "Other agencies" pages.
4. Subject-specific FAM volumes: 7 FAM and 9 FAM (consular), 12 FAM (Diplomatic Security, incl. 12 FAM 430 on the Marine Security Guard Program), 6 FAH-5 (ICASS shared administrative services), and 3 FAM (Locally Employed Staff).
5. Other agencies' own pages for their element at post, e.g., trade.gov for the U.S. Commercial Service in Ghana.

### Structure to map (verify every element at the exemplar post)

Use the Department's overseas terms: **mission** (all U.S. Government elements in the country under the Chief of Mission), **post**, **section**, **unit**, **office**, **agency at post**, **Country Team**, **constituent post** (consulate), **American Presence Post**.

- **Chief of Mission (COM):** the Ambassador, or the Chargé d'affaires, a.i. when no Ambassador is present. Authority: Foreign Service Act of 1980 sec. 207 (22 U.S.C. 3927), the President's Letter of Instruction, and the appointment provisions of the Foreign Service Act (identify the exact section). Under 3927 the COM directs, coordinates, and supervises all executive branch employees in the country, except employees under the command of a U.S. area military commander. Agencies at post must keep the COM fully and currently informed.
- **Executive Office (Front Office):** the Deputy Chief of Mission (DCM), plus office management staff.
- **Country Team:** a coordinating body of section and agency heads chaired by the COM. Model it as a body, not a unit in the hierarchy.
- **State Department sections** (names vary by post; use the post's own):
  - Political Section, Economic Section, or a combined Political/Economic Section
  - Public Diplomacy Section (verify current name; formerly the Public Affairs Section)
  - Consular Section: American Citizen Services (ACS), Nonimmigrant Visas (NIV), Immigrant Visas (IV), Fraud Prevention Unit (FPU)
  - Management Section: Financial Management Office, Human Resources Office, General Services Office, Facility Management, Information Resource Management, Community Liaison Office, Health Unit
  - Regional Security Office (RSO), Diplomatic Security: local guard force, surveillance detection, and the **Marine Security Guard (MSG) Detachment** (Marines assigned under 10 U.S.C. 8183, operating under the RSO per the State-Marine Corps Memorandum of Agreement and 12 FAM 430)
  - Any International Narcotics and Law Enforcement (INL) section and any post office handling foreign assistance. After the 2025 reorganization and USAID's absorption, determine what assistance functions exist at the exemplar post and under what name.
- **Other agencies under COM authority** (list only those confirmed at the exemplar post; candidates include):
  - DoD: Defense Attaché Office (DAO) and Office of Security Cooperation (OSC)
  - Commerce: U.S. Commercial Service
  - USDA: Foreign Agricultural Service
  - HHS: CDC
  - Peace Corps
  - DOJ, DHS, and Treasury elements
  - Millennium Challenge Corporation
  - Regional offices hosted at the post
  For each, record its own statutory authority and its home-agency parent.
- **Locally Employed (LE) Staff:** record that they exist, the authority for local compensation plans (identify the Foreign Service Act section), and their counts where the OIG report gives them.
- **Shared services:** ICASS. Record which agency provides which service, if sourced.

### Two reporting lines

Post sections report to the COM through the DCM, but take functional direction from a Washington bureau, e.g., Consular Section to CA, RSO to DS, and the Management Section to the M family. Other-agency elements report to their home agency. Model both lines:

- `parent_id` = the post chain of command (COM → DCM → section → unit)
- `functional_parent_id` = the Washington bureau or home agency
- The tree view must be able to show either line.

### Reorganizing a post

Apply the five reorganization tiers to post elements too, and add these overseas rules:

- **Chief of Mission:** the position and its authority are statutory (Tier 1 or 2 equivalent). Amendment target: Foreign Service Act sec. 207 (22 U.S.C. 3927).
- **State sections and units:** administrative (Tier 4). Change them through the Secretary's authority, the 1 FAM and 2 FAH-2 framework, and post-level management decisions.
- **Changing another agency's staffing at post:** requires COM approval through the **NSDD-38 process**, which 22 U.S.C. 3927a recognizes. 3927a also requires the COM to review every staff element under COM authority periodically. Record the review cycle from current statute.
- **MSG Detachment:** depends on 10 U.S.C. 8183, the State-Marine Corps agreement, and DS requirements. To abolish the program, Congress would amend 10 U.S.C. 8183. Title 10 is positive law, so the drafter cite is the U.S.C. section itself; record `usc_positive_law = TRUE`.
- **Opening, closing, or downgrading a post:** identify the current notification requirements (22 U.S.C. 2706 and the SFOPS act's section 7015; verify that "closure" or "downgrade" of a post is covered), plus any post-specific provisions in law.

## Reorganization law: what it takes to change each unit

Each unit page must answer two questions: **what legal action would it take to abolish, merge, rename, or move this unit, and exactly which provision of law would Congress have to amend?** Assign every unit one `reorg_tier`. When a unit qualifies for more than one, use the most protected tier and record the others in `notes`.

### Tier 1: statutory positions and bureaus in 22 U.S.C. 2651a (legislation required)

- Section 1 of the State Department Basic Authorities Act of 1956 (codified at 22 U.S.C. 2651a) requires specific positions and bureaus. Examples to verify against current text: the Deputy Secretary and Deputy Secretary for Management and Resources (a)(2); Under Secretaries for Arms Control and International Security (b)(2), Public Diplomacy (b)(3), Management (b)(4), and Political Affairs (b)(5); named Assistant Secretaries in (c)(2) to (c)(16); Coordinator for Counterterrorism (e); HIV/AIDS Response Coordinator (f); Bureau of Consular Affairs (g); Bureau of Population, Refugees, and Migration (h); Bureau of Cyberspace and Digital Policy (i); Office of Sanctions Coordination (l); Chief AI Officer (n); Special Envoy to the Pacific Islands Forum (o); Office of Medical Services (p); other bureaus listed in (q).
- Caps: no more than 6 Under Secretaries (b)(1) and 24 Assistant Secretaries (c)(1). Exceeding either cap also needs legislation, plus a conforming change to the Executive Schedule (5 U.S.C. 5314 and 5315; verify the current entries for State).
- Functions are not the same as units. Under 2651a(a)(3), the Secretary may exercise any authority the law vests in any Department official, except the authorities of the Inspector General and the Chief Financial Officer. Under (a)(4), the Secretary may delegate functions. So functions of a statutory unit can be moved administratively, but the unit or position itself stays in law until Congress amends the statute. Record this distinction on every Tier 1 page.

### Tier 2: units established by other statutes (legislation required)

These are offices and positions created outside 2651a, for example the Coordinator for International Communications and Information Policy (22 U.S.C. 2707), the Inspector General (22 U.S.C. 3929), and positions and offices created by subject-matter acts (verify each one, e.g., the International Religious Freedom Act and the Trafficking Victims Protection Act). Searching all of Title 22, plus NDAAs and authorization acts, for "establish within the Department of State" and similar language is a required task in Phase 5.

### Tier 3: units named or funded in appropriations law (notification and funding conditions)

- **22 U.S.C. 2706** (section 34 of the Basic Authorities Act): the House Foreign Affairs, Senate Foreign Relations, and both Appropriations Committees must get 15 days' advance notice before a reprogramming that creates new programs, and before other covered actions, including personnel reductions that would change programs, activities, or projects Congress approved. The Secretary may waive the advance notice for a substantial risk to human health or welfare. In that case notice is due within 3 days with an explanation.
- **Annual State, Foreign Operations, and Related Programs (SFOPS) appropriations act, section 7015** (reprogramming and notification requirements), plus any section that sets a funding floor or names an office. These provisions expire with the act, so record the fiscal year and the Public Law number. Report and explanatory statement language is not law; tag it `report_language`, not `statute`.
- **Statutory reorganization authority tied to past consolidations:** 22 U.S.C. 6611 and following (Foreign Affairs Reform and Restructuring Act of 1998). Fund transfers for reorganization are subject to the 2706 reprogramming procedures.

### Tier 4: administratively created units (Secretary's authority)

Most offices, divisions, and branches fall here. The authority is 22 U.S.C. 2651a(a)(4) and 2656. **No statute needs amending.** The instruments are:

- a Congressional Notification (CN), if funds, programs, or positions move (Tier 3 rules)
- an update to the unit's 1 FAM chapter
- new or revised Delegations of Authority
- if positions are cut: reduction-in-force rules, i.e., 5 U.S.C. 3502 and 5 CFR Part 351 for Civil Service, and the Foreign Service Act of 1980 for the Foreign Service (identify the controlling sections)

### Tier 5: whole agencies

Abolishing an agency or moving it into State has historically been done by statute, for example the Foreign Affairs Reform and Restructuring Act of 1998 for USIA and ACDA. Under that act, a reorganization plan could take effect no earlier than 90 calendar days after the President sent it to the committees (22 U.S.C. 6601). General presidential reorganization authority (5 U.S.C. 901 and following) has lapsed. Verify the date it lapsed and state it on the site.

### Identifying the exact provision to amend

**Title 22 of the U.S. Code is not positive law.** Congress amends the underlying Act, not the Code section. Every amendment target must therefore be stated the way a bill drafter writes it:

> Section 1(c)(6) of the State Department Basic Authorities Act of 1956 (22 U.S.C. 2651a(c)(6))

For each Tier 1, 2, and 3 unit, record:

1. **Primary amendment target:** the Act name, Act section and paragraph, and the U.S.C. pinpoint in parentheses. Get the Act section from the uscode.house.gov source credit ("Aug. 1, 1956, ch. 841, title I, § 1 ...") and the Office of the Law Revision Counsel's classification tables.
2. **Statutory text as amended:** link to the GovInfo Statute Compilations (COMPS) version of the Act, which shows the Act's current amended text organized by Act section. Use it to confirm the paragraph exists and to capture the operative words, e.g., "There shall be in the Department of State ...".
3. **Amendment action:** strike, redesignate, or amend, plus a one-line description of what the change does. Do not draft full bill text. Describe the action only.
4. **Conforming provisions:** every other provision that references the unit or position and would also need amending, such as cross-references inside 2651a (e.g., qualification requirements in (k), bureau lists in (q)), Executive Schedule entries in 5 U.S.C. 5314 and 5315, reporting requirements, and appropriations provisions that name the unit. Find them by full-text searching U.S. Code Title 22 and the relevant acts for the unit's statutory name and title.
5. **Enacting law history:** the Public Law and section that added the provision, and any later amendments (from the source credit and the "Amendments" notes).

## Primary sources (in priority order)

1. **Foreign Affairs Manual, Volume 1: Organization and Functions (1 FAM)**: https://fam.state.gov/Volumes/Details/01FAM
   Each bureau chapter has *Responsibilities*, *Organization*, and *Authorities* subsections (e.g., 1 FAM 241.3 lists the Legal Adviser's authorities). This is the backbone for functions and authorities. Record the CT (change transmittal) number and date on each FAM page.
2. **"State Organization Structure" dataset on data.gov**, published by the Under Secretary for Management. It lists active bureaus and the offices within them. Search catalog.data.gov for "State Organization Structure" (identifier 216300). Use it to build the bureau → office skeleton.
3. **Official Department organization chart**: https://www.state.gov/department-of-state-organization-chart
4. **The 2025 reorganization Congressional Notification (CN 25-032)** and its attached org charts and Tab 2 descriptions. The reorganization took effect around July 1, 2025. Its structure supersedes FAM chapters that have not been updated. Where the FAM and the reorganization conflict, record both and flag the conflict.
5. **Statutes:** U.S. Code via uscode.house.gov (preferred) or govinfo.gov; Public Laws via congress.gov. Core: 22 U.S.C. ch. 38 (Department of State, incl. 2651a, 2656), State Department Basic Authorities Act of 1956, Foreign Service Act of 1980 (22 U.S.C. ch. 52), Inspector General Act, Foreign Assistance Act of 1961, Arms Export Control Act, Immigration and Nationality Act (for CA), Omnibus Diplomatic Security and Antiterrorism Act of 1986 (for DS).
6. **Regulations:** eCFR, 22 CFR Part 5 (Organization) and others: https://www.ecfr.gov/current/title-22
7. **Delegations of Authority and Executive Orders:** federalregister.gov.
8. **Congressional Research Service** reports (congress.gov/crs) for context and cross-checks only, not as the authority itself.

### URL conventions for authority links

- U.S. Code: `https://uscode.house.gov/view.xhtml?req=granuleid:USC-prelim-title{T}-section{S}&num=0&edition=prelim`
- CFR: `https://www.ecfr.gov/current/title-{T}/section-{P}.{S}` (or `/part-{P}`)
- FAM: `https://fam.state.gov/fam/01fam/01fam{NNNN}.html`
- Public Law: congress.gov bill/law page
- Federal Register: the document's federalregister.gov page
- Use pinpoint citations (subsection) when the source gives them, e.g., `22 U.S.C. 2651a(b)(3)`.

## Current-structure warning

The Department was substantially reorganized in 2025. Among other changes, bureaus were eliminated, merged, or renamed, and the former "J family" functions moved under a foreign assistance and humanitarian affairs Under Secretary. Expect stale information in FAM chapters, older org charts, and secondary sources. For every unit:

- Determine whether it is **active**, **abolished**, **merged**, or **renamed** as of the latest source.
- Keep abolished and renamed units in the registry with `status` and `successor_id`. Don't delete them, so the site can show lineage.
- Stamp every page with an "as of" date.

Use the top-level families below only as a sanity check. **Verify every name, symbol, and reporting line against current sources.**

- S: Office of the Secretary and offices reporting directly to the Secretary
- D: Deputy Secretary; D-MR: Deputy Secretary for Management and Resources (verify current status)
- P: Under Secretary for Political Affairs (regional bureaus, IO)
- E: Under Secretary for Economic Growth, Energy, and the Environment
- T: Under Secretary for Arms Control and International Security
- M: Under Secretary for Management
- R: Under Secretary for Public Diplomacy (and Public Affairs; verify current title)
- F: Under Secretary for Foreign Assistance and Humanitarian Affairs (verify exact current title and symbol)

## Data model (single source of truth)

All site content is generated from flat files in `data/registry/`. Never hand-edit generated pages.

### `units.csv`

| field | description |
|---|---|
| `unit_id` | stable slug, e.g. `m-ca-vo` |
| `office_symbol` | official symbol, e.g. `CA/VO` |
| `official_name` | full name exactly as in source |
| `short_name` | common abbreviation, if any |
| `unit_level` | per 1 FAM 010: bureau, office, division, branch, etc. Use `center`, `directorate`, `staff` only if the source uses them |
| `unit_category` | e.g., regional bureau, functional bureau, special envoy office, post-related |
| `parent_id` | `unit_id` of the immediate parent (blank only for `S`) |
| `family` | S, D, P, E, T, M, R, F |
| `head_title` | title of the head (no personal names required; if added, put them in a separate dated file) |
| `senate_confirmed` | TRUE / FALSE / unknown |
| `status` | active, abolished, merged, renamed, unverified |
| `successor_id` | for abolished/merged/renamed units |
| `fam_section` | e.g., `1 FAM 241` |
| `fam_ct` | change transmittal number and date |
| `functions_summary` | 1 to 3 sentences paraphrased from the FAM functional statement |
| `source_ids` | semicolon-separated keys into `sources.csv` |
| `unit_scope` | domestic or post |
| `post_id` | for post units, e.g., `accra` |
| `agency` | State, or the home agency for other-agency elements at post |
| `functional_parent_id` | Washington bureau or home-agency office that gives functional direction |
| `com_authority` | TRUE if under Chief of Mission authority; FALSE if under an area military commander |
| `as_of` | date of the most recent source supporting this row |
| `notes` | conflicts, uncertainty |

### `authorities.csv` (one row per unit-authority pair)

| field | description |
|---|---|
| `unit_id` | FK to units |
| `authority_type` | establishing_statute, functional_statute, delegation_of_authority, executive_order, regulation, fam, administrative |
| `citation` | e.g., `22 U.S.C. 2651a(b)(3)`, `Delegation of Authority No. 311`, `E.O. 12163` |
| `public_law` | e.g., `Pub. L. 84-885` where applicable |
| `url` | link to primary-source text |
| `pinpoint_note` | what this authority does for this unit |
| `source_id` | where the mapping came from (usually the FAM *Authorities* subsection) |

### Additions to `units.csv`

| field | description |
|---|---|
| `reorg_tier` | 1 to 5, per "Reorganization law" above |
| `reorg_instrument` | short statement, e.g., "Act of Congress amending BAA sec. 1(g)" or "Secretary's authority + CN under 22 U.S.C. 2706 + 1 FAM update" |
| `functions_movable_admin` | TRUE if 2651a(a)(3) to (a)(4) lets functions be reassigned without legislation (FALSE for IG and CFO authorities) |

### `amendment_targets.csv` (one row per unit-provision pair; Tiers 1 to 3)

| field | description |
|---|---|
| `unit_id` | FK to units |
| `target_role` | primary or conforming |
| `act_name` | e.g., State Department Basic Authorities Act of 1956 |
| `act_section` | e.g., `sec. 1(c)(6)` |
| `usc_cite` | e.g., `22 U.S.C. 2651a(c)(6)` |
| `usc_positive_law` | TRUE / FALSE for that U.S.C. title |
| `drafter_cite` | full form: "Section 1(c)(6) of the State Department Basic Authorities Act of 1956 (22 U.S.C. 2651a(c)(6))" |
| `operative_text` | the short operative phrase (under 25 words) that creates the unit or position |
| `amendment_action` | strike / redesignate / amend, plus a one-line effect |
| `enacted_by` | Public Law and section that added the provision |
| `expires` | for appropriations provisions: end of the fiscal year; else blank |
| `comps_url` | GovInfo Statute Compilation link |
| `usc_url` | uscode.house.gov link |
| `source_id` | FK to sources |

### `sources.csv`

`source_id`, `title`, `issuing_body`, `url`, `retrieved_date`, `version_or_ct`, `local_path` (cached copy in `data/raw/`), `sha256`.

## Repository layout

```
state-dept-org-wiki/
├── CLAUDE.md
├── README.md
├── renv.lock
├── _quarto.yml
├── index.qmd                  # overview + interactive org chart
├── about-structure.qmd        # terminology from 1 FAM 010, kinds of authority, methods
├── families/                  # one page per family (generated)
├── units/                     # one page per unit (generated)
├── authorities/               # index of every cited authority, with backlinks to units
├── reorganization.qmd         # the five tiers, notification rules, how to read an amendment target
├── posts/                     # embassy template page + exemplar mission (generated)
├── changes.qmd                # reorganization lineage and site changelog
├── data/
│   ├── raw/                   # cached source files, never edited
│   ├── registry/              # units.csv, authorities.csv, sources.csv
│   └── review/                # conflicts.csv, unverified.csv for human review
├── R/
│   ├── 01_fetch_sources.R
│   ├── 02_parse_fam.R
│   ├── 03_parse_datagov.R
│   ├── 04_build_registry.R
│   ├── 05_build_authorities.R
│   ├── 06_generate_pages.R
│   └── utils.R
├── tests/testthat/            # registry validation tests
└── .github/workflows/publish.yml
```

## Site requirements

- Quarto website, published to **GitHub Pages** with the `quarto-dev/quarto-actions` publish workflow (`gh-pages` branch).
- Home page: an interactive, collapsible tree of the whole Department (use `echarts4r` tree or a D3 collapsible tree). Clicking a node opens its unit page.
- Each family page shows its subtree and a table of its units.
- Each unit page shows: official name and symbol, level, head title, parent (breadcrumb from Secretary down), subordinate units, functions summary, an **Authorities** table grouped by `authority_type` with live links, sources with retrieval dates, and status/lineage.
- Each unit page also has a **"What it would take to reorganize"** box: the tier, the instrument, whether functions can be moved administratively, and a table of the primary and conforming amendment targets (drafter citation, operative text, action, links to COMPS and the U.S. Code).
- A filterable table of all units by `reorg_tier`, plus a view of every provision in `amendment_targets.csv` grouped by Act and section, so a reader can see everything a single amendment would affect.
- Embassy pages: an "Embassy template" explainer, and the exemplar mission's tree, with a toggle between the post chain of command and the functional reporting lines. Each element links to its Washington bureau or home agency. Label the exemplar with its "as of" date and sources.
- Authorities index: every citation, linked out, with the list of units that rely on it.
- Site-wide search (Quarto's built-in search is fine).
- Footer on every page: "Compiled from public sources. Not an official Department of State product." plus a build date.

## Validation (must pass before any publish)

Write `testthat` tests that check:

- Every `parent_id` exists; no cycles; exactly one root (`S`).
- `office_symbol` is unique among active units.
- Every active unit has at least one row in `authorities.csv`. If it has no specific authority, it has an `administrative` row citing 22 U.S.C. 2651a(a)(4) / 2656, plus a note.
- Every `url` in authorities and sources resolves (HTTP 200 or a documented redirect). Run this as a separate, rate-limited check, not on every build.
- Every unit has at least one `source_id`, and every `source_id` exists in `sources.csv`.
- Every unit has a `reorg_tier`. Every Tier 1 to 3 unit has at least one `primary` row in `amendment_targets.csv` with a `drafter_cite` that names an Act section, not just a U.S.C. section.
- Every Tier 1 position listed in 2651a appears as a unit, and every 2651a paragraph that creates a position or bureau maps to a unit.
- Appropriations-based targets have an `expires` value and a Public Law number.
- Every post unit has `post_id`, `agency`, and `com_authority`. Every State section at post has a `functional_parent_id` that exists among the domestic units. No other-agency element appears unless a source confirms it is at the exemplar post.
- No unit has `status = active` if its only sources predate the 2025 reorganization without confirmation from a post-reorganization source. Flag these to `data/review/unverified.csv`.

## Working rules for Claude Code

- **Plan first.** At the start of each phase, write a short plan and wait for my approval before writing code.
- Fetch politely: cache every downloaded page in `data/raw/` with retrieval date and hash, rate-limit requests, and never re-download a cached file unless asked.
- If a site blocks automated access, stop and tell me which URLs failed. I will download them manually.
- Paraphrase functional statements. Do not paste long FAM passages into pages. Link to them instead.
- When sources conflict, don't pick one silently. Write both to `data/review/conflicts.csv` and tell me.
- Report coverage after each phase: number of units by level and family, percent with non-administrative authorities, and number unverified.
- Before telling me a phase is done, re-read this file and confirm each requirement for that phase is met.

## Phases

1. **Scaffold:** repo, `renv`, Quarto website skeleton, GitHub Actions workflow, empty registry files with headers, tests stubbed. I will create the GitHub repo and enable Pages; give me the exact steps.
2. **Source acquisition:** fetch and cache 1 FAM (all organization chapters and exhibits), the data.gov dataset, the current org chart, and the reorganization notification. Produce `sources.csv`.
3. **Skeleton registry:** families, bureaus, and offices from data.gov + org chart + reorganization documents. Reconcile against 1 FAM. Output conflicts.
4. **Depth:** divisions, branches, and other sub-office units from FAM organization exhibits and bureau pages. Mark anything below the office level that only appears in one source as `unverified`.
5. **Authorities:** parse each FAM *Authorities* subsection, normalize citations, build URLs, add establishing statutes from 22 U.S.C. 2651a and bureau-specific statutes. Run link checks.
6. **Reorganization tiers and amendment targets:** assign `reorg_tier` to every unit. Parse 22 U.S.C. 2651a paragraph by paragraph. Search Title 22 and NDAA and authorization acts for other establishing provisions. Pull the current SFOPS act's section 7015 and any provisions that name units. Map each U.S.C. cite to its Act section through source credits and COMPS. Find conforming provisions. Output `amendment_targets.csv` and list ambiguous cases in `data/review/`.
7. **Embassy:** compare Accra, Dakar, and Abidjan on sources and recommend one. After my approval, build the exemplar mission's units, both reporting lines, authorities, and reorganization tiers, plus the generic embassy template.
8. **Site generation:** unit, family, authority, reorganization, and post pages; interactive tree; about page.
9. **Validation and publish:** all tests pass, coverage report, deploy to GitHub Pages.
10. **Maintenance:** a script that re-fetches sources, diffs against the cache, and lists changed FAM CTs and new or removed units for review.

## First session prompt

> Read CLAUDE.md fully. Then summarize the mission, the data model, and Phase 1 in your own words, list any questions or ambiguities you see, and propose the Phase 1 plan. Do not write code until I approve the plan.
