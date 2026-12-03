#import "/theme/theme.typ": *
#import "../data.typ": *

#let accent = accents.werewolf

#chapter(
  number: "Chapter IV",
  title: "Werewolf",
  art-id: "opener-werewolf",
  accent: accent,
  quote: [It isn't the change that hurts. It's waking up and counting who's still alive.],
  quote-by: "A werewolf",
  intro: [Werewolves are the *sustain* of the night. They don't hit the hardest, but they recover stamina every turn, heal through wounds that would kill anyone else and are still fighting when everyone else is down. Their power and their curse are the same thing: the Frenzy. When blood is spilled, the beast wakes, and it stops caring whose throat it's holding.],
)

#class-table(werewolf, accent: accent)

== Becoming a Werewolf

A werewolf is born human, with the wolf asleep in their blood. Some families carry it for generations; in others it comes from a single bite that didn't kill. It wakes in adolescence or after a violent night, and from then on the werewolf lives with two bodies and one temper.

#class-facts(werewolf, races-by-id, accent: accent)

#column-art("class-werewolf", height: 2.57in)

== Werewolf Features

=== Level 1: Beast Form

You gain one form gene of your choice, *Wolf Form* or *Werewolf Form*, for free. You can buy the other form later with gene points.

#feature[Shapeshift][As a Bonus Action, you can expend a use of Shapeshift to take one of your beast forms, or to switch from one beast form to the other. The Shifts column of the Werewolf table shows how many uses you have. You regain one expended use when you finish a Short Rest, and all of them when you finish a Long Rest. Under a full moon, Shapeshifting expends no uses (see "The Full Moon" in Chapter I).]

#feature[In a Beast Form][A beast form lasts for 1 hour. It ends early if you return to human form as a Bonus Action (which expends no use) or if you have the Incapacitated condition. You keep your Hit Points, ability scores, proficiencies and features: Shapeshifting never replaces your statistics. When you shift, your gear falls to the ground or melds into you (your choice).]

=== Level 1: Natural Weapons

In a beast form you have the Claw and Bite natural weapons (see Chapter I). Their damage dice are shown in the Strong / Weak column of the Werewolf table; your form decides which weapon is strong. In human form you have no natural weapons and fight with weapons instead.

Many features use your *weak die*: the die of your weak natural weapon in the Strong / Weak column. You use it even in human form.

=== Level 1: Feral Defense

While you aren't wearing armor, your base Armor Class equals 10 + your Dexterity modifier + your Constitution modifier. You can use a shield in human form and still gain this benefit.

=== Level 1: Stamina

You have a pool of *stamina* that fuels your genes. Your stamina maximum is *10*; some genes increase it.

- At the start of each of your turns in combat, you regain stamina equal to your Stamina Recovery (see the table), *+1 while in a Frenzy* and +1 under a full moon.
- You regain all your stamina when you finish a Short or Long Rest.

=== Level 1: Frenzy

The beast is always close to the surface. A Frenzy is both your greatest strength and your curse.

#feature[Calling the Beast][As a Bonus Action, you can enter a Frenzy if you aren't already in one. You can do this any number of times.]

#feature[Blood Is Spilled][Whenever you or an ally you can see becomes Bloodied while you aren't in a Frenzy, you must make a *Willpower save* (a Wisdom saving throw). The DC is 10 or half the damage that caused it, whichever is higher. On a failure, you enter a Frenzy. Under a full moon, you have Disadvantage on this save.]

#feature[Entering a Frenzy][When you enter a Frenzy in human form, you Shapeshift into a beast form of your choice, expending a use of Shapeshift, and you *regain 5 stamina*. If you have no uses left, you shift anyway, but you regain no stamina and *lose all your remaining stamina*. When you enter a Frenzy while already in a beast form, you regain 5 stamina only if the Frenzy was forced on you (by Blood Is Spilled or another effect you didn't choose).]

#feature[While in a Frenzy][You gain these benefits and drawbacks:]

- You have Resistance to Bludgeoning, Piercing and Slashing damage.
- You have Advantage on Strength checks and Strength saving throws.
- Whenever you make an attack roll, roll your *Frenzy damage* (see the table) and add it to the attack's damage if you hit. *Every ally within 5 feet of you also takes the Frenzy damage, hit or miss.* Frenzy damage has the same type as the attack's damage.
- You regain 1 extra stamina at the start of each of your turns.
- You can't cast spells or maintain Concentration.
- You can't return to human form, and your beast form lasts until the Frenzy ends, even past 1 hour.
- On each of your turns, you must attack if you can: an enemy you can see, moving toward it if you need to, or, if you can't see an enemy, the nearest ally (the DM chooses between equally near allies).

#feature[Ending a Frenzy][You can't end a Frenzy at will. Right after you attack an ally, you make a Willpower save against your *Calm DC* (see the table); on a success, the Frenzy ends. The Frenzy also ends when you have the Unconscious condition, and at the end of any turn on which there was no creature, enemy or ally, that you could reach and attack.]

#lore(title: "Running with the Pack")[
  Players of werewolves: talk to your party about the Frenzy. Every wound an ally takes can wake the beast, and standing next to a frenzied werewolf is dangerous. That is the point. The best packs learn to give their wolf room, and to stand where the wolf can see an enemy, not a friend.
]

=== Level 1: Feral Mend

As a Bonus Action, you can spend 2 stamina to regain Hit Points equal to a roll of your weak die + your Constitution modifier + your werewolf level.

=== Level 1: Retaliate

When a creature within your reach hits you with a melee attack, you can take a Reaction and spend 1 stamina to make one natural weapon or melee weapon attack against it.

=== Level 1: Silver Bane

When you take damage from a silver weapon or silver ammunition, the Resistance from your Frenzy doesn't reduce that damage, and you can't regain Hit Points from Feral Mend or from genes until the end of your next turn.

=== Level 1: Genes

You gain gene points, shown in the Gene Pts. column, and spend them on genes (see "Genes" below).

=== Level 2: Nose for the Night

In any form, you can tell by smell whether a creature within 30 feet of you is human, vampire, werewolf, dhampir or something else, and you know whether it is alive or undead.

=== Level 3: Choice Node

You choose one option from *Heart of the Beast* (see "Choice Nodes" below). It decides how you fight.

=== Level 4: Ability Score Improvement

You gain the Ability Score Improvement feat or another feat of your choice for which you qualify. You gain this feature again at werewolf levels 8, 12 and 16.

=== Level 5: Extra Attack

You can attack twice, instead of once, whenever you take the Attack action on your turn.

#feature[Fast Movement][Your Speed increases by 10 feet while you're in a beast form.]

=== Level 6: Moonblood

You always know the phase of the moon and the hour of moonrise. Under a full moon, you can sense the direction of every other werewolf within 1 mile of you.

=== Level 7: Feral Instinct

You have Advantage on Initiative rolls.

=== Level 9: Hardened Hide

While you're in a beast form, you gain a +1 bonus to Armor Class.

=== Level 11: Choice Node

You choose one option from *The Old Blood*.

=== Level 11: Relentless Beast

If you drop to 0 Hit Points while in a Frenzy and don't die outright, you can make a DC 10 Constitution saving throw. On a success, your Hit Points instead change to twice your werewolf level. Each time you use this feature after the first, the DC increases by 5. It resets to 10 when you finish a Short or Long Rest.

=== Level 13: Greater Mend

Feral Mend costs you 1 stamina instead of 2.

=== Level 14: Eye of the Storm

While you're in a Frenzy, allies within 5 feet of you take your Frenzy damage only when your attack hits, not when it misses.

=== Level 15: Tireless Beast

Your stamina maximum increases by 5.

=== Level 17: Choice Node

You choose one option from *Legend of the Wild*.

=== Level 18: Indomitable Might

If the total of a Strength check or Strength saving throw you make is less than your Strength score, you can use your Strength score instead.

=== Level 19: Epic Boon

You gain an Epic Boon feat or another feat of your choice for which you qualify.

=== Level 20: Apex Predator

Your Strength and Constitution scores increase by 4, to a maximum of 25.

== Choice Nodes

Choice nodes decide *how* your werewolf fights; genes customize it. You choose one option from each node, at 3rd, 11th and 17th level. Choice-node options can't be bought with gene points or retrained.

#for n in werewolf.nodes { node-box(n, accent: accent) }

== Genes

Genes are the traits the wolf brings out in your blood. Each gene shows its cost in gene points and its tags. Genes with several *ranks* can be bought again to make them stronger, paying the cost each time. Genes with the _howl_ tag are *Howl genes*. No gene makes your Claw or Bite bigger: your natural weapons grow with your level, and your genes decide how you use them. Whenever you gain a werewolf level, you can replace one gene with another you qualify for, but you can't replace your only form gene.

#pick-catalog(werewolf.genes, gene-names, "Genes")

#note(title: "Feral Maneuvers", breakable: false)[
  #for m in werewolf.maneuvers [#feature(m.name, md(m.text))]
]
