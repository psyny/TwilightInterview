#import "/theme/theme.typ": *
#import "../data.typ": *

#let accent = accents.vampire
#let blood = vampire.blood

#chapter(
  number: "Chapter V",
  title: "Vampire",
  art-id: "opener-vampire",
  accent: accent,
  quote: [Every power I have, I bought with someone's evening. I try to remember their names.],
  quote-by: "An Ashen vampire",
  intro: [Vampires are the *big guns* of the night. Their gifts can set a street on fire, stop a heart or bend a mind. But blood never comes back on its own. A vampire who spends freely ends the night starving; a vampire who rations it fights at half strength. Every turn is a choice between power and hunger.],
)

#class-table(vampire, accent: accent)

== The Turned

No one is born a vampire. Each was a human until another vampire drained them to the edge of death and gave them something back. What came back depends on the blood of the one who turned them: that is your lineage (Chapter II). What you do with your undeath is your class.

#class-facts(vampire, races-by-id, accent: accent)

#column-art("class-vampire", height: 2.57in)

== Vampire Features

=== Level 1: Vampiric Body

#feature[Undead Flesh][While you aren't wearing armor, your base Armor Class equals 13 + your Dexterity modifier.]

#feature[Natural Weapons][You have the Claw (your strong natural weapon) and the Bite (your weak one), with the damage dice shown in the Claw / Bite column of the Vampire table.]

=== Level 1: Blood

Blood is your only resource. You have a *blood maximum of #blood.maximum*. It doesn't grow with your level; only a few gifts and features, such as Deep Reservoir, raise it. You begin your unlife with a full supply.

#feature[No Natural Recovery][Resting doesn't restore blood. You regain it by *feeding* (see "Feeding" below) and through a few gifts and choice-node options.]

#feature[Spend or Require][Every gift tells you how it uses blood. Powerful effects *spend* blood: you lose it. Lesser powers only *require* blood: you must have at least that much to use them, but none is lost. A starving vampire loses the big powers first, then the small ones.]

#feature[Bloodbound Rest][You can't spend Hit Point Dice to regain Hit Points. When you finish a Short Rest, you can spend any amount of blood; for each point, roll your Hit Point Die and regain that many Hit Points + your Constitution modifier. When you finish a Long Rest, you regain all your Hit Points only if you have at least 1 blood. With no blood, you regain no Hit Points and gain one level of Exhaustion.]

=== Level 1: The Thirst

While you have 0 blood, you are *Starving*. While Starving, you must make a DC 13 Willpower save whenever a creature you can see within 30 feet takes Piercing or Slashing damage, and whenever you first see a Bloodied Humanoid. On a failure, you use your next turn to move toward that creature and Feed on it, or attack it if you can't Feed.

=== Level 1: Feed

As a Bonus Action, you can make a Bite attack against a creature within 5 feet that is Grappled by you, Incapacitated, Restrained or willing. On a hit, you deal the Bite's damage and *regain 1 blood*. If the creature is willing or is your ally, it also gains 1 Exhaustion level. You can't feed on Undead, Constructs or creatures without blood. You can Feed only during combat; outside combat, you feed unhurried (see "Feeding" below).

=== Level 1: Blood Mending

As a Bonus Action, you can spend blood, up to your Proficiency Bonus. For each point, you regain Hit Points equal to 1d8 + your vampire level.

=== Level 1: Unnatural Reflexes

When you're hit by an attack roll, you can take a Reaction and spend 1 blood to add your Proficiency Bonus to your AC against that attack, possibly making it miss.

=== Level 1: Gifts

You spend gift points on gifts: general gifts, Dominion ranks, and the spells and gifts of your Dominions (see "Gifts" and "Dominions" below). The Gift Pts. column of the Vampire table shows how many gift points you have in total at each level.

=== Level 1: Dominions

Your powers come from *Dominions*: Flame, Frost, the Mind, Shadow, the Grave, Mist, Speed, the Night's Children and Secrets. You gain *rank I in one Dominion of your choice* for free.

#feature[Dominion Ranks][Each Dominion has ranks I to V. Each rank costs #vampire.dominion_rank_cost gift points and needs a minimum vampire level (I at 1st, II at 5th, III at 9th, IV at 13th, V at 17th); the Max Rank column of the table shows the highest you can reach. Rank I also gives you the Dominion's *Attunement*.]

#feature[Learning Spells][Each Dominion has its own spells, and some have their own gifts. You buy them with gift points. A Dominion's gifts need at least rank I in that Dominion, and a spell needs a rank in its Dominion at least equal to the spell's minimum rank.]

#feature[Casting][To cast a spell, spend blood equal to the rank you cast it at + the bonus in the Spell Cost column of the Vampire table. Your blood thickens with age, so the bonus shrinks as you gain levels: a rank I spell costs 4 blood at 1st level, and a rank V spell costs 5 blood at 17th level. A spell never costs less than 2 blood. You can cast a spell at any rank from its minimum up to your rank in its Dominion, and its effect uses that rank (see the spell's rank row). *Cantrips* cost no blood: you only need at least #vampire.blood.cantrip_requires blood, and they always work at your Dominion rank.]

#feature[One Spell per Turn][On a turn, you can cast only one Dominion spell that isn't a cantrip.]

#feature[Rules][Your spell save DC is 8 + your Proficiency Bonus + the modifier of the Dominion's ability (INT or CHA), and your spell attack bonus is your Proficiency Bonus + that modifier. Your spells need no components: only your will and your blood.]

#lore(title: "Pacing the Hunger")[
  A fledgling's blood is thin: twelve blood is three rank I spells, and nothing left to heal with. An elder's is thick: twelve blood is two rank V spells and a rank II one besides. Either way, a wise vampire opens a fight with one great spell, keeps the rest for Blood Mending and the last desperate moment, and makes sure there is someone to feed on before dawn.
]

=== Level 2: Heartbeat Sense

You can hear heartbeats. You know the location of every creature within 30 feet of you that has a heartbeat, even if you can't see it, unless it is behind 1 foot of stone or metal. You have Advantage on Wisdom (Insight) checks against creatures whose heartbeat you can hear.

=== Level 3: Choice Node

You choose one option from *Shape of the Hunger* (see "Choice Nodes" below). It decides how you feed and spend blood.

=== Level 4: Ability Score Improvement

You gain the Ability Score Improvement feat or another feat of your choice for which you qualify. You gain this feature again at vampire levels 8, 12 and 16.

=== Level 5: Unholy Speed

Your Speed increases by 10 feet.

=== Level 6: Centuries of Practice

Choose one skill you're proficient in. You gain Expertise in it.

=== Level 9: Blood Memory

When you finish an unhurried feeding (see "Feeding"), you glimpse the creature's memories. You can ask the DM one question about what the creature did, saw or heard in the last 24 hours, and the DM answers truthfully.

=== Level 10: Deathless

Once per Long Rest, when you drop to 0 Hit Points and don't die outright, you can spend 3 blood to drop to 1 Hit Point instead.

=== Level 11: Choice Node

You choose one option from *Ancient Blood*.

=== Level 13: Night's Dominion

Your Darkvision extends by 60 feet, and you have Resistance to Necrotic damage.

=== Level 14: Elder Reflexes

Unnatural Reflexes no longer spends blood. Instead it requires at least 6 blood.

=== Level 15: Undying Will

You have Advantage on Willpower saves, including those against The Thirst.

=== Level 17: Choice Node

You choose one option from *Elder's Dominion*.

=== Level 18: Ageless Mind

You have Immunity to the Frightened condition and Advantage on saving throws against the Charmed condition.

=== Level 19: Epic Boon

You gain an Epic Boon feat or another feat of your choice for which you qualify.

=== Level 20: Elder of the Blood

Your blood maximum increases by 6, and your Dominion spells cost 1 less blood (still never less than 2).

== Feeding

#column-art("spot-blood", width: 55%, height: 1.8in)

#feature[In Combat][Use the Feed feature, the only way to feed during combat. It's slow and messy, and gives only 1 blood per bite.]

#feature[Unhurried Feeding][Outside combat, you can feed for 1 minute on a creature that is willing, Incapacitated or Restrained the whole time. You regain more blood, at a cost to the creature:]

#table(
  columns: (1fr, auto, 1.3fr),
  table.header[Source][Blood][Cost to the Victim],
  [Humanoid], [up to 6], [1 Exhaustion level per 2 blood taken],
  [Beast, Medium or larger], [up to 3], [1 Exhaustion level],
  [Beast, Small], [1], [none],
  [Stored blood (1 pint)], [1], [an action to drink; spoils in a day],
)

#feature[Draining][If you keep feeding on a Humanoid for another minute, it dies and you regain all your blood. Killing is easy. Living with it is the hard part, and the world, and the hunters, remember.]

#note(title: "For the DM: How Often Do Vampires Feed?")[Blood is the vampire's daily budget. The class is balanced for a vampire that starts most adventuring days near its blood maximum (it hunted before it set out) and finds about one more feeding along the way (around 6 blood), plus bites in combat. Feeding more often makes vampires much stronger; feeding less makes them desperate. Both can be good stories.]

=== Blood-Bound

A Humanoid that drinks your blood on three nights in a row (through the Blood Gift gift, for example) becomes *Blood-Bound* to you. It is Charmed by you, you always know its direction and distance within 1 mile, and you have Advantage on Charisma checks against it. The bond breaks if you harm it. You can have a number of Blood-Bound creatures up to your Proficiency Bonus.

== Choice Nodes

Choice nodes decide *how* your vampire plays; gifts customize it. You choose one option from each node, at 3rd, 11th and 17th level. Choice-node options can't be bought with gift points or retrained.

#for n in vampire.nodes { node-box(n, accent: accent) }

== Gifts

General gifts change your body, your blood and your presence. Each shows its cost in gift points and its tags. Whenever you gain a vampire level, you can replace one gift (or one spell) with another you qualify for.

#pick-catalog(vampire.gifts, gift-names, "Gifts", entry: gift-entry)

== Dominions

Each Dominion is a school of vampire power. Buy ranks in it, then buy its spells and gifts. A vampire who masters one Dominion hits the hardest; one who dabbles in several has more answers. Spells show their minimum rank, what each rank does, and their gift-point cost. Casting costs blood: *the rank you cast at + your Spell Cost bonus*, never less than 2.

#for dom in vampire.dominions {
  spell-section(dom, gift-names, dom.name, vampire.dominion_ranks, vampire.dominion_rank_cost, "spells", "gifts", gift-entry,
    cost-note: sp => if sp.at("cantrip", default: false) { "Cantrip (needs " + str(vampire.blood.cantrip_requires) + " blood)" } else { "Blood: rank + Spell Cost" },
    accent: accent)
}
