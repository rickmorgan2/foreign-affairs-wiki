# CLAUDE.md

What's true now about this repo. History is in `LOG.md`; decisions are in `DECISIONS.md`.

## Layout

| Path | What it is |
|---|---|
| `wiki/` | The foreign affairs and assistance legislation wiki. Quarto site built with R; the engine is a copy of the national security wiki's (`../NatSecLaw/natsec-wiki/`), adapted (D-001). |
| `wiki/CLAUDE_README.md` | Wiki schema, vocabularies, accuracy rules, watch list and statute inventory. **Read it before editing wiki data.** |
| `wiki/docs/` | The generated site, built locally and ignored by git. `publish` copies it to the `gh-pages` branch, which GitHub Pages serves. Never edit by hand. |
| `wiki/data/registry/`, `wiki/data/review/`, `wiki/R/dos_*.R`, `wiki/state-dept/` | State Department organization section (D-005): registry, review lists, its R code, and its pages. The build stops if the registry fails validation. |
| `wiki/data/raw/` | Cached downloads for the organization section, ignored by git; `data/registry/sources.csv` records each file's date and hash. |
| `Open wiki.cmd` | Double-click to open the wiki locally: rebuilds if any source changed, then serves it and opens the browser. |
| `.site/` | Local git worktree of the `gh-pages` branch, written by `publish`. Ignored; never edit by hand. |
| `wiki/.published` | Publish record written by `publish`; a change to it on main starts the Pages workflow. |
| `.github/workflows/pages.yml` | Deploys the `gh-pages` branch to https://rickmorgan2.github.io/foreign-affairs-wiki/ when `wiki/.published` changes on main. |
| `LOG.md`, `DECISIONS.md` | Session log (newest first) and decision record. Written by the `close-up-shop` skill. |
| `.claude/skills/close-up-shop/` | End-of-session skill: `/close-up-shop`. |

## Run and publish

From `wiki/`:

- `Rscript R/deploy.R open` (or double-click `Open wiki.cmd` at the repo root) opens the wiki in a browser, rebuilding first if a source changed. `Rscript R/deploy.R` previews with live reload; `render` builds `docs/`; `check` renders and then tests every internal link and, with chromote, key pages at phone width; `serve` serves `docs/` at http://localhost:4321; `zip` writes a shareable zip.
- To publish: `Rscript R/deploy.R publish "what changed"` from main. It runs `check`, commits any source changes with the message, copies the build to the `gh-pages` branch (through a worktree at `.site/`), pushes, records the publish in `wiki/.published`, and waits until the site is live. `--dry-run` builds and stops. No R runs in CI. The repository's Settings > Pages > Source is "GitHub Actions"; the site has been live since December 14, 2026.

## Working rules

- Commit or push only when the owner asks.
- Edit the sources of truth (`data/`, `R/`, `assets/`, `_includes/`, the top-level `.qmd` files), never the generated `statutes/`, `cases/`, `study/units/` or `docs/`.
- Never put the owner's email or other personal details in requests to outside services.
- A law both wikis cover gets a full entry in each, written for each wiki's readers (D-003). A fix to a shared law's facts should be made in both.
- End a work session with `/close-up-shop`.
- The owner is newer to Git and GitHub: before running a Git or GitHub Actions step, say in a sentence or two what it does.
- R style: native pipe `|>`, tidyverse, namespace-qualified calls (`dplyr::mutate()`), short line comments, no em or en dashes as section dividers.
- Study guide and State Department section work alternate by session (D-006).
- State Department section (D-005; rules in `wiki/CLAUDE_README.md`):
  - Start each phase with a short plan and wait for the owner's approval before writing code.
  - Fetch politely: cache every page in `wiki/data/raw/` with its retrieval date and hash, rate-limit, and never re-download a cached file unless asked. If a site blocks scripts, stop and list the URLs; the owner downloads them.
  - When sources conflict, write both to `wiki/data/review/conflicts.csv` and say so; never pick one silently.
  - After each phase, report coverage (units by level and family, share with non-administrative authorities, number unverified), and re-read the section's rules to confirm each requirement for the phase is met before calling it done.

## Gotchas

- On Windows, `serve` and `preview` hold `docs/` open, so stop them before `render` or `publish` (os error 32). `open` serves a temporary copy and does not block.
- A full render clears `docs/` before rebuilding it, so a render that fails partway leaves `docs/` incomplete. `publish` runs `check` first and stops if it fails.
- Quarto is not on the Git Bash PATH; `R/deploy.R` finds Positron's copy. To render one page for a quick look, run `"/c/Program Files/Positron/resources/app/quarto/bin/quarto.exe" render <file>` from `wiki/`.
- On Windows, `Rscript -e` breaks when the code contains `|`; put test code in a file.
- `check`'s phone test catches only page overflow and JavaScript errors, not wrong text or a wrapped top bar: the "U.S. NatSec Law" phone title passed it. Measure with chromote (a script file, per the gotcha above) when that matters.
- Both wikis are served from rickmorgan2.github.io and share browser storage, so this wiki's study-progress keys carry an `fa-` prefix.
- uscode.house.gov answers scripts at `https://uscode.house.gov/us/usc/119-120/t<title>/s<section>/` (the old `view.xhtml` form returns 404). It is newer than GovInfo's Code. Congress.gov, gao.gov, and several agency sites refuse scripted requests; check those links by hand.
- The Federal Register API (`federalregister.gov/api/v1`) answers scripts; search executive orders with `conditions[term]=<number>`.
- `gh` is not installed. Read Actions run status from the public API: `curl -s "https://api.github.com/repos/rickmorgan2/foreign-affairs-wiki/actions/runs?per_page=3"`.
