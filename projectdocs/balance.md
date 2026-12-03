# Balance

How the classes compare with each other and with official 2024 classes. Numbers come from `tools/balance.py` (run `python tools/balance.py`), a rough damage-per-round model. It's a sanity check, not a simulation: it ignores healing, control, defenses and party play.

## Method

- Main build per class: Werewolf in Wolf Form, always in a Frenzy, with Feral Flurry from 5th (and a Stalker variant). Vampire Flame specialist, *per fight* (4 rounds on a full 12 blood) and *per day* (3 fights of 4 rounds on 18 blood: starts the day full, plus one feeding), with the best mix of casts found by brute force. Hunter with a crossbow, Aiming, Quarry and Watch Shots.
- Baselines: 2024 Barbarian (greataxe, Rage), Wizard (best slots, then cantrip), Fighter (one-handed weapon, Action Surge once per fight). No feats or subclasses for the baselines.
- Primary modifier +3/+4/+5/+5, target AC 13/15/17/19, target save +2/+3/+5/+7, area spells hit 2 targets.

## Results (v0.3)

| Level | Werewolf | Werewolf (Stalker) | Barbarian | Vampire per fight | Vampire per day | Vampire (Blood Sorcerer) per day | Wizard | Hunter | Fighter |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 6.5 | 6.5 | 7.5 | 12.7 | 7.6 | 7.6 | 9.7 | 9.7 | 6.2 |
| 5 | 21.1 | 25.8 | 16.2 | 34.3 | 19.2 | 25.3 | 25.3 | 18.6 | 17.1 |
| 11 | 26.3 | 33.4 | 20.6 | 43.4 | 25.3 | 34.3 | 43.4 | 28.3 | 28.0 |
| 17 | 31.5 | 40.9 | 23.7 | 54.2 | 36.1 | 44.3 | 76.0 | 36.4 | 28.0 |

Before v0.3 (spells cost rank + 1 at every level) the vampire did 15.8 / 43.4 / 42.5 / 45.1 per fight and 12.7 / 25.3 / 25.3 / 29.7 per day: twice the other classes at 1st level, behind them at 17th.

### Occultist (support class)

| Level | Occultist (Opportunist) | Rogue | Occultist support value | Occultist (Physician) value | Bard support value |
|---|---|---|---|---|---|
| 1 | 7.5 | 7.6 | 5.0 | n/a | 5.9 |
| 5 | 13.0 | 13.1 | 11.4 | 13.5 (2 heals) | 13.2 |
| 11 | 17.9 | 21.1 | 18.5 | 22.4 (3 heals) | 21.6 |
| 17 | 21.0 | 28.5 | 24.7 | 27.4 (3 heals) | 23.9 |

- **Damage build:** Opportunist node (reaction attack without ability modifier) + Vital Flaw + Probing Strike, against a 2024 Rogue with Sneak Attack every turn. It's even with the Rogue up to 5th level and falls behind it later, always below the Fighter.
- **Support value** = damage added to three allies + damage prevented from one enemy, per round. The occultist runs Seed of Doubt every round, Subvert every round, Scrutinize in the first round (Exploit doesn't mark), and The Tell as often as its analysis allows. The Bard runs Bless on three allies plus Vicious Mockery. The occultist lands at 85–105% of the Bard *per round*, with **no daily resource**; the Bard spends spell slots. The model ignores the big spenders (Refutation, Precognition, Turncoat, Pinned Heart, Mind Lock).
- **Physician** (3rd-level Method): *Not Yet* is an Exploit effect (2 AP, 2d8 + level after the roll resolves; also on death saves). Each round its Reaction either heals or Subverts, and its action stays free (modeled as a weapon attack). Forethought + the Initiative Subvert open with 3–5 points: 2 heals per 4-round fight, 3 from 11th (Forethought 4). Healing counts 1:1 with damage prevented, which flatters it (overhealing, timing); even so it matches the Bard at 5th and 11th and runs about 15% over at 17th. Out of combat, *the Black Bag* adds 2 heals (3 from 11th) of 2d8 + level per Short Rest: about 24 HP per rest at 3rd, 60 at 11th.

## Reading it

- **Werewolf** is about 25% above a plain Barbarian, roughly a Barbarian with a damage feat. Intended: werewolves dominate melee. They pay with Frenzy damage to adjacent allies, no armor and Silver Bane. The Stalker node is the highest sustained melee damage in the book; Storm-Voice trades single-target damage for area thunder.
- **Vampire** is now on par with the werewolf and the hunter *per day* at every tier (7.6 / 19.2 / 25.3 / 36.1), and keeps its burst identity *per fight* (about 1.3–1.6× the at-will classes, at or below the Wizard from 11th). The Spell Cost column does the work: young blood is thin (rank + 3), an elder's thick (rank + 0). Blood Sorcerer, the damage node, tracks the werewolf's Stalker node (25.3 / 34.3 / 44.3 against 25.8 / 33.4 / 40.9). The per-day numbers assume the DM note: the vampire starts most days near full and feeds once more.
- **Hunter** tracks the Fighter closely, slightly ahead at 17th (four Watch Shots). It needs enemies to trigger its shots and spends its action preparing, so the real number is lower.

## Changes made in this pass

| Change | Why |
|---|---|
| Frenzy damage 1d6/2d6/3d6 → **1d4/1d6/1d8** | Applied to every attack and unlimited per day; was ~50% above Rage |
| Feral Flurry: weak weapon, **no Frenzy damage** | A third full attack at 5th level put werewolves ~55% above Barbarians |
| Stalker extra damage 2d6→6d6 → **2d6/3d6 (9th)/4d6 (15th)** | Stacked with Extra Attack and Frenzy |
| Extra Vigilance: 3 pts at 9th → **4 pts at 11th** | An extra reaction is an extra attack for the hunter |
| Dominion spell cost **rank + 1 blood**; feeding budget guidance | Keeps the burst identity while giving a per-day budget |
| v0.3: Dominion spell cost **rank + Spell Cost** (+3/+2/+1/+0 at 1st/5th/9th/17th, minimum 2) | Rank + 1 gave a 1st-level vampire six spells per tank and a 17th-level one two: an inverted curve |
| v0.3: occultist **Physician** Method (healing) | The party had almost no healing for others |
| Ashen gains **Quickened Blood** | Ashen had the worst drawbacks of any lineage for weaker advantages than Glimmerborn |
| Highblood **Lordly Presence** no longer casts SRD spells | No SRD spells in the book anymore |
| Backgrounds no longer grant **Magic Initiate** | No SRD spells in the book anymore |

## Within-class checks

- **Vampire specialists vs. generalists:** a Flame specialist at 17th spends ~17 of 19 gift points on Flame ranks and spells. A generalist runs two Dominions at rank III. Both are viable; the specialist has bigger guns, the generalist more answers.
- **Hunter creeds:** Alchemist is the strongest 3rd-level option (one free Discipline rank, extra supplies, bombs on Watch Shots, once per round). Watch it in play.
- **Second Instinct** (Speed gift, 2 pts, 5th level): spend 2 blood (1 at rank III) to regain your Reaction, once per round (twice at rank V). The only buy-back of a reaction in the book; it lives on the vampire because blood is finite. Not given to hunters (already scale reactions with Vigilance) or werewolves (stamina regenerates, so it would be free every round).
- **Occultist economy:** Subvert (+1) is the only guaranteed income, about 1 point per round (Scrutinize no longer gives a point: with it, income was 2 per round, the cap filled by round 2–3, 1-AP effects became free and a 9th-level occultist could Mind Lock in 3 rounds out of 4); Forethought (2/3/4) is the opening budget, and analysis is set to Forethought at Initiative and drops to 0 when combat ends, so it can't be stockpiled outside a fight. 1 AP ≈ one round of a 1st-level spell, 2 AP ≈ a 2nd–3rd-level effect for a round, 3 AP ≈ Counterspell or Hold Monster for a round.
- **Occultist nodes:** the first Opportunist draft (reaction attack with full modifier, Vital Flaw on every turn, 19–20 crits) reached 22.5 DPR at 5th, above the Fighter. Fixed: the Opening attack adds no ability modifier, Vital Flaw and Probing Strike work once per round, and the crit range was replaced by a stealth benefit.
- **Werewolf nodes:** Storm-Voice outperforms Stalker against groups; Stalker wins against single targets. Intended.

## Still to watch

- Glimmerborn Marble Skin (damage reduction = Proficiency Bonus) at low levels.
- Vampires who can feed freely (urban campaigns) will outclass the table.
- Blood Sorcerer at 17th+ with Elder of the Blood: rank III spells at the 2-blood floor.
- Physician + Guardian/Lifeline parties: a lot of damage prevention in one character.
- Hunter Watch Shots plus bombs at high levels.
- Frenzy frequency: any ally becoming Bloodied forces a save (the +5 stamina from re-entering in beast form now needs a forced Frenzy).
- Occultist: The Tell and Calculate as possible must-picks; Willbreaker + Provoke the Beast (guaranteed Frenzy for 3 AP); Turncoat at 11th.
