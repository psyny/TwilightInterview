#import "/theme/theme.typ": *

// Front-matter text, shared by the PDF pages and the Markdown copy (web mode).
#let version-line = [Playtest draft, version 0.3. Every number in this book is open to change.]

#let about-text = [
  This is an unofficial, fan-made setting book for the 2024 edition of the fifth edition rules. It is not
  published, endorsed or approved by Wizards of the Coast.

  The setting draws on the mood and themes of modern and classic vampire fiction and folklore. All names,
  characters, places and text in this book are original.
]

#let legal-text = [
  This work includes material from the System Reference Document 5.2 ("SRD 5.2") by Wizards of the Coast
  LLC, available at https://www.dndbeyond.com/srd. The SRD 5.2 is licensed under the Creative Commons
  Attribution 4.0 International License, available at https://creativecommons.org/licenses/by/4.0/legalcode.

  Fonts: Cinzel, Cinzel Decorative and EB Garamond, under the SIL Open Font License.
]

#if web {
  heading(level: 1, [Twilight Interview: The Player's Book])
  par(emph(version-line))
  heading(level: 2, [About This Book])
  about-text
  heading(level: 2, [Legal])
  legal-text
} else {
  // Credits and legal page.
  page(columns: 1, header: none, footer: none, {
    set text(size: 9pt, fill: c.ink-soft)
    set par(justify: false)
    v(1fr)
    align(center, {
      text(font: f-title, size: 22pt, weight: 900, fill: c.blood, features: plain-glyphs)[Twilight Interview]
      linebreak()
      text(font: f-head, size: 10pt, tracking: 0.2em)[THE PLAYER'S BOOK]
      v(0.1in)
      box(width: 2.5in, ornament())
      v(0.1in)
      text(style: "italic", version-line)
    })
    v(0.4in)
    grid(columns: (1fr, 1fr), gutter: 0.4in,
      [
        #text(font: f-head, weight: 700, fill: c.blood)[ABOUT THIS BOOK] \
        #about-text
      ],
      [
        #text(font: f-head, weight: 700, fill: c.blood)[LEGAL] \
        #legal-text
      ],
    )
    v(1fr)
  })

  // Table of contents.
  page(columns: 1, {
    v(0.3in)
    align(center, text(font: f-title, size: 26pt, weight: 900, fill: c.blood, features: plain-glyphs)[Contents])
    align(center, box(width: 2.5in, ornament()))
    v(0.2in)
    outline(title: none, depth: 2, indent: 1.2em)
  })
}
