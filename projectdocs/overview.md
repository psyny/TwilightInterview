# Overview

## What we're making

A set of books for the D&D 2024 rules, set in an original world that draws on the themes and tone of *Twilight* and *Interview with the Vampire*, plus classic vampire and werewolf folklore.

The books include their own player options. The world allows only the races and classes defined for it, so they work as a self-contained supplement.

## The books

The project produces several separate books (separate PDFs), not one big volume:

| Book | Folder | Contents | Status |
|---|---|---|---|
| **Player's book** (classes & races) | `books/players/` | Races, classes (werewolf, vampire, hunter, occultist), genes, gifts, talents, secrets, and the player-facing rules that go with them | v0.3 playtest draft |
| **Monster book** | `books/monsters/` | Creature stat blocks and monster lore | Not started |
| **Lore books** (several, small) | `books/lore/<name>/` | Short books about the setting: places, factions, history, etc. | Not started |

Working names only; final titles are not decided. Each book builds independently, but they all share one visual theme (`theme/`) and the same setting canon (`bible/`).

## How the work gets done

- **Writing is AI-assisted.** Most content (chapters, NPCs, mechanics, encounters) is drafted and revised through prompts, then reviewed by the author.
- **Reference PDFs are inputs.** We extract information from them and never republish them.
- **Rules live in data.** Races, classes, genes, gifts, talents, secrets and progression tables are YAML files in `data/`. The books render their tables and catalogs from those files, and the future app will read the same files, so the two can never disagree.
- **Code is minimal.** It builds the book PDFs, generates placeholders, and (later) extracts text from reference PDFs. The one larger piece of code will be the character builder app (see [app.md](app.md)).
- **The author provides all the art.** Until then, the build uses generated placeholders (see [art-direction.md](art-direction.md)).

## Toolchain

**Typst** typesets the books. A single program (`winget install Typst.Typst`) that reads YAML directly, places images precisely and builds in seconds. Python (with `pyyaml` and `pillow`) runs the helper scripts.

```
python tools/build.py                 # build every book into output/ (PDF + Markdown copy for AI tools)
python tools/build.py players          # build one book
python tools/build.py --watch players  # rebuild on every change
python tools/build.py --pages players  # render pages to PNG for layout review
python tools/make_assets.py --force    # regenerate placeholders and textures
```

`make.bat` / `Makefile` wrap these.

## Folder layout

```
TwilightInterview/
  projectdocs/   docs about the project (this folder)
  data/          rules data (YAML): races, classes, genes, gifts, talents
  books/         one subfolder per book; each has main.typ and chapters/
    players/       player's book (classes & races)
    monsters/      monster book (planned)
    lore/<name>/   small lore books (planned)
  theme/         theme.typ: page layout, typography, components shared by all books
  assets/
    art/         art.yaml (art slots and briefs), real art as <slot-id>.png, placeholders/ (generated)
    fonts/       OFL fonts used by the theme
    textures/    generated parchment and night backgrounds
  tools/         build.py, make_assets.py, markdown_export.py
  bible/         setting canon: world, timeline, factions, NPCs, locations (planned)
  references/    pdfs/ (originals, git-ignored), extracted/ (text dumps, git-ignored), notes/ (planned)
  prompts/       reusable prompt templates (planned)
  app/           character builder app (planned, see app.md)
  build/         intermediate build files (git-ignored)
  output/        generated PDFs and Markdown copies (git-ignored)
```

Git isn't set up yet, but `.gitignore` is maintained from the start.
