// Twilight Interview: shared book theme.
// Classic fifth-edition book layout (parchment, two columns, run-in feature names)
// crossed with gothic vampire horror (night openers, crimson and gold, Cinzel capitals).

// ---------- Palette & fonts ----------
#let c = (
  parchment: rgb("#f1e6cc"),
  tint: rgb("#e2cfa6").transparentize(45%),
  ink: rgb("#22180f"),
  ink-soft: rgb("#4a3a2c"),
  blood: rgb("#8a1218"),
  wine: rgb("#4e0b12"),
  gold: rgb("#a9832f"),
  gold-pale: rgb("#d6ba78"),
  night: rgb("#14121b"),
  moon: rgb("#dfe1ea"),
)

// Accent per class, used for class headers and tables.
#let accents = (
  werewolf: rgb("#7a5a1e"),
  vampire: rgb("#8a1218"),
  hunter: rgb("#2f4a46"),
  occultist: rgb("#4a3560"),
)

#let f-title = "Cinzel Decorative"
#let f-head = "Cinzel"
#let f-body = "EB Garamond"
// Cinzel Decorative joins some letter pairs (like TH); turn that off for display text.
#let plain-glyphs = (liga: 0, clig: 0, dlig: 0, hlig: 0, calt: 0)

// ---------- Art ----------
// Text-only export: build.py compiles with `--input target=web` to make the Markdown copy of a book
// (for AI tools). Components then emit plain headings, paragraphs and tables, and no art.
#let web = sys.inputs.at("target", default: "pdf") == "web"

#let art-map = json("/build/art.json")
#let art(id, ..args) = if web { none } else { image(art-map.at(id), ..args) }
#let has-art(id) = not art-map.at(id).contains("/placeholders/")

// ---------- Small helpers ----------
#let md(s) = eval(str(s), mode: "markup")
#let ordinal(n) = {
  let n = int(n)
  let suffix = if calc.rem(n, 100) in (11, 12, 13) { "th" } else if calc.rem(n, 10) == 1 { "st" } else if calc.rem(n, 10) == 2 { "nd" } else if calc.rem(n, 10) == 3 { "rd" } else { "th" }
  str(n) + suffix
}
#let roman(n) = ("I", "II", "III", "IV", "V").at(n - 1)

#let ornament(color: c.gold, width: 100%) = if web { none } else {
  set align(center)
  box(width: width, height: 8pt, {
    place(horizon + left, line(length: 100%, stroke: 0.5pt + color))
    place(horizon + center, box(fill: c.parchment.transparentize(100%), rotate(45deg, rect(width: 5pt, height: 5pt, fill: color))))
    place(horizon + center, dx: -9pt, circle(radius: 1.4pt, fill: color))
    place(horizon + center, dx: 9pt, circle(radius: 1.4pt, fill: color))
  })
}

// ---------- Book setup ----------
#let book(title: "", body) = if web {
  set document(title: title)
  body
} else {
  set document(title: title)
  set page(
    paper: "us-letter",
    columns: 2,
    margin: (top: 0.7in, bottom: 0.85in, inside: 0.75in, outside: 0.6in),
    background: image("/assets/textures/parchment.jpg", width: 100%, height: 100%),
    header: context {
      // Thin crimson rule with a gold diamond on the outer edge.
      let odd = calc.odd(here().page())
      set align(if odd { right } else { left })
      v(0.25in)
      box(width: 100%, {
        line(length: 100%, stroke: 0.6pt + c.blood)
        place(if odd { right } else { left } + horizon, dy: 0pt, rotate(45deg, rect(width: 5pt, height: 5pt, fill: c.gold)))
      })
    },
    footer: context {
      let p = here().page()
      let chapters = query(heading.where(level: 1)).filter(h => h.location().page() <= p)
      let name = if chapters.len() > 0 { chapters.last().body } else { [] }
      let odd = calc.odd(p)
      set text(font: f-head, size: 7pt, fill: c.ink-soft, tracking: 0.08em)
      grid(
        columns: (1fr, auto, 1fr),
        align: (left + horizon, center + horizon, right + horizon),
        if odd { [] } else { upper(name) },
        box(inset: (x: 6pt), {
          box(rotate(45deg, rect(width: 4pt, height: 4pt, fill: c.blood)))
          h(5pt)
          text(size: 9pt, fill: c.blood, weight: 700, str(p))
          h(5pt)
          box(rotate(45deg, rect(width: 4pt, height: 4pt, fill: c.blood)))
        }),
        if odd { upper(name) } else { [] },
      )
    },
  )
  set columns(gutter: 0.3in)
  set text(font: f-body, size: 10pt, fill: c.ink, lang: "en", hyphenate: true, number-type: "old-style")
  set par(justify: true, leading: 0.5em, spacing: 0.72em, first-line-indent: 0pt)
  set list(indent: 0.6em, body-indent: 0.4em, marker: text(fill: c.blood, size: 0.8em, sym.diamond.filled))
  set enum(indent: 0.6em)
  set strong(delta: 300)

  // Level 1 headings only appear inside chapter openers (styled there).
  show heading.where(level: 1): it => it.body

  show heading.where(level: 2): it => block(above: 1.25em, below: 0.55em, sticky: true, width: 100%, {
    set text(font: f-head, size: 14.5pt, weight: 700, fill: c.blood, number-type: "lining")
    it.body
    v(-0.45em)
    line(length: 100%, stroke: 0.9pt + c.gold)
  })
  show heading.where(level: 3): it => block(above: 1.05em, below: 0.45em, sticky: true, {
    set text(font: f-head, size: 10.5pt, weight: 700, fill: c.wine, number-type: "lining")
    it.body
  })
  show heading.where(level: 4): it => block(above: 0.9em, below: 0.4em, sticky: true, {
    set text(font: f-body, size: 10.5pt, weight: 700, style: "italic", fill: c.ink)
    it.body
  })

  set table(
    stroke: none,
    inset: (x: 4pt, y: 3.2pt),
    fill: (_, y) => if y == 0 { c.wine } else if calc.even(y) { c.tint } else { none },
  )
  show table.cell.where(y: 0): set text(font: f-head, size: 7pt, weight: 700, fill: c.parchment, number-type: "lining")
  show table: set text(size: 8.6pt, number-type: "lining")
  show table: set par(justify: false)

  show outline.entry.where(level: 1): it => {
    v(0.5em)
    text(font: f-head, weight: 700, fill: c.blood, size: 10.5pt, it)
  }
  set outline.entry(fill: box(width: 1fr, repeat(text(fill: c.gold, size: 7pt)[·#h(2pt)])))

  body
}

// ---------- Cover ----------
#let cover-page(title, subtitle, tagline, art-id) = page(
  columns: 1, margin: 0pt, header: none, footer: none, background: none,
  {
    place(top + left, art(art-id, width: 100%, height: 100%, fit: "cover"))
    // Real cover art carries its own lettering; the typeset title is only for the placeholder.
    if has-art(art-id) { return }
    place(top + left, rect(width: 100%, height: 45%, fill: gradient.linear(c.night.transparentize(10%), c.night.transparentize(100%), angle: 90deg)))
    place(bottom + left, rect(width: 100%, height: 30%, fill: gradient.linear(c.night.transparentize(100%), c.night.transparentize(5%), angle: 90deg)))
    set align(center)
    v(0.9in)
    text(font: f-head, size: 11pt, fill: c.gold-pale, tracking: 0.35em, upper(tagline))
    v(0.15in)
    set par(leading: 0.25em)
    text(font: f-title, size: 54pt, weight: 900, fill: c.moon, hyphenate: false, features: plain-glyphs, title)
    v(-0.1in)
    box(width: 3.5in, ornament(color: c.gold))
    v(0.05in)
    text(font: f-head, size: 16pt, fill: c.gold-pale, tracking: 0.15em, upper(subtitle))
    place(bottom + center, dy: -0.6in, text(font: f-head, size: 8.5pt, fill: c.gold-pale, tracking: 0.25em,
      upper[A gothic setting for the fifth edition of the world's oldest roleplaying game]))
  },
)

#let cover(title: "", subtitle: "", tagline: "", art-id: "") = if web { none } else { cover-page(title, subtitle, tagline, art-id) }

// ---------- Chapter opener ----------
// A full night page: art on top, then the chapter title, an epigraph and an optional intro.
#let chapter(number: "", title: "", art-id: "", quote: none, quote-by: none, accent: c.blood, intro: none) = if web {
  heading(level: 1, title)
  if number != "" { par(emph(number)) }
  if quote != none { par(emph[#quote#if quote-by != none [ (#quote-by)]]) }
  if intro != none { par(intro) }
} else {
  page(columns: 1, margin: 0pt, header: none, footer: none,
    background: image("/assets/textures/night.jpg", width: 100%, height: 100%),
    {
      box(width: 100%, height: 6in, clip: true, {
        art(art-id, width: 100%, height: 6in, fit: "cover")
        place(bottom + left, rect(width: 100%, height: 2in, fill: gradient.linear(c.night.transparentize(100%), c.night, angle: 90deg)))
      })
      set align(center)
      v(0.05in)
      text(font: f-head, size: 10pt, fill: c.gold-pale, tracking: 0.4em, upper(number))
      v(0.05in)
      text(font: f-title, size: 30pt, weight: 900, fill: c.moon, hyphenate: false, features: plain-glyphs, heading(level: 1, outlined: true, title))
      v(-0.12in)
      box(width: 3in, ornament(color: accent.lighten(25%)))
      if quote != none {
        v(0.15in)
        box(width: 5in, {
          set par(justify: false, leading: 0.6em)
          text(font: f-body, style: "italic", size: 12pt, fill: c.moon.darken(12%), quote)
          if quote-by != none {
            linebreak()
            text(font: f-head, size: 8pt, fill: c.gold-pale, tracking: 0.15em, [— #upper(quote-by)])
          }
        })
      }
      if intro != none {
        v(0.2in)
        box(width: 5.6in, {
          set align(left)
          set par(justify: true, leading: 0.6em)
          text(size: 10.5pt, fill: c.parchment.darken(8%), intro)
        })
      }
    })
}

// ---------- Text blocks ----------
// Run-in feature name, like "Rage." at the start of a paragraph.
#let feature(name, body) = if web { par[#strong[#name.] #body] } else { par[#text(weight: 700, style: "italic")[#name.] #body] }

// Lore sidebar: dark wine box with gold border. For in-world voice and flavor.
#let lore(title: none, body) = if web {
  quote(block: true, { if title != none { par(strong(title)) }; body })
} else { block(
  width: 100%, breakable: false, above: 1em, below: 1em,
  fill: c.wine, stroke: (paint: c.gold, thickness: 0.8pt), inset: 9pt, radius: 1pt,
  {
    set text(fill: c.parchment, size: 9.5pt)
    set par(leading: 0.5em)
    if title != none {
      align(center, text(font: f-head, weight: 700, size: 9.5pt, fill: c.gold-pale, tracking: 0.08em, upper(title)))
      v(-0.4em)
      ornament(color: c.gold)
    }
    emph(body)
  },
) }

// Rules note: light box with a crimson left bar. For clarifications and optional rules.
#let note(title: none, breakable: true, body) = if web {
  if title != none { par(strong(title)) }
  body
} else { block(
  width: 100%, breakable: breakable, above: 1em, below: 1em,
  fill: c.tint, stroke: (left: 2.5pt + c.blood), inset: (left: 9pt, rest: 7pt),
  {
    set text(size: 9.3pt)
    if title != none {
      text(font: f-head, weight: 700, size: 9pt, fill: c.blood, upper(title))
      v(-0.3em)
    }
    body
  },
) }

// Image that spans both columns and floats to the top or bottom of the page.
#let wide-art-paged(id, height, placement) = place(placement, scope: "parent", float: true, clearance: 12pt,
  box(stroke: 0.8pt + c.gold, inset: 3pt, art(id, width: 100%, height: height, fit: "cover")))
#let wide-art(id, height: 3in, placement: top) = if web { none } else { wide-art-paged(id, height, placement) }

// Image inside a column.
#let column-art(id, height: 2.6in, width: 100%, caption: none) = if web { none } else { block(above: 0.8em, below: 0.8em, width: 100%, {
  align(center, box(stroke: 0.8pt + c.gold, inset: 2.5pt, width: width, art(id, width: 100%, height: height, fit: "cover")))
  if caption != none {
    align(center, text(size: 8pt, style: "italic", fill: c.ink-soft, caption))
  }
}) }

// ---------- Rules data rendering ----------
#let badge(body, fill: c.blood) = box(fill: fill, inset: (x: 4pt, y: 1.6pt), radius: 1.5pt, baseline: 1pt,
  text(font: f-head, size: 6.5pt, weight: 700, fill: c.parchment, tracking: 0.05em, upper(body)))

// Class progression table spanning both columns.
#let class-table(cls, accent: c.blood) = {
  let cols = cls.progression.columns
  let feature-col = cols.position(col => col.key == "features")
  if web {
    par(strong("The " + cls.name + " table"))
    table(
      columns: cols.len(),
      table.header(..cols.map(col => col.label)),
      ..cls.progression.rows.map(row => cols.map(col => {
        let v = row.at(col.key, default: "")
        if col.key == "level" { ordinal(v) } else if col.key == "features" { v.join(", ") } else { str(v) }
      })).flatten(),
    )
  } else {
  place(top, scope: "parent", float: true, clearance: 14pt, block(width: 100%, {
    text(font: f-head, size: 10pt, weight: 700, fill: accent, upper("The " + cls.name))
    v(-0.5em)
    line(length: 100%, stroke: 0.8pt + c.gold)
    v(-0.4em)
    set table(fill: (_, y) => if y == 0 { accent.darken(25%) } else if calc.even(y) { c.tint } else { none })
    table(
      columns: cols.map(col => if col.key == "features" { 1fr } else { auto }),
      align: (x, y) => if x == feature-col { left + horizon } else { center + horizon },
      table.header(..cols.map(col => col.label)),
      ..cls.progression.rows.map(row => cols.map(col => {
        let v = row.at(col.key, default: "")
        if col.key == "level" { ordinal(v) }
        else if col.key == "features" { v.join(", ") }
        else { str(v) }
      })).flatten(),
    )
  }))
  }
}

// Quick facts box for a class (hit die, saves, proficiencies).
#let class-facts(cls, races-by-id, accent: c.blood) = if web {
  par(strong("Core " + cls.name + " Traits"))
  let rows = (
    ("Primary Ability", cls.primary),
    ("Hit Point Die", [#cls.hit_die per #cls.name level]),
    ("Saving Throws", cls.saves.join(" and ")),
    ("Skills", [Choose #cls.skills.choose: #cls.skills.from.join(", ")]),
    ("Weapons", cls.weapons.join(", ")),
    ("Armor", cls.armor.join(", ")),
  )
  if "tools" in cls { rows.push(("Tools", cls.tools.join(", "))) }
  rows.push(("Races", cls.races.map(r => races-by-id.at(r).name).join(", ")))
  if "equipment" in cls { rows.push(("Equipment", [Choose A or B: (A) #cls.equipment.a; or (B) #cls.equipment.b_gold GP])) }
  list(..rows.map(((k, v)) => [#strong(k + ":") #v]))
} else { block(
  width: 100%, breakable: false, fill: c.tint, stroke: (top: 2pt + accent, bottom: 2pt + accent), inset: 8pt, above: 0.8em, below: 1em,
  {
    set text(size: 9pt)
    set par(spacing: 0.45em, justify: false)
    align(center, text(font: f-head, size: 9.5pt, weight: 700, fill: accent, upper("Core " + cls.name + " Traits")))
    let row(k, v) = grid(columns: (1.1in, 1fr), gutter: 4pt, text(weight: 700, k), v)
    row("Primary Ability", cls.primary)
    row("Hit Point Die", [#cls.hit_die per #cls.name level])
    row("Saving Throws", cls.saves.join(" and "))
    row("Skills", [Choose #cls.skills.choose: #cls.skills.from.join(", ")])
    row("Weapons", cls.weapons.join(", "))
    row("Armor", cls.armor.join(", "))
    if "tools" in cls { row("Tools", cls.tools.join(", ")) }
    row("Races", cls.races.map(r => races-by-id.at(r).name).join(", "))
    if "equipment" in cls { row("Equipment", [Choose A or B: (A) #cls.equipment.a; or (B) #cls.equipment.b_gold GP]) }
  },
) }

// Requirement line from a `requires` dictionary.
#let requires-text(req, names) = {
  if req == none { return none }
  let parts = ()
  if "level" in req { parts.push(ordinal(req.level) + " level") }
  if "genes" in req { parts += req.genes.map(g => names.at(g)) }
  if "talents" in req { parts += req.talents.map(g => names.at(g)) }
  if "secrets" in req { parts += req.secrets.map(g => names.at(g)) }
  if "gifts" in req { parts += req.gifts.map(g => names.at(g)) }
  if "nodes" in req { parts += req.nodes.map(g => names.at(g) + " (choice node)") }
  if "any_genes" in req { parts.push(req.any_genes.map(g => names.at(g)).join(" or ")) }
  if "discipline" in req { parts.push(names.at(req.discipline.id) + " rank " + roman(req.discipline.rank)) }
  if "dominion" in req { parts.push(names.at(req.dominion.id) + " rank " + roman(req.dominion.rank)) }
  if parts.len() == 0 { none } else { parts.join(", ") }
}

// ---------- Picks (genes, gifts, talents) ----------
// Every pick has a `type` (passive / action / bonus / reaction), `tags`, a point `cost`,
// optional `requires`, and either `ranks` (genes, talents) or `text` + optional `ranks` (gifts).

#let kind-label(t) = (passive: "Passive", action: "Action", bonus: "Bonus Action", reaction: "Reaction", exploit: "Exploit Effect").at(t)

// Web: one italic line of facts under an entry heading.
#let web-meta(parts) = {
  let parts = parts.filter(p => p != none and p != "")
  if parts.len() > 0 { par(emph(parts.join(" · "))) }
}
#let web-tags(item) = {
  let tags = item.at("tags", default: ())
  if tags.len() > 0 { "Tags: " + tags.join(", ") } else { none }
}
#let points-text(cost, unit, n-ranks) = str(cost) + " " + unit + if cost > 1 { "s" } else { "" } + if n-ranks > 1 { " per rank" } else { "" }

#let pick-types = (
  (id: "passive", label: "Passive", blurb: "Always working, or triggered by something else you do."),
  (id: "action", label: "Action", blurb: "Use your action."),
  (id: "bonus", label: "Bonus Action", blurb: "Use your Bonus Action."),
  (id: "reaction", label: "Reaction", blurb: "Use your Reaction."),
)

#let tag-chip(t) = box(stroke: 0.5pt + c.gold, inset: (x: 2.5pt, y: 1.2pt), radius: 1.5pt, baseline: 1pt,
  text(font: f-head, size: 5.6pt, weight: 600, fill: c.ink-soft, tracking: 0.04em, upper(t)))

#let pick-header(item, unit, extra: none) = {
  let n-ranks = item.at("ranks", default: ()).len() + if "text" in item { 1 } else { 0 }
  block(below: 0.3em, sticky: true, {
    text(font: f-head, weight: 700, size: 9.8pt, fill: c.ink, item.name)
    h(1fr)
    if extra != none { extra; h(3pt) }
    let cost = item.cost
    badge(str(cost) + " " + unit + if cost > 1 { "s" } else { "" } + if n-ranks > 1 { " / rank" } else { "" })
  })
}

#let pick-meta(item, names, n-ranks) = {
  let meta = ()
  let req = requires-text(item.at("requires", default: none), names)
  if req != none { meta.push("Requires " + req) }
  if n-ranks > 1 { meta.push("Ranks I–" + roman(n-ranks)) }
  block(above: 0em, below: 0.35em, sticky: true, {
    set par(justify: false)
    for t in item.at("tags", default: ()) { tag-chip(t); h(2pt) }
    if meta.len() > 0 { h(2pt); text(size: 8.5pt, style: "italic", fill: c.blood, meta.join(" · ")) }
  })
}

#let rank-pars(ranks) = for (i, rank) in ranks.enumerate() {
  if ranks.len() == 1 {
    par(md(rank.text))
  } else {
    let label = "Rank " + roman(i + 1)
    if "level" in rank { label += " (" + ordinal(rank.level) + " level)" }
    if web { par[#strong(label + ".") #md(rank.text)] } else { par[#text(weight: 700, style: "italic", label + ".") #md(rank.text)] }
  }
}

// A gene or talent.
#let pick-entry(item, names, unit: "pt") = if web {
  let n = item.ranks.len()
  let req = requires-text(item.at("requires", default: none), names)
  heading(level: 4, item.name)
  web-meta((points-text(item.cost, unit, n), kind-label(item.type), web-tags(item),
    if req != none { "Requires " + req }, if n > 1 { "Ranks I–" + roman(n) }))
  rank-pars(item.ranks)
} else { block(breakable: true, above: 0.95em, below: 0.5em, {
  pick-header(item, unit)
  pick-meta(item, names, item.ranks.len())
  rank-pars(item.ranks)
}) }

// A vampire gift.
#let gift-entry(g, names) = if web {
  let ranks = if "text" in g { ((text: g.text),) } else { () }
  ranks += g.at("ranks", default: ())
  let req = requires-text(g.at("requires", default: none), names)
  heading(level: 4, g.name)
  web-meta((points-text(g.cost, "pt", ranks.len()), kind-label(g.type), if "ability" in g { "Ability: " + g.ability },
    web-tags(g), if req != none { "Requires " + req }, if ranks.len() > 1 { "Ranks I–" + roman(ranks.len()) }))
  rank-pars(ranks)
  if "power" in g and "name" in g.power {
    let p = g.power
    par[#strong(p.name + ".") (#p.action; requires #p.requires_blood blood) #md(p.text)]
  }
  if "spells" in g {
    par(strong("Dominion spells:"))
    list(..g.spells.pairs().map(((lvl, spells)) => [#ordinal(int(lvl)): #spells.join(", ")]))
  }
} else { block(breakable: true, above: 0.95em, below: 0.5em, {
  let ranks = if "text" in g { ((text: g.text),) } else { () }
  ranks += g.at("ranks", default: ())
  pick-header(g, "pt", extra: if "ability" in g { badge(g.ability, fill: c.wine) })
  pick-meta(g, names, ranks.len())
  rank-pars(ranks)
  if "power" in g and "name" in g.power {
    let p = g.power
    par[#text(weight: 700, style: "italic", p.name + ".") #text(size: 8.5pt, fill: c.blood, style: "italic")[(#p.action; requires #p.requires_blood blood)] #md(p.text)]
  }
  if "spells" in g {
    block(above: 0.4em, fill: c.tint, inset: (x: 5pt, y: 4pt), width: 100%, {
      set text(size: 8.6pt)
      set par(spacing: 0.3em, justify: false)
      text(font: f-head, size: 7pt, weight: 700, fill: c.wine, "DOMINION SPELLS")
      linebreak()
      for (lvl, spells) in g.spells {
        [#text(weight: 700, ordinal(lvl)): #emph(spells.join(", ")) \ ]
      }
    })
  }
}) }

// A whole catalog, grouped by type and sorted by name. `noun` is e.g. "Genes".
#let pick-catalog(items, names, noun, entry: pick-entry) = {
  for t in pick-types {
    let group = items.filter(i => i.type == t.id).sorted(key: i => i.name)
    if group.len() > 0 {
      heading(level: 3, t.label + " " + noun)
      par(emph(t.blurb))
      for i in group { entry(i, names) }
    }
  }
}

// Choice node: a framed set of mutually exclusive options.
#let node-box(node, accent: c.blood) = if web {
  heading(level: 3, "Choice Node (" + ordinal(node.level) + " level): " + node.name)
  par(emph(node.blurb))
  for o in node.options { par[#strong(o.name + ".") #md(o.text)] }
} else { block(
  width: 100%, breakable: false, above: 1em, below: 1em,
  stroke: (paint: accent, thickness: 1pt), inset: 8pt,
  {
    block(below: 0.5em, {
      badge("Choice Node · " + ordinal(node.level) + " level", fill: accent)
      linebreak()
      text(font: f-head, size: 11pt, weight: 700, fill: accent, node.name)
    })
    par(emph(node.blurb))
    for o in node.options {
      par[#text(font: f-head, weight: 700, size: 9pt, o.name + ".") #md(o.text)]
    }
  },
) }

// Race trait list, advantages first then drawbacks.
#let race-traits(r) = {
  let adv = r.traits.filter(t => t.kind == "advantage")
  let dis = r.traits.filter(t => t.kind == "drawback")
  for t in adv { feature(t.name, md(t.text)) }
  if dis.len() > 0 {
    if web { par(strong("Drawbacks")) } else {
      block(above: 0.8em, below: 0.5em, sticky: true, text(font: f-head, size: 8.5pt, weight: 700, fill: c.blood, tracking: 0.08em, "DRAWBACKS"))
    }
    for t in dis { feature(if web { t.name } else { text(fill: c.blood, t.name) }, md(t.text)) }
  }
}

// ---------- Spell sections (vampire Dominions, hunter Disciplines) ----------
// A section has its own ranked "key" pick (the Dominion or Discipline), section picks, and spells/Arts.
// Spells scale by rank: `scaling.values` holds one value per rank I–V ("—" below the minimum rank).

#let type-label(t) = (passive: "Passive", action: "Action", bonus: "Bonus Action", reaction: "Reaction").at(t)

#let scaling-row(sc) = if web {
  table(columns: 6, table.header([Rank], ..("I", "II", "III", "IV", "V")), sc.label, ..sc.values.map(v => str(v)))
} else { block(above: 0.35em, below: 0.2em, width: 100%, {
  set text(size: 7.8pt)
  table(
    columns: (auto,) + (1fr,) * 5,
    inset: (x: 2.5pt, y: 2pt),
    align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
    fill: (x, y) => if y == 0 { c.wine.lighten(15%) } else { c.tint },
    table.header([Rank], ..("I", "II", "III", "IV", "V")),
    text(weight: 700, sc.label), ..sc.values.map(v => str(v)),
  )
}) }

// One spell or Art. `cost-note` describes what using it costs (blood, supplies).
#let spell-entry(sp, names, cost-note: none) = if web {
  heading(level: 4, sp.name)
  web-meta((points-text(sp.cost, "pt", 1), "Rank " + roman(sp.rank) + "+", type-label(sp.type),
    if cost-note != none { cost-note(sp) }, if sp.at("concentration", default: false) { "Concentration" },
    sp.at("range", default: none), web-tags(sp)))
  par(md(sp.text))
  if "scaling" in sp { scaling-row(sp.scaling) }
} else { block(breakable: false, above: 0.95em, below: 0.5em, {
  pick-header(sp, "pt")
  let meta = ("Rank " + roman(sp.rank) + "+", type-label(sp.type))
  if cost-note != none { meta.push(cost-note(sp)) }
  if sp.at("concentration", default: false) { meta.push("Concentration") }
  if "range" in sp { meta.push(sp.range) }
  block(above: 0em, below: 0.35em, {
    set par(justify: false)
    for t in sp.at("tags", default: ()) { tag-chip(t); h(2pt) }
    h(2pt)
    text(size: 8.5pt, style: "italic", fill: c.blood, meta.join(" · "))
  })
  par(md(sp.text))
  if "scaling" in sp { scaling-row(sp.scaling) }
}) }

// The ranked key pick of a section, as a small framed box.
#let section-key(name, ranks, cost, ability, attunement, unit: "pt", accent: c.blood) = if web {
  par[#strong(name) #emph("(" + ability + "; " + str(cost) + " " + unit + "s per rank; ranks I–V at levels " + ranks.map(r => ordinal(r.level)).join(", ") + ")")]
  par[#strong("Attunement.") #md(attunement)]
} else { block(
  width: 100%, breakable: false, above: 0.6em, below: 0.8em,
  stroke: (left: 2.5pt + accent), fill: c.tint, inset: (left: 8pt, rest: 6pt),
  {
    set text(size: 9pt)
    text(font: f-head, weight: 700, size: 9.8pt, name)
    h(1fr)
    badge(ability, fill: c.wine)
    h(3pt)
    badge(str(cost) + " " + unit + "s / rank")
    linebreak()
    text(size: 8.5pt, style: "italic", fill: c.blood,
      "Ranks I–V, at levels " + ranks.map(r => ordinal(r.level)).join(", "))
    par[#text(weight: 700, style: "italic", "Attunement.") #md(attunement)]
  },
) }

#let spell-section(sec, names, key-name, rank-defs, rank-cost, spells-key, picks-key, entry, cost-note: none, accent: c.blood) = {
  heading(level: 3, sec.name)
  par(emph(md(sec.blurb)))
  section-key(key-name, rank-defs, rank-cost, sec.ability, sec.attunement, accent: accent)
  for g in sec.at(picks-key, default: ()) { entry(g, names) }
  for sp in sec.at(spells-key).sorted(key: x => (x.rank, x.name)) { spell-entry(sp, names, cost-note: cost-note) }
}

// ---------- Occultist secrets ----------
// Secrets have no point cost. They spend (`ap`) or gain (`gain`) analysis points, and are grouped by category.

#let secret-types = ("passive", "action", "bonus", "exploit")
#let secret-type-label(t) = (passive: "Passive", action: "Action", bonus: "Bonus Action", reaction: "Reaction", exploit: "Exploit Effect").at(t)

#let ap-badge(s) = {
  if "ap" in s { badge(str(s.ap) + " AP", fill: c.blood) }
  if "ap" in s and "gain" in s { h(2pt) }
  if "gain" in s { badge("+" + str(s.gain) + " AP", fill: rgb("#3e5a32")) }
}

#let secret-entry(s, names) = if web {
  let req = requires-text(s.at("requires", default: none), names)
  heading(level: 4, s.name)
  web-meta((secret-type-label(s.type), if "ap" in s { "Costs " + str(s.ap) + " AP" }, if "gain" in s { "Gains +" + str(s.gain) + " AP" },
    if "ability" in s { "Ability: " + s.ability }, web-tags(s), if req != none { "Requires " + req }))
  par(md(s.text))
} else { block(breakable: true, above: 0.95em, below: 0.5em, {
  block(below: 0.3em, sticky: true, {
    text(font: f-head, weight: 700, size: 9.8pt, fill: c.ink, s.name)
    h(1fr)
    if "ability" in s { badge(s.ability, fill: c.wine); h(3pt) }
    ap-badge(s)
  })
  let meta = (secret-type-label(s.type),)
  let req = requires-text(s.at("requires", default: none), names)
  if req != none { meta.push("Requires " + req) }
  block(above: 0em, below: 0.35em, sticky: true, {
    set par(justify: false)
    for t in s.at("tags", default: ()) { tag-chip(t); h(2pt) }
    h(2pt)
    text(size: 8.5pt, style: "italic", fill: c.blood, meta.join(" · "))
  })
  par(md(s.text))
}) }

// All secrets, one section per category, sorted by type then name.
#let secret-catalog(cls, names) = {
  for cat in cls.secret_categories {
    let group = cls.secrets.filter(x => x.category == cat.id)
      .sorted(key: x => (secret-types.position(t => t == x.type), x.name))
    heading(level: 3, cat.name)
    par(emph(md(cat.blurb)))
    for x in group { secret-entry(x, names) }
  }
}
