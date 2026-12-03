# Vampire (class)

**Identity: the big guns, on a limited supply of blood.** Vampires have the strongest burst powers of any class, but every big play draws on a blood supply that does not refill on its own. The central tension is overspending: unload powerful gifts and end up drained, or ration blood and fight below full strength.

Modeled on the **Warlock**. Vampires in the source material show a huge range of powers (flight, fire, time-stopping, mind control...). Gifts let us represent that range while keeping it limited and balanced.

## Gifts

- Vampires buy gifts with **gift points** (decided: same point system as genes and talents; easy to balance).
- Gifts are powers such as flight, fire, mind control, etc.
- Gifts are the vampire's **only source of spells**. The vampire has **no spell list**. Instead, a gift grants access to a themed set of spells (e.g. the fire gift grants some fire spells).
- Two vampires of the same class can be completely different, depending on their gifts.
- Some stronger gifts are **choice nodes**: exclusive picks offered at specific levels, outside the normal pool (see [../combat.md](../combat.md#choice-nodes)).
- No gift increases natural weapon damage dice, and no gift should be a must-pick.

## Natural weapons

Vampires fight mainly with **bite and claw**. Weapon use is available through gifts but uncommon. Natural weapons scale with class level (see [../combat.md](../combat.md#natural-weapons-first)).

## Blood points

The vampire's only resource. They replace spell slots.

### Maximum

- The blood point maximum is **fixed**. It does **not** increase with level.
- Some **gifts raise the maximum**, for vampires who choose to invest in them.

### Using blood: spend vs. require

Abilities use blood in one of two ways:

- **Spend:** powerful abilities consume blood points.
- **Require:** weaker abilities only need a minimum amount of blood available and don't consume it. Example: a basic attack usable only while the vampire has at least 2 blood points.

So a drained vampire loses its big powers first, and then its basic tools as well.

### Casting gift spells

Spells granted by gifts cost blood, at two price points:

- **Full power:** cast at the vampire's maximum spell level (determined by level, using normal D&D spell-level progression) for a higher blood cost.
- **Half power:** cast at half that spell level for a lower blood cost.

### Recovering blood: feeding only

- Vampires **do not recover blood naturally**. Resting does not refill it.
- The only way to regain blood is to **feed**.
- **Bite:** every vampire has a bite ability that recovers blood.
  - **Out of combat**, feeding can recover a meaningful amount.
  - **In combat** the bite still works, but feeding takes time, so each bite recovers only a **tiny amount**. It's a way back from empty, not a refill.

### Blood and healing

- **Rest healing depends on blood.** Short-rest and long-rest recovery is tied to the vampire's blood, so a starving vampire heals poorly.
- **Blood for HP:** a vampire can spend blood points to regain hit points quickly.

This means blood is shared between offense, healing and recovery. Every point spent on a gift is a point not available for staying alive.

## Combat dynamism

Every vampire starts with one bonus-action ability and one reaction ability. Gifts unlock more, and more come with levels (see [../combat.md](../combat.md#action-economy)).

## v3 decisions (by Claude, open to change)

Numbers live in `data/vampire.yaml`; book text in `books/players/chapters/06-vampire.typ`.

- **Chassis:** d8, CON and CHA saves, no armor (Undead Flesh: 13 + DEX), simple weapons. Races: the four vampire lineages (Medium, or Small if turned as a child).
- **Natural weapons:** strong Claw d6 → d12, weak Bite d4 → d10.
- **Blood:** max 12, fixed (Deep Reservoir +4 per rank, two ranks; the level 20 capstone adds +6).
- **Dominions (decided: our own spells, sections with ranks):** Flame, Frost, Mind, Shadow, Grave, Mist, Speed, Night's Children, Secrets. Each has ranks I–V (2 gift points per rank; levels 1/5/9/13/17), an Attunement at rank I, sometimes section gifts, and 5–8 spells bought with gift points (cantrips and most spells 1 point, big ones 2). Spells scale by the rank they're cast at; casting costs rank + the *Spell Cost* bonus (see below). One Dominion rank I is free at 1st level.
- **Speed** holds the only reaction buy-back, *Second Instinct* (a gift, not a node: a paid tool, not a playstyle).
- **Gift points:** level + 2. General gifts cover the body, blood and presence (now including Abstinent and Shape of the Wolf).
- **Spell Cost (v0.3):** a class-table column. Casting costs rank + 3 at 1st–4th level, + 2 at 5th–8th, + 1 at 9th–16th and + 0 at 17th–20th, never less than 2 blood (Blood Sorcerer and Elder of the Blood keep that floor). "Your blood thickens with age." It keeps the fixed maximum of 12 and the full-power/half-power choice, but fixes the inverted curve: with rank + 1 at every level a 1st-level vampire had six spells in a full tank (2.5× the other classes per fight) and a 17th-level one only two (behind every class per day). Now a fledgling has three rank I spells, an elder two rank V spells and a rank II.
- **Feeding budget:** balanced on 18 blood per adventuring day: the vampire starts the day near full (it hunted first) and feeds about once more (~6 blood), plus bites in combat. The book has a DM note.
- **Starting options:** Feed, Blood Mending, Unnatural Reflexes.
- **v0.3 sweep rules:** *Feed* (the Bonus Action bite) works only in combat; outside combat, vampires use unhurried feeding and pay its Exhaustion cost (Bonus Action bites on a willing ally were free blood). *One spell per turn:* one non-cantrip Dominion spell per turn (no spell slots, so the 2024 one-slot rule didn't cover it; Quickened Gift allowed two big spells). *Dominion gifts* need rank I in their Dominion. A few features also restore blood (Puppeteer, Nightfall) or raise the maximum (Elder of the Blood), and the Blood text now says so.
- **Spell names:** six names that copied or echoed SRD spells were renamed (ids unchanged): Firestorm → Rain of Cinders, Command Word → One Word (own word list), Raise the Dead → Stir the Graves, Mist Step → Dissolve, Blur → Flicker, Stop Time → The Stilled Clock.
- **v0.3 loophole fixes:** Feeding on a willing creature or an ally gives it 1 Exhaustion level (in-combat bites on a friend were free blood). Voice of Command spends 1 blood instead of requiring 4 (a free lock every turn), and its words are our own (Come, Go, Drop, Down). Unseen at rank III+ is 1 hour that ends on attack, or 1 minute that doesn't (it beat Greater Invisibility). Highblood's running water stays Acid damage, the D&D convention for vampires.
- **Rests:** no Hit Dice; Short Rest spends blood as Hit Dice; Long Rest heals only with at least 1 blood.
- **Choice nodes:** 3rd, *Shape of the Hunger* (Predator / Blood Sorcerer / Puppeteer); 11th, *Ancient Blood* (Undying Mist / Crimson Tempest / Dark Sire); 17th, *Elder's Dominion* (Bloodstorm / Nightfall / Sovereign).
