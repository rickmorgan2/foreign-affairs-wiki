# Log

Work log, newest first. One `### <task>` entry per unit of work under each date. Written by `/close-up-shop`. Decisions are in `DECISIONS.md`; current state is in `CLAUDE.md` and `wiki/CLAUDE_README.md`.

---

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
