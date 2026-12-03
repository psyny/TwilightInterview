#import "/theme/theme.typ": *
#import "../data.typ": *

#chapter(
  number: "Chapter I",
  title: "Rules of the Night",
  art-id: "opener-creation",
  quote: [Silver for the wolf. Sunlight for the dead. And for the hunter, a long night with no sleep.],
  quote-by: "Hunter's proverb",
)

== Building a Character

Follow these steps in order. Everything you need is in this book, plus the 2024 core rules for feats and equipment.

#feature[1\. Choose a Class][Werewolf, Vampire, Hunter or Occultist (Chapters IV to VII). Your class decides which races you can be.]

#feature[2\. Choose a Race][One your class allows (Chapter II). Races give traits, never ability score increases.]

#feature[3\. Choose a Background][One of the setting's backgrounds (Chapter III). It gives your ability score increases, an Origin feat, two skills, a tool and equipment.]

#feature[4\. Determine Ability Scores][Generate six scores (see "Ability Scores"), assign them, then add your background's increases.]

#feature[5\. Choose an Alignment][Decide your character's moral compass (see "Alignment").]

#feature[6\. Choose Your Picks][Spend your starting gene, gift or talent points, or choose your occultist secrets (see "Picks and Choice Nodes").]

#feature[7\. Fill in the Details][Hit Points, proficiencies, equipment and languages (see "What You Get at 1st Level"). Then give your character a name, a face and a reason to be out after dark.]

#table(
  columns: (auto, 1fr),
  table.header[Class][Allowed Races],
  [Werewolf], [Human],
  [Vampire], [Glimmerborn, Ashen, Gravekin, Highblood],
  [Hunter], [Human, Dhampir],
  [Occultist], [Human, Dhampir],
)

#note(title: "No Multiclassing")[A character has one class for their whole career. The classes are built to be complete on their own, and the catalogs of genes, gifts, talents and secrets give each class its range.]

== Ability Scores

Your six ability scores describe your character's body and mind. Each score gives a *modifier*, which you add to checks, saving throws and attacks that use that ability.

#table(
  columns: (auto, 1fr),
  table.header[Ability][Measures],
  ..character-data.abilities.map(a => ([*#a.name* (#a.id)], md(a.measures))).flatten(),
)

=== Generating Scores

Choose one method with your DM. All characters at the table should use the same one.

#feature[Standard Array][Assign these six numbers to your abilities as you like: #character-data.standard_array.map(str).join(", ").]

#feature[Point Buy][Every score starts at 8. You have #character-data.point_buy.budget points to raise them, at the costs below. No score can go above 15 this way.]

#table(
  columns: (auto,) + (1fr,) * 8,
  align: center,
  table.header([Score], ..character-data.point_buy.costs.keys()),
  [*Cost*], ..character-data.point_buy.costs.values().map(str),
)

#feature[Rolling][Roll four six-sided dice and add the three highest. Do this six times, writing down each total, then assign the six totals to your abilities as you like. Rolled characters can be stronger or weaker than the other methods; that's the gamble.]

#note(title: "Optional: Fair Rolls")[If your six rolled scores have a total modifier of +2 or less, or none of them is 14 or higher, roll all six again.]

#feature[Background Increases][After generating and assigning your scores, apply your background: +2 to one of its three abilities and +1 to another, or +1 to all three. No score can go above 20.]

#table(
  columns: (1fr, 1fr, 1fr, 1fr),
  align: center,
  table.header[Score][Modifier][Score][Modifier],
  ..{
    let m = character-data.modifiers
    let half = calc.ceil(m.len() / 2)
    range(half).map(i => {
      let a = m.at(i)
      let b = m.at(i + half, default: none)
      (a.scores, a.mod, if b != none { b.scores } else { "" }, if b != none { b.mod } else { "" })
    }).flatten()
  },
)

=== Abilities in These Classes

In these classes, *each gene, gift, talent and secret tells you which ability it uses*. There is no single "casting ability" per class.

#table(
  columns: (auto, 1fr),
  table.header[Ability][Used For],
  [Strength], [Natural weapons and weapons; grapples, throws and other feats of strength.],
  [Dexterity], [Natural weapons and weapons; Armor Class and Initiative.],
  [Constitution], [Hit Points; regeneration and healing genes and gifts.],
  [Intelligence], [Most vampire Dominions; hunter traps and most Disciplines; occultist wards, poisons and counters.],
  [Wisdom], [Werewolf instinct genes; Willpower saves; hunter awareness and Sacraments; occultist psychic and grave secrets.],
  [Charisma], [Werewolf howls; vampire control gifts and the Mind and Night's Children Dominions; occultist words, lies and goads.],
)

== Alignment

Alignment is a short description of your character's morals: their attitude to rules and order (*lawful*, *neutral* or *chaotic*) and to other people (*good*, *neutral* or *evil*). It's a guide for roleplaying, not a rule that binds you, and it can change over time.

#table(
  columns: (auto, 1fr),
  table.header[Alignment][What It Means],
  ..character-data.alignments.map(a => ([*#a.name*], md(a.text))).flatten(),
)

#lore(title: "The Night Tests Everyone")[
  In Twilight Interview, alignment is under pressure. A good vampire still has to feed. A lawful hunter learns that the law protects the old families. A werewolf can't always choose who gets hurt. Pick the alignment your character *believes* in, and let the story test it.
]

== What You Get at 1st Level

#feature[Hit Points][The maximum of your class's Hit Point Die + your Constitution modifier. At each later level, add one roll of your Hit Point Die (or its average rounded up) + your Constitution modifier. Vampires heal differently from everyone else (see Bloodbound Rest).]

#feature[Proficiency Bonus][+2. It rises with your level, as shown in your class table.]

#feature[Saving Throws][Proficiency in the two saving throws your class lists.]

#feature[Skills][The skills your class lets you choose, plus your background's two skills. Humans gain one more (Skillful). If a skill comes from two places, choose another.]

#feature[Tools][Your background's tool, plus any your class or choice node grants.]

#feature[Feats][Your background's Origin feat. Humans gain one more (Versatile).]

#feature[Equipment][Your class's starting equipment (option A) or its gold (option B), plus your background's equipment or 50 GP.]

#feature[Languages][Common, plus two other languages your DM allows.]

#feature[Class Features][All your class's 1st-level features, and your starting gene, gift or talent points, or your first two secrets.]

== Skills

A skill is a specific use of an ability. When you make an ability check with a skill you're proficient in, add your Proficiency Bonus.

#table(
  columns: (auto, auto, 1fr),
  table.header[Skill][Ability][Used For],
  ..character-data.skills.map(k => (k.name, k.ability, md(k.text))).flatten(),
)

== Actions on Your Turn

On your turn you can move and take one action. You can also take one Bonus Action if a feature gives you one to use, and you can take one Reaction per round, even on other creatures' turns.

#for t in character-data.action_types [#feature(t.name, md(t.text))]

The actions everyone can take:

#table(
  columns: (auto, 1fr),
  table.header[Action][What It Does],
  ..character-data.actions.map(a => ([*#a.name*], md(a.text))).flatten(),
)

Every werewolf and vampire starts with at least one Bonus Action ability and one Reaction ability, the hunter's whole fighting style is built on reactions, and the occultist turns other creatures' rolls with its Exploit. Genes, gifts, talents and secrets are sorted by the kind of action they use, so you can find options for each part of your turn.

== Natural Weapons

Werewolves and vampires fight mostly with their own bodies. They have two natural weapons, the *Claw* (Slashing) and the *Bite* (Piercing). Both use your choice of Strength or Dexterity for the attack and damage rolls, and you are proficient with them. Their damage dice are set by your class level, not by your picks: no gene or gift makes them bigger.

One of the two is your *strong* natural weapon and the other is your *weak* one; your class and form decide which. The weak weapon still matters: many abilities trigger only on a Bite, or only on a Claw.

== Elements of the Night

Each class owns part of the night's damage. Knowing who brings what helps a party cover each other's gaps, and tells you what to fear from your enemies.

#table(
  columns: (auto, 1fr),
  table.header[Class][Damage It Dominates],
  [Werewolf], [Bludgeoning, Piercing and Slashing (fangs and claws); *Thunder* (howls and roars)],
  [Vampire], [*Fire*, *Cold* and *Necrotic* (Dominions); Psychic and Force (the Mind); Poison (Mist)],
  [Hunter], [*Lightning* (galvanic contraptions); Radiant (holy water and sunlight); any element through *alchemy*],
  [Occultist], [None of its own (psychic secrets deal a little Psychic). Occultists win with knowledge: debuffs, buffs and the right moment],
)

== Willpower Saves

A *Willpower save* is a Wisdom saving throw made to keep control of yourself: to resist a werewolf's Frenzy or a vampire's Thirst. Anything that helps Wisdom saving throws helps Willpower saves.

== Bloodied

A creature is *Bloodied* while it has half its Hit Points or fewer. Several features in this book care about it.

== Sunlight

*Direct sunlight* means the light of the sun under an open sky, or through a window or doorway. Overcast daylight counts; moonlight, firelight and twilight don't. Some hunter Arts and traps create light that *counts as sunlight*. Each vampire lineage reacts to sunlight differently (see Chapter II).

== Silver

A silver weapon costs 100 GP more than an ordinary one, and silver ammunition costs 10 GP more per piece. Werewolves fear silver: see *Silver Bane* in the Werewolf class.

== The Full Moon

The full moon rises for three nights each month: the night of the full moon, and the nights before and after. The DM tracks the moon. Under a full moon:

- Werewolves can *Shapeshift any number of times*.
- Werewolves regain *1 extra stamina* each turn.
- Werewolves have *Disadvantage on Willpower saves* to resist entering a Frenzy.

#column-art("spot-moon", width: 55%, height: 1.8in)

== Picks and Choice Nodes

#feature[Points][Werewolves buy *genes*, vampires buy *gifts* and hunters buy *talents* with points they gain as they level (see their class tables). Each pick costs the points shown. A pick with several *ranks* can be bought again to make it stronger; each rank costs the pick's cost again, and some ranks require a minimum level.]

#feature[Secrets][Occultists don't use points. They learn a *secret* at most levels (see the Secrets column of their class table), and secrets have no ranks.]

#feature[Types and Tags][Every gene, gift and talent is a *Passive*, an *Action*, a *Bonus Action* or a *Reaction*; every occultist secret is a *Passive*, an *Action*, a *Bonus Action* or an *Exploit effect*. The catalogs are sorted that way. Tags (such as _bite_, _howl_ or _trap_) show what a pick works with.]

#feature[Requirements][Some picks require a level or another pick. You must meet the requirement when you take it.]

#feature[Retraining][Whenever you gain a level, you can replace one pick with another you qualify for.]

#feature[Choice Nodes][At 3rd, 11th and 17th level, each class chooses one option from a choice node. Choice nodes decide the main way your character plays; picks customize it. Choice-node options are stronger than ordinary picks and can't be bought or retrained.]
