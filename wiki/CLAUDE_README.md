# CLAUDE_README: U.S. Foreign Affairs and Assistance Legislation Wiki

Read this at the start of a session that works on the wiki. It describes the project, how the data is structured, and the rules for extending it. The engine is a copy of the national security wiki's (`../../NatSecLaw/natsec-wiki/`, D-001); its `CLAUDE_README.md` documents features this wiki has kept but not yet used, such as court cases, study units, and the NDAA records.

## What this project is

A Quarto website, rendered with R, that works as a wiki and knowledge graph of U.S. foreign affairs and foreign assistance statutes:

- One page per statute, linked to its official text on GovInfo, with a few executive orders.
- A "How foreign aid money moves" page (`aid-money.qmd`) that follows aid from the budget request to a payment overseas.
- A Who's who page of committees and agencies, a glossary with term popups, a timeline, a knowledge graph, a Laws in flux list, and a Sources page.
- Not yet built: court cases, a study guide, flashcards.

## Audience and tone

The readers are congressional staff, interns, and newcomers, as in the national security wiki (NS D-010):

- Neutral and nonpartisan, in the manner of a Congressional Research Service product. Describe positions and attribute them; never argue one.
- Bottom line first: the first sentence of a summary says what the law does.
- Precise citations a staffer can draft from: section numbers, U.S. Code cites, public law numbers, Statutes at Large pages.
- Plain words and short sentences. Third person on statute pages.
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
assets/*.js                 graph, statute table, statute-page graph
statutes/*.qmd              GENERATED, never edit
docs/                       GENERATED site; ignored by git
index.qmd aid-money.qmd graph.qmd whos-who.qmd in-flux.qmd sources.qmd manifest.qmd about.qmd   top-level pages
study/glossary.qmd study/timeline.qmd                                                            reference pages
```

To change content, edit YAML or CSV and render. The statute entry schema, official link rules, change-record rules, and glossary rules are the national security wiki's; see its `CLAUDE_README.md`. In short: every statute needs at least one of `public_law`, `stat`, `usc`, or `usc_path`; `[[id]]` links work in `summary`, `significance`, and `provisions`; a change record has `by` (a wiki id) or `law` with `public_law` and `date`; and every record with `by` needs an edge.

## Shared laws (D-003)

These entries also exist in the national security wiki, where their citations and change records were first verified: `faa-1961`, `aeca-1976`, `ieepa-1977`, `leahy-laws`, `sfops-approps-annual`, `impoundment-1974`, `state-basic-1956`, `fsa-1980`, `farra-1998`, `state-auth-2026`, `millennium-challenge-2003`, `glomag-2016`, `unpa-1945`, `case-zablocki-1972`, and `title22-usc`. Keep facts in step: when a status, citation, or change record changes in one wiki, change it in the other. The text (summary, significance, topics) is written for each wiki's readers and may differ.

## Controlled vocabularies

Topic keys (D-002): `foundations` (Constitution and the Code), `state-dept` (the State Department and the Foreign Service), `purse`, `development`, `humanitarian` (global health and humanitarian aid), `security-assistance`, `sanctions`, `human-rights`, `multilateral` (international organizations), `agreements` (treaties and international agreements). Each statute lists one or more, lead topic first. Adding a topic means editing `topic_labels`, `topic_short`, and `topic_colors` in `R/helpers.R`, the `$topics` map and `$t-` variables in `styles.scss`, `TOPIC_ORDER` in `assets/graph.js`, and `data/topics.yml`.

Layers: `constitution`, `framework`, `authorizing`, `provision`, `order`, `code` (descriptions in `layer_desc`). Status keys: `in-force`, `partly-expired`, `lapsed`, `repealed`, `superseded`. Edge relations: `amends`, `repeals`, `succeeds`, `relies_on`, `constrains`, `enacted_in`, `part_of`, `funded_by`, `related` (and `ruled_on`, built from cases).

## Accuracy rules

1. Verify every citation against the primary text: the current U.S. Code at uscode.house.gov (`/us/usc/119-120/t<title>/s<section>/`, current through Pub. L. 119-120 as of December 2026), the Statutes at Large on GovInfo (`govinfo.gov/link/statute/<vol>/<page>` opens the law; `pdftotext` reads the first page), GovInfo's public law text since 1995, and the Federal Register for orders.
2. Never write that a law depends on an order; an order draws its power from the Constitution or a statute.
3. Where the status of a law is changing, end its status note with "Check current status." and cite the source; it then appears on Laws in flux.
4. Attribute characterizations ("the State Department has called it ...") and contested facts.

## Watch list (as of December 11, 2026)

- `sfops-approps-annual`: the continuing resolution (Pub. L. 119-103) ran through December 11, 2026; the Senate passed a further stopgap through March 19, 2027 that day, not yet reported signed. Update the status note when it is law, and when a full-year fiscal 2027 act passes.
- `farra-1998`, `eo-14169`: USAID wind-down litigation and any law on USAID's status.
- `impoundment-1974`, `rescissions-2025`: pocket rescission litigation and GAO decisions.
- `pepfar-2003`: reauthorization bills.
- `food-for-peace-1954`: the farm bill (House H.R. 7567 would move Title II to the Agriculture Department); the interagency agreement covers fiscal 2025 and 2026 only.
- `build-act-2018`: authorities end December 31, 2031.
- `millennium-challenge-2003`: status of the agency and its compacts after the 2025 review.

## Candidates not yet included

Peace Corps Act (1961), Trafficking Victims Protection Act (2000), International Religious Freedom Act (1998), Foreign Missions Act (1982), Smith-Mundt Act (1948), Taiwan Relations Act (1979), Global Fragility Act (2019), Countering America's Adversaries Through Sanctions Act (2017), Helms-Burton (1996), Export Control Reform Act (2018), the Bretton Woods Agreements Act (1945) and the other international financial institution laws, the Foreign Agents Registration Act (1938), and Supreme Court cases such as United States v. Curtiss-Wright (1936), Zivotofsky v. Kerry (2015), Medellín v. Texas (2008), and Train v. City of New York (1975).

## Current inventory

22 statutes, 1 executive order, 37 edges, 13 Who's who entries, 54 change records (December 11, 2026).

| id | title | year | layer | status | topics |
|---|---|---|---|---|---|
| `constitution-foreign-affairs` | U.S. Constitution: Foreign Affairs, Treaty, and Spending Powers | 1788 | constitution | in-force | foundations, agreements, purse |
| `title22-usc` | Title 22, U.S. Code: Foreign Relations and Intercourse | 1926 | code | in-force | foundations |
| `state-basic-1956` | State Department Basic Authorities Act of 1956 | 1956 | framework | in-force | state-dept |
| `fsa-1980` | Foreign Service Act of 1980 | 1980 | framework | in-force | state-dept |
| `farra-1998` | Foreign Affairs Reform and Restructuring Act of 1998 | 1998 | framework | in-force | state-dept, development |
| `state-auth-2026` | Department of State Authorization Act for Fiscal Year 2026 | 2025 | authorizing | in-force | state-dept |
| `sfops-approps-annual` | State, Foreign Operations, and Related Programs Appropriations Act (annual series) | 1961 | authorizing | in-force | purse, development, security-assistance |
| `impoundment-1974` | Impoundment Control Act of 1974 | 1974 | framework | in-force | purse |
| `rescissions-2025` | Rescissions Act of 2025 | 2025 | authorizing | in-force | purse, development |
| `faa-1961` | Foreign Assistance Act of 1961 | 1961 | framework | in-force | development, security-assistance, human-rights |
| `millennium-challenge-2003` | Millennium Challenge Act of 2003 | 2004 | authorizing | in-force | development |
| `build-act-2018` | BUILD Act (development finance) | 2018 | authorizing | in-force | development |
| `eo-14169` | Executive Order 14169: Reevaluating and Realigning United States Foreign Aid | 2025 | order | in-force | development, purse |
| `food-for-peace-1954` | Food for Peace Act | 1954 | authorizing | in-force | humanitarian, development |
| `mraa-1962` | Migration and Refugee Assistance Act of 1962 | 1962 | authorizing | in-force | humanitarian |
| `pepfar-2003` | United States Leadership Against HIV/AIDS, Tuberculosis, and Malaria Act of 2003 | 2003 | authorizing | partly-expired | humanitarian |
| `aeca-1976` | Arms Export Control Act | 1976 | framework | in-force | security-assistance |
| `ieepa-1977` | International Emergency Economic Powers Act | 1977 | framework | in-force | sanctions |
| `glomag-2016` | Global Magnitsky Human Rights Accountability Act | 2016 | authorizing | in-force | sanctions, human-rights |
| `human-rights-reports` | Country Reports on Human Rights Practices (FAA secs. 116(d) and 502B(b)) | 1974 | provision | in-force | human-rights |
| `leahy-laws` | Leahy Laws | 1997 | provision | in-force | human-rights, security-assistance |
| `unpa-1945` | United Nations Participation Act of 1945 | 1945 | framework | in-force | multilateral, sanctions |
| `case-zablocki-1972` | Case-Zablocki Act | 1972 | provision | in-force | agreements |
