# Decisions

One entry per decision, newest at the bottom. Status is one of Accepted, Proposed, Open, or Superseded. Decisions made in the national security wiki (`../NatSecLaw/DECISIONS.md`) are cited there as "NS D-0xx".

## D-001: A separate repository, with a copy of the national security wiki's engine

- **Date:** 2026-12-11
- **Status:** Accepted. Built in `wiki/`; committed in 173ec60 and published December 14, 2026 (5360e64).
- **Context:** The owner had decided that foreign affairs and assistance get their own wiki (NS D-022) and asked to build it. They created this repository on GitHub.
- **Decision:** The wiki lives in its own repository, rickmorgan2/foreign-affairs-wiki, with the same layout as NatSecLaw (the site in `wiki/`, published through a `gh-pages` branch and the Pages workflow). Its engine is a copy of the national security wiki's R code, styles, scripts, and checks, adapted, rather than a shared engine.
- **Consequences:** The two can change independently. A fix to the engine in one has to be copied to the other by hand. The NDAA, objections, member-lens, and version-1 features were removed or left dormant (`ndaa_acts.yml` is empty).

## D-002: Ten topics for foreign affairs and assistance

- **Date:** 2026-12-11
- **Status:** Accepted.
- **Context:** The engine expects ten topics with validated colors.
- **Decision:** Foundations; the State Department and the Foreign Service; the power of the purse; development assistance; global health and humanitarian aid; security assistance and arms transfers; sanctions and economic tools; human rights and democracy; international organizations; treaties and international agreements. They reuse the national security wiki's ten hues, which passed the palette validator as a set.
- **Consequences:** Adding a topic means the same edits listed in `wiki/CLAUDE_README.md`.

## D-003: Shared laws get a full entry in each wiki

- **Date:** 2026-12-11
- **Status:** Accepted.
- **Context:** Many laws matter to both wikis: the Foreign Assistance Act, the Arms Export Control Act, IEEPA, the State-foreign operations appropriations, the Impoundment Control Act, and others.
- **Decision:** Each wiki has its own entry, written for its readers, with a link across from the home and About pages. Verified citations and change records are carried over from the national security wiki and their text rewritten for foreign affairs readers.
- **Consequences:** Facts in a shared entry (status, citations, change records) have to be kept in step in both wikis.

## D-004: First edition is the site plus core laws, shown locally before publishing

- **Date:** 2026-12-11
- **Status:** Accepted. Carried out: published December 14, 2026 (5360e64), after the corrections logged that day.
- **Context:** The owner chose a first build of the skeleton and about 15 to 20 core laws, with a process page on foreign aid money, to see locally before anything goes live.
- **Decision:** 22 statutes and one executive order, a "How foreign aid money moves" page, Who's who, glossary, timeline, graph, and laws in flux. No court cases or study guide yet.
- **Consequences:** The build notes that no statute is in a study unit; that is expected until a study guide exists.

## D-005: The State Department organization map is a section of this wiki

- **Date:** 2026-12-14
- **Status:** Accepted. Instructions folded into `wiki/CLAUDE_README.md` and `CLAUDE.md`; `CLAUDE_DoS-organization.md` removed. Phase 1 (scaffold) done December 14, 2026, approved by the owner the same day. Phases 2 and 3 (sources, skeleton and offices) largely done December 14, waiting on 1 FAM; Phase 5 (authorities) done December 15, 2026 except the FAM's *Authorities* subsections, with provisional administrative rows approved by the owner. Phases 1 to 5 are uncommitted. Progress per phase is in `wiki/CLAUDE_README.md`.
- **Context:** The owner wrote a plan (`CLAUDE_DoS-organization.md`) for a fully sourced map of the State Department: every unit from the Secretary down, one real embassy, each unit's legal authorities, and what it would take to abolish or move it. The plan called it a section of this wiki but described a separate site with its own repository layout, `renv`, `testthat`, and a `quarto-actions` workflow.
- **Decision:** Build it as a section of this wiki: pages under `wiki/state-dept/`, data in `wiki/data/registry/` and `wiki/data/review/`, generated and validated by this wiki's R engine, and published with `Rscript R/deploy.R publish`. No separate repository, `renv`, `testthat`, or `quarto-actions`; the plan's validation rules run in the build and stop it on failure, with link checks run separately. Its rules on sourcing, terminology, the data model, reorganization tiers, the embassy, and phases are kept, adapted to this repo. Each phase starts with a plan the owner approves.
- **Consequences:** Unit pages can link to statute entries already here (for example the Basic Authorities Act and the Foreign Service Act). The section shares the wiki's build time and failure modes: a registry error stops the whole build.

## D-006: A study guide like the national security wiki's, alternating with the organization map

- **Date:** 2026-12-14
- **Status:** Accepted. Part 1 in progress.
- **Context:** The national security wiki has a study guide: ordered units with reading paths, study notes, key terms, Issues for Congress, and review questions, plus flashcards. The copied engine still has the code; this wiki's `data/study/units.yml` was empty.
- **Decision:** Eight units on the current entries, following the ten topics, with study overview and flashcards pages; units grow as laws are added. Work alternates by session between the study guide and the organization map's phases.
- **Consequences:** Every statute should sit in at least one unit (the build lists any that do not). Browser progress keys carry an `fa-` prefix so they do not collide with the national security wiki's on the same site.

## D-007: The organization plan's source rules for the whole wiki

- **Date:** 2026-12-14
- **Status:** Proposed. Applies to the State Department section under D-005; wiki-wide use awaits the owner.
- **Context:** The organization plan bans some sources (Grokipedia, NewsTarget, NewsInsights, The Pricer), allows Wikipedia only as a way to find a primary source, and requires anything unverified to be recorded as unverified rather than guessed.
- **Decision (proposed):** Apply these rules to every entry in the wiki.
- **Consequences:** `ieepa-1977`, which cites Wikipedia for *Learning Resources v. Trump*, would need the opinion instead.

## D-008: Cover every law that shapes the State Department and the foreign affairs agencies, and the Farm Bill's food aid

- **Date:** 2026-12-14
- **Status:** Accepted. Coverage plan in `wiki/CLAUDE_README.md` ("Coverage plan"); no batch started.
- **Context:** The owner asked to include Food for Peace and every other State-relevant program funded through the Farm Bill, and all legislation that affects the structure, organization, operations, and staffing of the State Department and the other foreign affairs elements, "as complete as possible."
- **Decision:** Add statute entries in batches, each verified against primary text under the accuracy rules: Farm Bill food aid first, then the Department's organic and structural laws, security and oversight, the authorization acts, public diplomacy and broadcasting, offices created by subject-matter laws, the other foreign affairs agencies and elements at post, cross-cutting personnel and staffing law, and the executive orders that organize foreign assistance.
- **Consequences:** The wiki grows from 23 entries to roughly 70. New topics may be needed (D-002); each batch updates the inventory, edges, change records, and study units. The entries double as the authorities the State Department organization section (D-005) links to.
