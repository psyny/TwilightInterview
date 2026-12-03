#import "/theme/theme.typ": *
#import "../data.typ": *

#chapter(
  number: "Appendix",
  title: "Quick Reference",
  art-id: "opener-reference",
  quote: [Write it down. Write all of it down. The night forgets nothing, and neither should we.],
  quote-by: "Hunter's journal",
)

== Character Build Checklist

+ *Class:* Werewolf, Vampire, Hunter or Occultist.
+ *Race:* Werewolf → Human. Vampire → Glimmerborn, Ashen, Gravekin or Highblood. Hunter or Occultist → Human or Dhampir.
+ *Background:* one of the setting's backgrounds.
+ *Ability scores:* Standard Array (15, 14, 13, 12, 10, 8), Point Buy (27 points) or Rolling (4d6, drop the lowest, six times). Then add the background's +2/+1 or +1/+1/+1.
+ *Alignment:* law–chaos and good–evil.
+ *Picks:* werewolf: a free form gene + 2 gene points; vampire: a free Dominion rank I + 3 gift points; hunter: a free Discipline rank I + 2 talent points; occultist: two secrets.
+ *Hit Points:* maximum Hit Point Die + Constitution modifier (werewolf 12, vampire 8, hunter 10, occultist 8).
+ *Proficiencies:* saving throws and skills from your class, skills and tool from your background.
+ *Equipment:* class option A or its gold, plus background equipment or 50 GP.
+ *Languages:* Common plus two.
+ *Write down:* AC, Initiative (Dexterity modifier), Speed, Proficiency Bonus (+2), and your class resource (stamina 10, blood 12, 2 supplies, or analysis with Forethought 2).

== A 1st-Level Turn

What each class can do with its action, Bonus Action and Reaction at 1st level, before any picks.

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  table.header[Class][Action][Bonus Action][Reaction],
  [Werewolf], [Attack (Claw or Bite in a beast form; a weapon in human form)], [Shapeshift, Frenzy or Feral Mend (2 stamina)], [Retaliate (1 stamina)],
  [Vampire], [Attack (Claw or Bite), or cast a Dominion spell], [Feed (+1 blood) or Blood Mending], [Unnatural Reflexes (1 blood)],
  [Hunter], [Prepare (and go On Watch)], [Mark Quarry], [Watch Shot],
  [Occultist], [Attack, or a secret], [Scrutinize (mark a Subject)], [Exploit: Subvert (±d4, +1 analysis)],
)

== Resources at a Glance

#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  table.header[Class][Resource][Recovery],
  [Werewolf], [Stamina, maximum 10], [Your Stamina Recovery at the start of each turn in combat (+1 in a Frenzy, +1 under a full moon); +5 on entering a Frenzy; all on a Short or Long Rest],
  [Werewolf], [Shapeshifts], [One on a Short Rest, all on a Long Rest; unlimited under a full moon],
  [Vampire], [Blood, maximum 12 (spells cost rank + Spell Cost)], [By feeding (a few features also restore some)],
  [Hunter], [Supplies (for Arts)], [All on a Long Rest],
  [Hunter], [Traps], [Set with the Prepare action; up to your Proficiency Bonus active at once, each for 1 hour],
  [Occultist], [Analysis, maximum 5], [Gained in play (Subvert, some secrets); set to Forethought at Initiative; drop to 0 when combat ends, or after 10 minutes without gaining one],
))

== Frenzy in Brief

+ Enter on purpose (Bonus Action), or when you or an ally you can see becomes Bloodied and you fail a Willpower save (DC 10 or half the damage, whichever is higher; Disadvantage under a full moon).
+ Shift into a beast form (expending a Shapeshift) and regain 5 stamina. Out of Shapeshifts: shift anyway, regain no stamina and lose all your stamina.
+ Resistance to Bludgeoning, Piercing and Slashing damage, Advantage on Strength checks and saves, +1 stamina per turn, no spells or Concentration. Frenzy damage on every attack, and every ally within 5 feet takes it too, hit or miss.
+ You must attack every turn. No enemy in sight means the nearest ally.
+ After attacking an ally: Willpower save against your Calm DC to end the Frenzy.
+ Nobody you can reach to attack, or you fall Unconscious: the Frenzy ends.

#block(breakable: false)[
  == Exploit in Brief

  + Trigger: a creature other than you, that you can see within 60 feet, makes an attack roll or saving throw that comes from an action, Bonus Action or Reaction, or rolls Initiative. Not skill checks or other ability checks, not movement, not the start or end of a turn (the Physician's Not Yet is the exception: it also works on death saving throws).
  + Take your Reaction after the d20 is rolled, before the result is known.
  + Choose one Exploit effect. *Subvert:* add or subtract your Subvert die and gain 1 analysis point. Other effects cost analysis points and replace Subvert.
  + Exploit doesn't mark. Mark your Subject with Scrutinize (Bonus Action) or a secret. One Subject at a time.
]

#block(breakable: false)[
  == Weaknesses of the Night

  #table(
    columns: (auto, 1fr),
    table.header[Who][What Hurts Them],
    [Werewolves], [Silver (Silver Bane); losing control (Frenzy); the full moon (harder to resist Frenzy)],
    [Glimmerborn], [Sunlight reveals them; fire; their scent],
    [Ashen], [Sunlight burns and can destroy them; they must sleep by day],
    [Gravekin], [Sunlight dazzles them; they can't pass for human; they must rest in earth],
    [Highblood], [Thresholds, running water, holy symbols and garlic; weakened by day],
    [Dhampirs], [The weekly thirst; vampires and werewolves can smell them],
    [All vampires], [Starvation (The Thirst); hunter light that counts as sunlight],
  )
]
