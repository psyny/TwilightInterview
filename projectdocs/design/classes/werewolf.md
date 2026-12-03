# Werewolf (class)

**Identity: sustain.** The werewolf can't be matched in a long fight. Stamina recovery every turn, self-healing and rage keep it going after other classes have run dry.

The **melee powerhouse**. Based on the Barbarian chassis. There are **no subclasses**: werewolves are customized through **genes**.

## Forms

There are two werewolf forms. At 1st level the character **must take one form gene**:

- **Wolf Form**: a true wolf, not a humanoid, as big as a pony but Medium for game purposes. Barbarian movement speed. Advantage on skill checks that use wolf senses (smell, hearing, tracking).
- **Werewolf Form**: humanoid wolf-beast. Gains a climb speed, but less movement speed than Wolf Form.

The other form can be bought later as a gene.

### Natural weapons

Werewolves fight mainly with bite and claw (see [../combat.md](../combat.md#natural-weapons-first)):

- **Wolf Form:** the bite is stronger than the claw.
- **Werewolf Form:** the claw is stronger than the bite.

Genes add reasons to use each one, such as extra bite or claw attacks and reactions that use a specific attack. No gene raises their damage dice; they scale with class level.

Shapeshifting **never replaces the character's stats** (unlike the Druid's Wild Shape). The character keeps their own ability scores and hit points and gains form-specific traits on top.

### Shapeshift uses

- Limited number of shapeshifts per day.
- **During a full moon, shapeshifting is unlimited.**

## Genes

A large catalog of werewolf traits, replacing subclasses.

- Werewolves earn **gene points** as they level.
- Genes **cost different amounts** of points.
- Genes can have **prerequisites**: a minimum level and/or other genes.
- Genes can have **levels**: buying a gene again makes it stronger.
- Genes **customize**; the playstyle itself comes from **choice nodes** at 3rd, 11th and 17th level (see [../combat.md](../combat.md#choice-nodes)).
- Each gene has a **type** (Passive / Action / Bonus Action / Reaction) and **tags**.
- No gene increases natural weapon damage dice, and no gene should be a must-pick.

Example genes, taken from the earlier subclass ideas:

| Gene idea | Modeled on |
|---|---|
| Extra movement speed | Barbarian Fast Movement / Monk Unarmored Movement |
| Combat maneuvers | Battle Master Maneuvers |
| Tracking, favored prey | Ranger |
| Strong self-healing | n/a |
| Wall/ceiling climbing (gene); sneak attack is the *Stalker* choice node | Rogue |
| Martial-arts style strikes | Monk |
| Grapple and throw | Barbarian / grappler builds |
| Howls that buff allies or debuff enemies | Bard-like auras |
| Stamina pool increase | n/a |
| Recover stamina when taking damage | n/a |
| Second form (Wolf or Werewolf) | n/a |

## Stamina

A pool of points spent on gene abilities, regeneration and similar effects.

- Every werewolf starts with **10 stamina**. Some genes increase the maximum.
- Stamina **regenerates every turn**, +1 while in a Frenzy.
- **Entering a Frenzy gives a burst** of 5 stamina (none if out of Shapeshifts). From a beast form, only a forced Frenzy (Blood Is Spilled or another effect you didn't choose) gives it (v0.3: Ride the Beast + Calling the Beast was a +5 loop).

## Self-healing

All werewolves have some baseline self-healing. Genes can improve it.

## Frenzy (decided: one feature, no separate Rage)

Rage and the involuntary frenzy are merged into a single feature, **Frenzy**.

- **Entering:** voluntarily as a Bonus Action, or involuntarily when **the werewolf or one of its allies becomes Bloodied** and it fails a Willpower save. No limit per day, but only while not already in a Frenzy (v0.3 sweep: re-entering a Frenzy you were already in gave +5 stamina each time).
- **On entering:** shift into a beast form (if in human form, uses a Shapeshift) and **regain 5 stamina**. With **no Shapeshift uses left**, it shifts anyway but **gains no stamina and loses all remaining stamina**. No HP damage.
- **While in a Frenzy:** the old Rage benefits (resistance to weapon damage, Advantage on Strength checks and saves), Frenzy damage on every attack that also hits adjacent allies, **+1 stamina recovery per turn**, and **can't cast spells or maintain Concentration**. **Locked in beast form** (author's call, v0.3: it's an uncontrollable wolf form): no return to human form, and the form lasts until the Frenzy ends. Must attack every turn; attacks the nearest ally if no enemy is in sight.
- **Ending:** a Willpower save against the Calm DC after attacking an ally; or no one to attack; or Unconscious. It can't be ended at will (the *Ride the Beast* gene allows it).

## v1 decisions (by Claude, open to change)

Numbers live in `data/werewolf.yaml`; book text in `books/players/chapters/05-werewolf.typ`.

- **Chassis:** d12, STR and CON saves, no armor (Feral Defense: 10 + DEX + CON), shield in human form, simple weapons. Races: Human only.
- **Forms:** Wolf Form is Medium (but big), speed 40, strong Bite / weak Claw. Werewolf Form is Medium, speed 30, climb 30, strong Claw / weak Bite. The second form costs 3 gene points. A shift is a Bonus Action that lasts 1 hour. Shifts per day: 2 → 5 by level, one regained on a Short Rest.
- **Natural weapon dice:** strong d8 / d10 / d12 / 2d8 and weak d6 / d8 / d10 / d12, at levels 1 / 5 / 11 / 17.
- **Frenzy numbers:** save DC 10 or half the damage that caused the Bloodied; Frenzy damage 1d4 / 1d6 / 1d8 at levels 1 / 9 / 16 (lowered in the balance pass); Calm DC 15 down to 11. *Eye of the Storm* (14th) stops misses from hurting adjacent allies.
- **Stamina:** max 10 (+5 at 15th). Recovery each turn of 1 / 2 / 3 / 4 by level, +1 in a Frenzy. All restored on a Short Rest.
- **Starting options:** Feral Mend (Bonus Action, 2 stamina), Retaliate (Reaction, 1 stamina), Frenzy and Shapeshift (Bonus Actions).
- **Silver Bane:** silver bypasses the Frenzy's resistance and blocks healing until the end of your next turn.
- **Full moon:** unlimited shifts, +1 stamina recovery, Disadvantage on saves to resist Frenzy.
- **Feral Flurry:** bonus attack with the weak weapon, without Frenzy damage (balance pass).
- **Pack Mind** gene: telepathy between werewolves in beast form (pack fantasy).
- **Gene points:** level + 1. 41 genes, typed and tagged, plus eight Feral Maneuvers.
- **Thunder:** the werewolf's element. *Storm-Voice* (3rd-level node) trades one attack for a Thunder Howl cone; genes Thunderclap, Rolling Thunder (Storm-Voice only), Thunder in the Blood and Drown Them Out (a counter-spell roar).
- **Choice nodes:** 3rd, *Heart of the Beast* (Alpha / Berserker / Stalker (sneak attack) / Storm-Voice (thunder) / Juggernaut); 11th, *The Old Blood* (Undying Beast / Moon-Touched / Primal Terror); 17th, *Legend of the Wild* (Devourer / Pack Lord / Unbound).
