#import "/theme/theme.typ": *
#import "../data.typ": *

#let accent = accents.hunter

#chapter(
  number: "Chapter VI",
  title: "Hunter",
  art-id: "opener-hunter",
  accent: accent,
  quote: [I don't chase them. I find out where they'll be, and I get there first.],
  quote-by: "A hunter",
  intro: [Hunters are the *strategists and controllers* of the night. They can't trade blows with a werewolf or match a vampire's power, so they don't try. A hunter spends their action *preparing*: setting a trap, taking aim, charging a galvanic bolt, priming a bomb. The damage comes on the enemy's turn, as a reaction, when the monster steps where the hunter knew it would.],
)

#class-table(hunter, accent: accent)

== The Ones Who Fight Back

A hunter is someone who saw the night and didn't look away. Some are orphans of a vampire's dinner, some are priests who stopped praying and started sharpening, and some are dhampirs who know exactly what their father was. They have no curse to draw on, only knowledge, nerve and tools: crossbows, silver, holy water, alchemy and the new galvanic contraptions that spit lightning into the dark.

#class-facts(hunter, races-by-id, accent: accent)

#column-art("class-hunter", height: 2.57in)

== Hunter Features

=== Level 1: Weapon Mastery

You can use the mastery properties of two kinds of Simple or Martial weapons of your choice. Whenever you finish a Long Rest, you can change one of these choices.

=== Level 1: Quarry

As a Bonus Action, you mark a creature you can see within 90 feet as your *Quarry*. Once per turn, when you hit your Quarry with a weapon attack, it takes extra damage of the weapon's type equal to one roll of your Quarry Die (see the table). You have only one Quarry at a time: the mark lasts until you mark another creature or finish a Long Rest, and it needs no Concentration.

=== Level 1: Prepare

You gain a new action, *Prepare*. When you take it, choose one preparation:

#for p in hunter.preparations [#feature(p.name, md(p.text))]

Some Arts give you new preparations; taking one of them counts as using that Art. Whenever you take the Prepare action, whatever you choose, you are also *On Watch* until the start of your next turn.

=== Level 1: On Watch

While you're On Watch, whenever a creature you can see moves, makes an attack roll or casts a spell within the normal range of a ranged or thrown weapon you're holding, you can take a Reaction to make one attack against it with that weapon. This is a *Watch Shot*. If the creature is moving, you can shoot at any point along its path. Like any Reaction, you have one until the start of your next turn; Vigilance (5th level) gives you more.

#lore(title: "Playing a Hunter")[
  Your turn is the setup; their turn is the payoff. Don't take the Attack action unless you must. Prepare, mark your Quarry and wait. The monster has to move, and when it does, it walks into your crossbow.
]

=== Level 1: Hunter's Kit

You carry the tools of the trade and can set traps with the Set Trap preparation. You know the four basic traps below; talents teach more.

- A trap fills a 5-foot space and triggers on the first creature that enters it or starts its turn there. When you set it, you can choose creatures it will ignore.
- Your *trap DC* is 8 + your Proficiency Bonus + your Intelligence modifier. Saving throws against your traps use it, and a creature that searches spots a trap with a Wisdom (Perception) check against it.
- You can have a number of traps active equal to your Proficiency Bonus. If you set another, your oldest trap stops working. A trap lasts 1 hour or until it triggers.

#for t in hunter.traps.filter(t => t.at("basic", default: false)) [#feature(t.name, md(t.text))]

#column-art("spot-trap", width: 55%, height: 1.8in)

=== Level 1: Disciplines

Hunters master *Disciplines*: Galvanics, Alchemy, Sacraments and Snares. Each Discipline teaches *Arts*: contraptions, flasks, rites and tricks. You gain *rank I in one Discipline of your choice* for free.

#feature[Discipline Ranks][Each Discipline has ranks I to V. Each rank costs #hunter.discipline_rank_cost talent points and needs a minimum hunter level (I at 1st, II at 5th, III at 9th, IV at 13th, V at 17th); the Max Rank column of the table shows the highest you can reach. Rank I also gives you the Discipline's *Attunement*.]

#feature[Learning Arts][You buy Arts with talent points, as long as your rank in the Art's Discipline is at least its minimum rank.]

#feature[Supplies][Using an Art costs 1 *supply*, unless its entry says *No supplies*. The Supplies column of the table shows how many you have; you regain all spent supplies when you finish a Long Rest. An Art always works at your rank in its Discipline.]

#feature[Rules][Your Art save DC is 8 + your Proficiency Bonus + the modifier of the Discipline's ability (INT or WIS), and your Art attack bonus is your Proficiency Bonus + that modifier. Arts are craft, not magic, so they can't be dispelled, except Sacraments, which are holy magic.]

=== Level 1: Talents

You gain talent points, shown in the Talent Pts. column, and spend them on talents (see "Talents" below).

=== Level 2: Steady Hands

You gain a +2 bonus to attack rolls you make with ranged weapons.

=== Level 3: Choice Node

You choose one option from *Hunter's Creed* (see "Choice Nodes" below). It decides how you hunt.

=== Level 3: Know Thy Enemy

When you mark a creature as your Quarry, you learn its damage Vulnerabilities, Resistances and Immunities, and its condition Immunities.

=== Level 4: Ability Score Improvement

You gain the Ability Score Improvement feat or another feat of your choice for which you qualify. You gain this feature again at hunter levels 8, 12 and 16.

=== Level 5: Vigilance

You can take extra Reactions. The Vigilance column of the table shows how many, and the number grows at 11th and 17th level. You regain them at the start of each of your turns, as you do your normal Reaction. You can use the extra Reactions only for Watch Shots and for Reactions from hunter features and talents, and you can't take more than one Reaction in response to the same trigger.

=== Level 6: Quick Hands

Once on each of your turns, you can take the Aim or Set Trap preparation as a Bonus Action. This doesn't put you On Watch.

=== Level 7: Evasion

When you're subjected to an effect that allows a Dexterity saving throw to take only half damage, you take no damage on a success and half damage on a failure, unless you have the Incapacitated condition.

=== Level 10: Never Unready

When you roll Initiative, you're On Watch until the start of your first turn.

=== Level 11: Choice Node

You choose one option from *The Last Hunt*.

=== Level 14: Deadly Patience

Once per round, when you hit your Quarry with a Watch Shot, roll your Quarry Die twice for Quarry's extra damage and add both rolls.

=== Level 15: Relentless Pursuer

Your Speed increases by 10 feet, and Difficult Terrain doesn't cost you extra movement.

=== Level 17: Choice Node

You choose one option from *Legend of the Hunt*.

=== Level 18: Hunter's Senses

You have Blindsight out to 10 feet, and you can't be Surprised.

=== Level 19: Epic Boon

You gain an Epic Boon feat or another feat of your choice for which you qualify.

=== Level 20: Apex Hunter

Your Quarry Die damage is doubled against a creature that has the Grappled, Paralyzed, Prone or Restrained condition.

== Choice Nodes

Choice nodes decide *how* your hunter fights; talents customize it. You choose one option from each node, at 3rd, 11th and 17th level. Choice-node options can't be bought with talent points or retrained.

#for n in hunter.nodes { node-box(n, accent: accent) }

== Talents

Talents are the skills that keep a hunter alive. Each shows its cost in talent points and its tags; talents with several ranks can be bought again.

#pick-catalog(hunter.talents, talent-names, "Talents")

== Disciplines

Each Discipline is a school of the hunter's craft. Buy ranks in it, then buy its Arts. Arts show their minimum rank, what each rank does and their talent-point cost.

#for dis in hunter.disciplines {
  spell-section(dis, talent-names, dis.name, hunter.discipline_ranks, hunter.discipline_rank_cost, "arts", "talents", pick-entry,
    cost-note: a => if a.at("free", default: false) { "No supplies" } else { "1 supply" },
    accent: accent)
}
