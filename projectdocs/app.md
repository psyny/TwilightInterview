# Character builder app

> **Planned, not started.** This app will be built later. These notes capture what's been decided so far.

A character builder for this game's races and classes. It will live in the `app/` folder.

## Decided

- **Purpose:** build characters using this world's options only (its races and its classes, with their genes, gifts, talents and secrets). No multiclassing.
- **No database.** The app does not store characters.
- **JSON import/export.** Characters are saved and loaded as JSON files that the user keeps.

## Game data

Decided: the app reads the same YAML files in `data/` that the player's book renders (races, backgrounds, classes, progression tables, starting equipment, genes, gifts, talents, costs, ranks and prerequisites, plus `character.yaml`: abilities, standard array, point-buy costs, skills, alignments). Text fields there are Typst markup (`*bold*`, `_italic_`).

## Open

- Tech stack and platform (web page? desktop?).
- The character JSON format.
- Class *feature* text (e.g. "Level 1: Frenzy") is still written in the book's Typst chapters, not in `data/`. Move it to data if the app needs to show it.
