#import "/theme/theme.typ": *
#import "../data.typ": *

#let accent = accents.occultist

#chapter(
  number: "Chapter VII",
  title: "Occultist",
  art-id: "opener-occultist",
  accent: accent,
  quote: [We have watched them for six hundred years. We know what they fear, what they love and what they lie about. Not one of them has ever thought to fear us.],
  quote-by: "A keeper of the Velum",
  intro: [Occultists are the *knowers* of the night: scholars, spies, thieves and mediums who have read the files that drove other readers mad. They can't outfight a werewolf or outburn a vampire, and they don't try. An occultist *watches*, builds up *analysis*, and spends it at the exact moment a roll is made, turning a monster's sure strike into a stumble and an ally's desperate save into a miracle. They are the support, the saboteurs and the manipulators of the night, and every one of them is a little paranoid. They have reason to be.],
)

#class-table(occultist, accent: accent)

== Those Who Know

An occultist is a mortal who knows too much. They have no curse, no fangs and no holy fire, only a memory full of old accounts, a notebook full of names and the habit of watching people a moment longer than is polite. They know that a Highblood can't cross a chalked threshold, that wolfsbane stops the change, that a vampire's heart stutters when it's frightened, and that the dead will answer if you ask in the right way.

Knowledge is a weapon, but only at the right moment. An occultist fights by waiting for it: the instant a monster rolls to strike, to resist or to cast, the occultist is already there with the one fact that turns it.

#class-facts(occultist, races-by-id, accent: accent)

#column-art("class-occultist", height: 2.57in)

=== Paths into the Dark

Most occultists were trained by someone, and most of them still answer to someone.

#feature[The Velum][The oldest of the hidden orders. Its keepers have watched vampires and werewolves for centuries from chapter houses disguised as libraries, auction houses and shipping firms, and they write down everything. The Velum's rule is to watch and never interfere. Its field agents, the *correspondents*, break that rule every night, and the order pretends not to know.]

#feature[Mediums][Spiritualist parlors are full of frauds with hidden bells and cheesecloth ghosts. A few of them aren't frauds. The real ones learn quickly that the dead are not always the worst thing that answers.]

#feature[Relic Thieves][Collectors pay fortunes for a vampire's letters or a werewolf's silver chain, and someone has to steal them. Relic thieves break into houses whose owners don't sleep, and the good ones come back out.]

#feature[Day-Agents][Every old vampire house needs a living steward who can sign papers at noon. Some day-agents are loyal; some are spies; all of them know their masters' weaknesses better than anyone alive.]

#feature[Wolf-Kin][Werewolf families have children who never change. They grow up keeping the pack's secrets, nursing its wounds and talking the beast down on bad nights.]

#feature[Interviewers][Journalists and writers who sit across a table from a monster with a notebook open. Everyone wants to tell their story. Even them. Especially them.]

#lore(title: "From the Charter of the Velum")[
  We were founded by a copyist who sat seven nights in a plague-house, writing down the confession of a thing that did not breathe. We keep that manuscript still. We call it the First Interview.

  Watch. Write. Do not interfere. And when you must interfere, let no one ever know it was the Velum.

  Twice in our history we have learned that one of our elders had been dead for years before anyone noticed. Check your colleagues. Check your mirrors. Check this page; it may not say what it said yesterday.
]

== Occultist Features

=== Level 1: Expertise

You gain Expertise in two of your skill proficiencies of your choice.

=== Level 1: Occult Cipher

You know the cipher and the hidden signs used by the secret orders, cults and thieves of the night. You can hide a message in an ordinary letter, a chalk mark or a carving; only a creature that knows the cipher notices it.

=== Level 1: Analysis

Your resource is *analysis*: what you have worked out about the fight in front of you. You have *analysis points*, up to a maximum of #occultist.analysis.maximum.

#feature[Gain and Spend][Some features and secrets *gain* you analysis points (shown as *+1 AP*); others *spend* them (shown as *1 AP*, *2 AP* and so on). You can't spend points you don't have, and points you would gain above the maximum are lost.]

#feature[Forethought][When you roll Initiative, your analysis points become equal to your Forethought (see the table).]

#feature[Fading][When a combat ends, your analysis points drop to 0. Outside combat, they also drop to 0 when 10 minutes pass without you gaining one.]

=== Level 1: The Subject

Many of your features and secrets work on your *Subject*: the creature you are studying. You mark a creature as your Subject with Scrutinize, and with some secrets. You can have only one Subject at a time; marking a new one ends the old mark. The mark lasts until you finish a Long Rest, and it needs no Concentration.

=== Level 1: Scrutinize

As a Bonus Action, you study a creature you can see within 60 feet and mark it as your Subject.

=== Level 1: Exploit

You know how to turn a moment. When a creature other than you, that you can see within 60 feet, makes an *attack roll* or a *saving throw* that is part of, or caused by, an action, a Bonus Action or a Reaction, you can take a Reaction to *Exploit* it. Rolls caused by movement, or made at the start or end of a turn, can't be Exploited. You Exploit after the d20 is rolled but before the DM says whether the roll succeeds.

#feature[Initiative][You can also Exploit the *Initiative roll* of any creature you can see within 60 feet, ally or enemy, when combat begins. Your analysis points are set to your Forethought before you do, and your Reaction comes back at the start of your first turn, as usual. An Exploit effect that makes a roll succeed or fail does nothing to an Initiative roll; effects that change the number work normally.]

#feature[Not Ability Checks][Apart from Initiative, Exploit never works on ability checks: no skill checks, tool checks or other checks.]

When you Exploit, choose one *Exploit effect* you know and pay its cost. Exploiting a creature doesn't mark it as your Subject.

#feature[Subvert][You know this Exploit effect. Roll your Subvert die (see the table) and add the number to the roll or subtract it from the roll. You *gain 1 analysis point*.]

#feature[Other Exploit Effects][You learn more Exploit effects from your choice nodes and from secrets. Each one replaces Subvert: you don't also roll the Subvert die or gain its analysis point, unless the effect says so.]

#lore(title: "Playing an Occultist")[
  You are not fast and you don't need to be. Mark your Subject, Subvert every roll you can, and let the points pile up while the others trade blows. Then wait for the roll that matters, the vampire's great spell, the wolf's lunge at your friend's throat, and spend everything on it. A good occultist is never in a hurry, and never surprised.
]

=== Level 1: Secrets

You know secrets, the hidden knowledge of the night (see "Secrets" below). You know two secrets of your choice, and you learn more at higher levels, as shown in the Secrets column of the table. Secrets have no point cost.

#feature[Choosing Secrets][You can choose any secret whose requirements you meet. Whenever you gain an occultist level, you can replace one secret you know with another.]

#feature[Secret DC][When a secret calls for a saving throw, the DC is 8 + your Proficiency Bonus + the modifier of the ability shown on the secret. Secrets aren't magic and can't be dispelled, except *psychic* secrets.]

#feature[Kinds of Secret][Each secret is a *Passive*, an *Action*, a *Bonus Action* or an *Exploit effect*. You use an Exploit effect when you Exploit, in place of Subvert.]

#note(title: "Secrets and Monsters")[Many secrets name vampires, werewolves or hunters, or one of their features: blood, stamina, a Frenzy, a Watch Shot. They work on player characters and monsters alike. When a monster doesn't have the feature a secret names, use the alternative the secret gives; if it gives none, the DM uses the monster's closest equivalent, or the secret has no effect on it.]

=== Level 2: Field Notes

You prepare. If you spend at least 10 minutes studying a creature or the traces it left (its lair, its victims, its letters, a witness), you can mark it as your Subject even if it isn't present. When you roll Initiative and that Subject is in the fight, you gain 1 analysis point after Forethought sets your points.

=== Level 3: Choice Node

You choose one option from *The Method* (see "Choice Nodes" below). It teaches you a new Exploit effect and decides how you work.

=== Level 3: Case File

When you mark a creature as your Subject, you learn what it is (human, vampire and its lineage, werewolf, dhampir, Undead or something else), and which of its saving throws has the lowest bonus.

=== Level 4: Ability Score Improvement

You gain the Ability Score Improvement feat or another feat of your choice for which you qualify. You gain this feature again at occultist levels 8, 12 and 16.

=== Level 5: Cold Read

When you Scrutinize your Subject, you also learn one of these facts about it, your choice: its current Hit Points; its damage Resistances, Immunities and Vulnerabilities; or its most dangerous ability (the DM describes it in a few words).

=== Level 6: Expertise

You gain Expertise in two more of your skill proficiencies of your choice.

=== Level 7: Paranoia

You can't be Surprised. You have Advantage on Wisdom (Insight) checks to tell whether someone is lying, and on saving throws to avoid or end the Charmed condition.

=== Level 9: The Archive

Once per Long Rest, you can spend 1 hour with your notes and your correspondence to ask about a creature, place or object of the night that you have seen or studied. You ask the DM up to three questions, and the DM answers truthfully, though perhaps not completely.

=== Level 10: Unremarkable

Nobody remembers seeing you. The first time in a combat that a creature targets you with an attack roll, a spell or a power, it must succeed on a Wisdom saving throw against your secret DC (Charisma) or choose a new target, if it has one in range. If it has none, the attack or power is wasted.

=== Level 11: Choice Node

You choose one option from *The Long Game*.

=== Level 13: Clear Sight

You know when a creature you can see within 30 feet is disguised, shapechanged, possessed or Charmed, and you can see Invisible creatures within 10 feet of you.

=== Level 14: Cold Analysis

Once per round, when a creature fails a D20 Test that you Exploited, you gain 1 analysis point.

=== Level 15: Fortress of Reason

You gain proficiency in Intelligence and Charisma saving throws.

=== Level 17: Choice Node

You choose one option from *The Final Secret*.

=== Level 18: Nothing Escapes You

Your Subject can't hide from you or be Invisible to you, you know where it is while it is within 1 mile of you, and you can Exploit its rolls even when you can't see it.

=== Level 19: Epic Boon

You gain an Epic Boon feat or another feat of your choice for which you qualify.

=== Level 20: The Last Secret

Once per round, you can use a secret or an Exploit effect for 1 analysis point less (minimum 0).

== Choice Nodes

Choice nodes decide *how* your occultist works; secrets decide *what* they know. Each node teaches you an Exploit effect, your signature move. You choose one option from each node, at 3rd, 11th and 17th level. Choice-node options can't be learned as secrets or retrained.

#for n in occultist.nodes { node-box(n, accent: accent) }

#block(breakable: false)[
  === A Touch of Madness

  Nobody reads the files and stays quite the same. Choose or roll your occultist's paranoia. It has no rules effect; it's who you are now.

  #table(
    columns: (auto, 1fr),
    table.header[d8][Paranoia],
    ..occultist.paranoias.enumerate().map(((i, p)) => (str(i + 1), md(p))).flatten(),
  )
]

#column-art("spot-archive", width: 55%, height: 1.8in)

== Secrets

Secrets are what the old files say: how to poison a vampire's meal, wake a wolf or put it to sleep, read a mind, drive out a ghost. Most of them are about one kind of creature; a few are the general craft of the spy and the thief. A secret's badges show the ability it uses and the analysis points it spends (*AP*) or gains (*+AP*).

#secret-catalog(occultist, secret-names)

#lore(title: "The Locked Room")[
  Every chapter house of the Velum has a room that no one enters alone. The files in it are true, and that is the problem. Correspondents who read them come out knowing exactly how a werewolf's heart is shaped, and they can never again shake hands without counting the fingers.
]
