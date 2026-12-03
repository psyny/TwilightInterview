# Twilight Interview

Instructions for AI agents working in this project.

## What this is

A set of D&D 2024 books (a player's book, a monster book, small lore books), written mostly through AI prompting and typeset with Typst. The setting is original but inspired by *Twilight* and *Interview with the Vampire*. A character builder app (`app/`, see `projectdocs/app.md`) is planned for later.

Most work here is writing and game design, not coding: drafting rules, races, classes, NPCs and lore; keeping the setting consistent; and pulling facts out of reference PDFs. Code exists to build the PDFs.

## Project docs

`projectdocs/` holds documentation **about** the project: goals, toolchain, art direction, game-design rules (races, classes, mechanics) and open questions. It is not book content. Read `projectdocs/README.md` and the relevant design docs before designing or writing mechanics. When a design decision is made or changed, update the matching doc and remove resolved items from `projectdocs/open-questions.md`.

## Ground rules

- **Original content only.** The setting borrows themes, tone and archetypes from the source works, not their characters, names, places or text. Don't copy prose from the novels, films or reference PDFs into the books; summarize or rephrase in our own words.
- **Reference PDFs are inputs, not output.** Read them and extract information from them, but never edit them in place and never bundle them into a book.
- **Keep the setting consistent.** Before writing new content, check `bible/` and the existing books so names, dates and facts don't contradict what's already written.
- **Rules:** D&D 5e **2024**. Use 2024 terminology and mechanics. Spells and stat blocks we reference must be in SRD 5.2, which is credited on each book's legal page.
- **Art:** the user provides all art. Never generate or download real art. The build fills missing art with generated placeholders (see below).

## Commands

```sh
python tools/build.py                  # build every book into output/<book>.pdf and output/<book>.md
python tools/build.py players          # build one book
python tools/build.py --watch players  # rebuild on change
python tools/build.py --pages players  # render each page to build/pages/players/*.png
python tools/make_assets.py --force    # regenerate placeholders and textures
```

A normal build also writes `output/<book>.md`, a text-only Markdown copy of the book (no images) for AI tools, such as an assistant that helps players build characters. The build compiles the book a second time with Typst's HTML export in *web mode* (`--input target=web`), converts it with `tools/markdown_export.py` and deletes the temporary HTML; only the PDF and the Markdown are kept. `--pages` and `--watch` skip it.

`make.bat <target>` (Windows) and `Makefile` wrap these. Requirements: Typst (`winget install Typst.Typst`; `build.py` also finds the winget install if it's not on PATH) and Python with `pyyaml` and `pillow`. There are no tests.

**Checking layout:** after changing a book or the theme, run `--pages` and look at the PNGs (contact sheets help). Typst errors stop the build; layout problems (overflowing titles, split boxes, cropped art) only show up in the rendered pages.

## Architecture

- **`data/*.yaml` is the source of truth for rules.** Races, backgrounds, character-creation reference (`character.yaml`: abilities, point buy, skills, alignments, actions), class progression tables and starting equipment, genes, gifts, talents, traps, Hunter's Arts, occultist secrets and choice nodes live there; the books render their tables and catalogs from it, and the future app will read it too. Change numbers there, not in the chapter files. Text fields are Typst markup (`*bold*`, `_italic_`); don't use `#`, `$`, `@`, `<`, `>` or backslashes in them, and don't start a text with `- `, `+ ` or `1. `.
- **`books/<book>/main.typ`** includes `chapters/*.typ`. Each chapter imports `/theme/theme.typ` and, for rules data, `../data.typ`. Class *feature* prose (e.g. "Level 1: Frenzy") is written in the chapter files.
- **`theme/theme.typ`** holds the whole look (see `projectdocs/art-direction.md`): page setup, palette, fonts, `chapter()`, `cover()`, `lore()`, `note()`, `feature()`, `class-table()`, `pick-entry()`, `gift-entry()`, `node-box()`, `art()`. Add new components there, not inline in a chapter. Every component needs a **web-mode branch** (`if web { ... }`): plain headings, paragraphs, lists and tables, no art, no `place`, so the Markdown copy stays complete. Chapter code that builds its own layout (blocks with styled labels, grids) needs the same.
- **Art:** slots and their art briefs are in `assets/art/art.yaml`. Use art with `art("<slot-id>")`, or `column-art`/`wide-art`, never with a direct image path. `build.py` resolves each slot to `assets/art/<id>.<png|jpg|jpeg|webp>` if the user supplied it, then to `assets/art/candidates/<id>.<ext>` (art under review), otherwise to the generated `assets/art/placeholders/<id>.png`, and writes `build/art.json`, which the theme reads. To add an art slot, add it to `art.yaml`; the placeholder is generated on the next build.
- **Paths in Typst** are root-relative (`/data/...`, `/assets/...`) because the build passes `--root` as the project folder.

## Writing the book text

- Write rules text the way a published rulebook does: state the rule, nothing else. Don't add meta comments such as "This is your first Reaction ability."
- Every gene, gift and talent needs a `type` (`passive`, `action`, `bonus`, `reaction`) and `tags`. The book groups catalogs by type.
- Occultist secrets (`data/occultist.yaml`) have no point cost. Each needs a `category` (the book groups secrets by category), a `type` (`passive`, `action`, `bonus` or `exploit`; never `reaction`, because the occultist's only reaction is Exploit), `tags`, and `ap` (analysis points spent) and/or `gain`. Keep about 70% of secrets specific to vampires, werewolves, hunters or the dead, each with an alternative for monsters that lack the feature it names.
- The book has **no SRD spells**. New vampire spells go in a Dominion section, new hunter Arts in a Discipline section (`data/vampire.yaml` `dominions`, `data/hunter.yaml` `disciplines`), with a minimum rank and a `scaling` row for ranks I–V. Balance them against a D&D spell of level 2r−1 (vampire) or r (hunter); see `projectdocs/design/principles.md`.
- When a book changes notably, bump its version (credits page, `README.md`, `projectdocs/overview.md`) and add an entry to `projectdocs/changelog.md`.
- After changing numbers, run `python tools/balance.py` and update `projectdocs/balance.md` if the picture changes.
- Choice nodes (3rd, 11th, 17th level) hold anything that defines a playstyle. Picks hold tools and tweaks. Don't add playstyle-defining options (like sneak attack) as picks.

## Git commits

- Never add a `Co-Authored-By` trailer for an AI (Claude, Codex, Copilot, etc.), or any other AI watermark, to commit messages.
- Keep commit messages brief and high-level: a short summary line, no blow-by-blow file lists or restated diffs.
