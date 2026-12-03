# Occultist

The fourth class: the mortal who knows too much. Inspired by Anne Rice's Talamasca, but not limited to it: spies, relic thieves, spiritualist mediums, a vampire house's day-agents, the human kin of werewolf families, and the interviewer who sits across the table from a monster. **The book never uses the name "Talamasca"**; the setting's own order is the *Velum* (working name).

Numbers live in `data/occultist.yaml`; book text in `books/players/chapters/08-occultist.typ`.

## Brief (from the author)

- Represents Talamasca-style agents, among others: a person who knows a lot about the supernatural.
- Focus on **buffs and debuffs, deception and observation**. Thieves, rogues, spies. A mix of Rogue and Bard, with the supernatural in place of the arcane.
- **Magic at a minimum.** Not magical beings; one specialization can be a psychic.
- Flexible, like the other classes. **About preparation, not about reactions; not fast; calculating.**
- **Analysis points** are the gimmick: one kind of action spends them, another generates them. Cap 5. Most things cost 0–1 and gain 0–1; a few powerful things cost more.
- **Exploit** is the reaction, available at 1st level, and gains 1 analysis point. It triggers on an enemy or ally action that rolls a d20 (not movement). It can mark the creature. Only one marked creature at a time; many abilities key off the mark.
- The 1st-level Exploit effect is **Subvert**: add or subtract 1d4 from the d20 roll. **Each choice node adds another Exploit effect**, costing 1 analysis point. Some abilities add more effects (e.g. a counterspell that costs more and replaces the d4).
- **No points.** The player picks abilities (**secrets**) at levels, from one pool with level requirements.
- Choice nodes are **not** the specialization; the secrets are. Secrets play with the other classes' mechanics (poisoned blood that hurts a feeding vampire, inducing or ending a werewolf's Frenzy). **About 70% specific, the rest generic.**
- Not a damage dealer: a support character. Flavor is always occult: a mortal in a world of horrors, with madness and paranoia.

## v1 design (by Claude, open to change)

- **Chassis:** d8, DEX and WIS saves, light armor, simple weapons and Finesse/Light martial weapons, Thieves' Tools plus Disguise or Forgery Kit, 4 skills, Expertise at 1st and 6th (Rogue). Races: Human, Dhampir.
- **Analysis:** maximum 5. Set to **Forethought** (2 / 3 at 5th / 4 at 11th; raised by 1 when Scrutinize lost its point) when you roll Initiative. **Drops to 0 when combat ends**, and outside combat after **10 minutes without gaining a point** (author's call). Initiative always sets it to Forethought, which stops players from stockpiling points outside combat; secrets mostly used outside fights (Tainted Blood, Threshold Sign, Iron and Salt, Talk Them Through) have a no-cost version that takes time instead; preparation is rewarded instead through **Field Notes** (2nd level: study a creature for 10 minutes, +1 point when it's in the fight) and preparation secrets.
- **Base economy:** the only guaranteed income is *Subvert* (Reaction, +1), and only if the reaction isn't spent on another Exploit effect: about 1 point per round, plus Forethought. *Scrutinize* (Bonus Action) only marks a Subject; it gave +1 in the first draft, which made income 2 per round, filled the cap by round 2–3 and made 1-AP effects free (removed by the author's call). Other income comes from secrets triggered by events (Probing Strike, Blood Count, Tells of the Change, Field Partner, Trapwise, Skim the Surface) or by giving up the action (Calculate). **Rule of thumb: no secret gives points every turn for just a Bonus Action.**
- **The Subject:** one marked creature, until a Long Rest or a new mark. Marked by Scrutinize (Bonus Action) and by some secrets (Provoke the Beast, Mind Needle, Mirror Glance, Trapwise, Field Notes). **Exploit doesn't mark** (the author's call, changing the brief): each part of the turn has one job. The Bonus Action aims (Scrutinize), the Reaction generates or spends (Exploit), the action spends. Switching targets costs the Bonus Action, which competes with Bonus Action spenders.
- **Exploit:** a creature other than you within 60 feet makes an attack roll or saving throw that is part of, or caused by, an action, Bonus Action or Reaction (not movement, not start or end of turn), **or rolls Initiative** (author's call). **Never on skill checks or other ability checks** (author's call). Use it after the roll, before the result. One effect per Exploit. Effects other than Subvert replace it (no die, no point) unless they say otherwise. On Initiative, analysis is set to Forethought first; pass/fail effects do nothing there.
- **Subvert die:** d4, d6 at 9th, d8 at 17th (the scaling is Claude's addition; the brief said d4).
- **No extra reactions.** The occultist has exactly one reaction per round, unlike the hunter. Its secrets have no Reaction type; reactive secrets are *Exploit effects*.
- **Secrets:** 2 at 1st, then one at every level that isn't an ASI or Epic Boon level: 16 by 20th, from a pool of 64 (about a quarter of the pool, like the werewolf's genes). Retrain one per level. Types: Passive, Action, Bonus Action, Exploit Effect. Each secret has tags, an optional ability (for its DC), and an `ap` cost and/or a `gain`.
- **Categories** (the book groups secrets by these, not by type): Secrets of the Blood (vampires, 14), of the Moon (werewolves, 14), of the Hunt (hunters, 8), of the Grave (the dead, 8): 44 specific, about 70%. Secrets of the Mind (psychic, 7, all require *Sensitive*, the only magical secrets) and Tradecraft (12): 19 generic. 9 secrets are Exploit effects.
- **v1.1 additions** (targeted at gaps, not filler): Exploit effects for Hunt, Grave and vampire defense (Flush Out, Ward of the Departed, Break the Gaze); Talk Them Through (Bonus Action coaching, since Exploit doesn't work on ability checks); Hunt and Grave depth (Shared Quarry, Rigger, Bind the Spirit, Corpse Reading); the detective and spy fantasy (Coffin Lore, Correspondents, Psychometry, Mind Link); werewolf counters (Scent Mask, Deaf to the Howl). Avoid adding generic number boosts: they become must-picks or filler.
- **Secrets and monsters:** secrets name PC features (blood, stamina, Frenzy, Watch Shot). Each gives an alternative for monsters without that feature, or the DM uses the closest equivalent.
- **Counterspell:** *Refutation* (Tradecraft, Exploit, 3 AP, 5th level): against a supernatural power that causes a D20 Test; the user makes a Wisdom save or the power fails and its resources are lost.
- **Choice nodes:** each teaches an Exploit effect (the occultist's personality), plus a small passive at 3rd.
  - 3rd, *The Method*, 1 AP: Saboteur (Sabotage), Deceiver (Misdirection), Confessor (Dread), Guardian (Intercede), Physician (*Not Yet*, 2 AP: on an attack roll against an ally, an ally's saving throw or an ally's death saving throw, the only Exploit allowed at the start of a turn; it doesn't change the roll, and afterwards the ally regains 2d8 + level; plus *the Black Bag*, a 1-minute treatment outside combat that heals 2d8 + level or ends Poisoned or a nonmagical disease, 2 uses per Short Rest, 3 from 11th), Opportunist (Opening: a reaction weapon attack without ability modifier). The Physician (author's request, v0.3) is the party healer. Its heal is an Exploit effect, so its Reaction chooses between healing (2 AP) and Subverting (+1), and its action stays free for secrets. A first draft used an action (3 AP, 2d8 + twice the level) and no Exploit effect; the author agreed it broke the node rule and played like a cleric, so it moved to Exploit. Not Yet costs 2 AP for about 14 HP at 5th, the same rate per point as the Guardian's Intercede (1 AP for about 7 prevented): Guardian prevents, Physician repairs.
  - 11th, *The Long Game*, 2 AP: Contingency, Turncoat, Lifeline.
  - 17th, *The Final Secret*, 3 AP: Checkmate, Revelation, Turn the Tables.
  - The brief said node effects cost 1 point; the 11th and 17th effects cost 2 and 3 because they're much stronger.
- **Other features:** Occult Cipher (thieves' cant), Case File (3rd), Cold Read (5th), Paranoia (7th), The Archive (9th, 3 questions per Long Rest), Unremarkable (10th, Sanctuary-like once per creature per combat), Clear Sight (13th), Cold Analysis (14th, +1 when an Exploited test fails), Fortress of Reason (15th), Nothing Escapes You (18th), The Last Secret (20th, one secret per round costs 1 less).
- **Lore:** the Velum (founded on the "First Interview", a confession written over seven nights); paths into the dark; a d8 paranoia table; the *Order Novice* background.

## Balance anchors

- **Subvert** ≈ a free Cutting Words / Bardic Inspiration d4 once per round, which also feeds the economy.
- **1 AP** effects ≈ one round of a 1st-level spell or a strong cantrip (Seed of Doubt ≈ Vicious Mockery without the damage). **2 AP** ≈ a 2nd–3rd-level effect for one round. **3 AP** ≈ Counterspell or Hold Monster for a round.
- **Damage:** the Opportunist build sits near a 2024 Rogue at low levels and below it later, always under the Fighter. Support value per round is about 85–105% of a Bard casting Bless and Vicious Mockery, with no daily resource. See [../../balance.md](../../balance.md).

## v0.3 additions

- **Forgettable Face** (Tradecraft secret, passive): social camouflage. With at least two other unhidden Humanoids within 10 feet, the occultist can Hide without cover. A combat that starts around it doesn't include it (no Initiative) until it acts on another creature, is found, loses the crowd or steps forward; then it rolls Initiative at once. Author's call: social stealth only, no combat advantage, so acting on anyone ends it. Camouflage split by class: vampires own darkness (Shadow and Mist Dominions), hunters classic hiding, occultists hiding in plain sight.
- **Garlic Censer and Wolfsbane** affect allied vampires and werewolves too (author's call: roleplay, not a bug).
