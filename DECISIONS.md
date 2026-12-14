# Decisions

One entry per decision, newest at the bottom. Status is one of Accepted, Proposed, Open, or Superseded. Decisions made in the national security wiki (`../NatSecLaw/DECISIONS.md`) are cited there as "NS D-0xx".

## D-001: A separate repository, with a copy of the national security wiki's engine

- **Date:** 2026-12-11
- **Status:** Accepted. Built in `wiki/`, not yet committed.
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
- **Status:** Accepted.
- **Context:** The owner chose a first build of the skeleton and about 15 to 20 core laws, with a process page on foreign aid money, to see locally before anything goes live.
- **Decision:** 22 statutes and one executive order, a "How foreign aid money moves" page, Who's who, glossary, timeline, graph, and laws in flux. No court cases or study guide yet.
- **Consequences:** The build notes that no statute is in a study unit; that is expected until a study guide exists.
