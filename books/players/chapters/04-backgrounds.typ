#import "/theme/theme.typ": *
#import "../data.typ": *

#chapter(
  number: "Chapter III",
  title: "Backgrounds",
  art-id: "opener-backgrounds",
  quote: [Everyone who hunts the night was someone first. Ask them who, and watch their face.],
  quote-by: "A vigil priest",
)

== Who You Were

Your background is the life you led before the night found you, or before you found it. In Twilight Interview, *characters can only choose the backgrounds in this chapter*. They work like the backgrounds of the core rules:

#feature[Ability Scores][Increase one of the three listed abilities by 2 and another by 1, or increase all three by 1. None can go above 20.]

#feature[Feat][You gain the listed Origin feat.]

#feature[Skills and Tool][You gain proficiency in the two listed skills and the listed tool.]

#feature[Equipment][Take the listed equipment, or 50 GP to spend instead.]

#note(title: "Vampires and Backgrounds")[A vampire's background is the life they had before they were turned. It may have been decades or centuries ago. The skills remain; the world they learned them in may be gone.]

#for b in background-data.backgrounds {
  block(breakable: false, above: 1.1em, below: 0.6em, {
    heading(level: 3, b.name)
    par(emph(md(b.text)))
    block(fill: c.tint, inset: 6pt, width: 100%, {
      set text(size: 8.8pt)
      set par(spacing: 0.35em, justify: false)
      [*Ability Scores:* #b.abilities.join(", ") \
      *Feat:* #b.feat \
      *Skills:* #b.skills.join(" and ") \
      *Tool:* #b.tool \
      *Equipment:* #b.equipment]
    })
  })
}
