#import "/theme/theme.typ": *
#import "../data.typ": *

#chapter(
  number: "Chapter II",
  title: "Races",
  art-id: "opener-races",
  quote: [There are two kinds of people at this party, my dear. Those with a heartbeat, and those listening to it.],
  quote-by: "A Highblood host",
)

#let race-block(id, art-id, extra: none) = {
  let r = races-by-id.at(id)
  [== #r.name]
  column-art(art-id, height: 2.28in)
  block(below: 0.6em, text(style: "italic", size: 10.5pt, fill: c.wine, r.tagline))
  if "inspiration" in r {
    if web { par[#strong[Roots:] #r.inspiration] } else {
      block(below: 0.6em, text(size: 8.5pt, fill: c.ink-soft)[#text(font: f-head, size: 7pt, weight: 700, "ROOTS")~ #r.inspiration])
    }
  }
  if extra != none { extra }
  let facts = ()
  facts.push([*Creature Type:* #r.type])
  if "size" in r { facts.push([*Size:* #r.size]) }
  if "speed" in r { facts.push([*Speed:* #r.speed feet]) }
  if "shared" in r { facts.push([*Plus:* Vampiric Nature]) }
  facts.push([*Classes:* #r.classes.map(k => upper(k.first()) + k.slice(1)).join(", ")])
  block(fill: c.tint, inset: 6pt, width: 100%, below: 0.8em, {
    set text(size: 8.8pt)
    set par(spacing: 0.35em, justify: false)
    facts.join(linebreak())
  })
  race-traits(r)
}

A character's race is what they are: alive and human, one of the many kinds of vampire, or something caught between. *No race grants ability score increases.* Races differ in traits, and the vampire lineages carry great strengths balanced by great weaknesses.

Werewolves are not a race. By day a werewolf is simply a human, and the wolf is their class.

#race-block("human", "race-human")

Humans in Twilight Interview are the people the night feeds on, and the people who fight back. Werewolves are born human, and every hunter worth their silver started as a frightened human with a lantern.

== Vampire Lineages

Every vampire was once human. What they became depends on the blood that turned them. Scholars of the night sort them into lineages, each with its own gifts and curses. All vampire lineages share *Vampiric Nature*:

#note(title: race-data.shared.vampiric-nature.name)[#md(race-data.shared.vampiric-nature.text)]

#lore(title: "Which Lineage?")[
  The lineage is what you are; the Vampire class is what you do with it. A Glimmerborn and an Ashen can learn the same gifts, but only one of them can walk to the market at noon, and only one of them can speak into your mind.
]

#race-block("glimmerborn", "race-glimmerborn")
#race-block("ashen", "race-ashen")
#race-block("gravekin", "race-gravekin")
#race-block("highblood", "race-highblood")

#race-block("dhampir", "race-dhampir")

Dhampirs are born when a vampire's curse reaches a child before birth. They age, breathe and bleed, but they feel the dead the way others feel the cold. Most become hunters or occultists, because the night has already chosen them, and some are hunted by both sides.
