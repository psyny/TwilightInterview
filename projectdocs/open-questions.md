# Open questions

Points that are undecided, plus v1 choices Claude made that need the author's review. Resolve them, then move the answer into the relevant design doc.

## Needs the author's decision

- **Adventure:** the first brief mentioned a D&D adventure, but the book plan (player's book, monster book, lore books) has no adventure. Is the adventure a fourth book, part of the lore books, or dropped?
- **Extra reactions and bonus actions:** for werewolves and vampires, "genes and gifts give more" is implemented as *more abilities* that use the one reaction and bonus action per round. The hunter, by contrast, gets *extra reactions per round* (Vigilance) as its core identity. Confirm both.
- **Setting canon:** world name, places, factions, history. `bible/` is still empty; the player's book avoids proper names for now.
- **Technology level:** galvanic (electric) contraptions imply a gaslamp, Victorian-style era. Confirm for the bible.
- **Final names:** lineage names (Glimmerborn, Ashen, Gravekin, Highblood), the occultist order *the Velum*, class feature names and book titles are working names. The Velum is the first named faction in the player's book; confirm it before it goes into `bible/`.

## v1 choices to review

- **Origin feats:** backgrounds use PHB 2024 Origin feats (Magic Initiate removed). Write setting-specific Origin feats later?
- **Race/class pairing:** Werewolf → Human; Vampire → vampire lineages; Hunter → Human or Dhampir (a new half-vampire race).
- **Frenzy save DC** when an *ally* becomes Bloodied: currently 10 or half the damage the ally took.
- **Frenzy stamina loop:** entering a Frenzy in beast form gives +5 stamina, and voluntary entry is unlimited. It can't be ended at will, which is the brake. Watch for abuse.
- **Feral Defense / Undead Flesh:** werewolves 10 + DEX + CON, vampires 13 + DEX.
- **Blood numbers:** max 12; spells cost rank + Spell Cost (+3/+2/+1/+0 at 1st/5th/9th/17th, minimum 2). Balanced on 18 blood per adventuring day: starts full, plus one feeding (see [balance.md](balance.md)).

- **Occultist choices made by Claude:** the Subvert die grows d4 → d6 (9th) → d8 (17th); node Exploit effects cost 1 / 2 / 3 AP at 3rd / 11th / 17th (the brief said 1); analysis is set to Forethought at Initiative and drops to 0 when combat ends; the Opportunist's reaction attack adds no ability modifier.

## Balance risks to playtest

- **Hunter damage:** Watch Shot plus Vigilance (up to 4 reactions per round at 17th) plus Quarry Die, compared with the Fighter's attacks.
- **Glimmerborn Marble Skin:** damage reduction equal to Proficiency Bonus is strong at low levels.
- **Werewolf sustain:** Feral Mend, Rapid Regeneration and Relentless Beast together.
- **Frenzy frequency:** now any ally becoming Bloodied triggers a save, so in a party of four the werewolf may frenzy in almost every fight at low levels.
- **Hunter bombs:** a bomb in place of a Watch Shot is an area attack on the enemy's turn. Watch it alongside Vigilance (several bombs per round at high level, limited only by charges).
- **Occultist must-picks:** watch *The Tell* (cheap Advantage for the whole party) and *Calculate* (+2 analysis) for becoming automatic picks. Watch Willbreaker + Provoke the Beast (a guaranteed Frenzy for 3 AP) and Turncoat at 11th.
- **Ashen Sunburn:** Proficiency Bonus d6s each turn may be too lethal at 1st level or too weak at 17th.

## Rules to verify

- The book no longer uses SRD spells. Verify that the creatures it references are in SRD 5.2: *Bat*, *Swarm of Bats*, *Swarm of Rats*, *Wolf*, *Dire Wolf*, *Zombie*, *Skeleton*.

## App

- Tech stack and platform, the character JSON format.
