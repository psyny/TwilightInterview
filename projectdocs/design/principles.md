# Design principles

Rules that apply to all player options and mechanics.

## Base system

- **D&D 5e 2024 rules** are the baseline. Use 2024 terminology, stat-block format and mechanics.
- **Closed option list.** Players may pick only the races, classes and backgrounds defined for this world. Standard PHB races, classes and backgrounds are not available.
- **No multiclassing.** A character has exactly one class for their whole career.
- **Ability scores** keep their standard D&D roles plus defined roles in class mechanics. See [abilities.md](abilities.md).

## Balancing approach

Balance is hard, so we anchor to official numbers. Each new class or feature is modeled on the power level of an existing D&D class or feature, then heavily re-flavored and re-structured. For example, a werewolf's speed matches a Barbarian's and a gene maneuver matches a Battle Master's. When designing something new, name the official feature it's balanced against.

## Our own spells

The book has **no SRD spell list**. Vampires cast the spells of their *Dominions*; hunters use the *Arts* of their *Disciplines*. Both are written for this setting and balanced against D&D spells:

- A Dominion or Discipline is a **section** with a ranked key pick (ranks I–V at levels 1/5/9/13/17, 2 points per rank) and its own spells or Arts, each bought with points.
- **Vampire** Dominion rank r ≈ a spell of level 2r−1 (full caster). Casting costs **rank + the Spell Cost bonus** of the vampire's level (+3 at 1st, +2 at 5th, +1 at 9th, +0 at 17th), never less than 2 blood. Cantrips cost no blood but need 2 on hand.
- **Hunter** Discipline rank r ≈ a spell of level r (half caster). Arts cost **1 supply** (some are free) and always work at the hunter's rank.
- Each class gets its first rank free at 1st level (vampire Dominion, hunter Discipline), like the werewolf's free form.

SRD *creatures* (bats, wolves, zombies...) are still used for summons and shapes.

## Combat dynamism

Standard D&D gives most classes few uses for their reaction and bonus action. Here, **every class must have meaningful reaction and bonus-action options**, available early and growing with level. When reviewing a class design, check that a typical turn uses the action, bonus action and reaction, not just the action. See [combat.md](combat.md).

## Build freedom

Players should be free to build the character they imagine. There are no meta picks, no easy combos, and no penalty for mixing themes. **Choice nodes** (3rd, 11th and 17th level) decide the main playstyle; point-bought picks customize it. See [combat.md](combat.md#choice-nodes).

## Races carry no ability score bonuses

No race grants ability score increases. Races differ through traits, advantages and drawbacks. See [races.md](races.md).

## Build-your-own classes instead of subclasses

Instead of fixed subclasses, the main classes are built from choice nodes plus a pool of picks: genes (werewolf), gifts (vampire) and talents (hunter) paid for with points, and secrets (occultist), one learned per level. Each class also has its own resource that fuels its abilities: stamina, blood points, supplies for the hunter, analysis points for the occultist. Two characters of the same class should be able to play very differently.
