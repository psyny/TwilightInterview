# Twilight Interview

Books for the D&D 2024 rules, set in an original gothic world that draws on the mood and themes of *Twilight* and *Interview with the Vampire*: vampire society, immortality as a curse and a seduction, the beast in the blood, and the people who hunt both.

## The books

| Book | Status |
|---|---|
| Player's book: races and classes (Werewolf, Vampire, Hunter, Occultist) | v0.3 playtest draft → `output/players.pdf` (+ `players.md`, a text copy for AI tools) |
| Monster book | Planned |
| Lore books | Planned |

A character builder app (JSON import/export, no database) is planned.

## Building

Requires [Typst](https://typst.app) (`winget install Typst.Typst`) and Python with `pyyaml` and `pillow`.

```sh
python tools/build.py            # all books -> output/
python tools/build.py players    # one book
```

On Windows you can also use `make.bat build`.

## Adding art

Every art slot and its brief is listed in `assets/art/art.yaml`. Save your image as `assets/art/<slot-id>.png` (or `.jpg`/`.webp`) and rebuild; it replaces the placeholder automatically.

## More

- `projectdocs/`: what the project is, design decisions, art direction, open questions.
- `AGENTS.md`: instructions for AI agents working here.
