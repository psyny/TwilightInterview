// Rules data for the player's book, loaded from /data.
#let werewolf = yaml("/data/werewolf.yaml")
#let vampire = yaml("/data/vampire.yaml")
#let hunter = yaml("/data/hunter.yaml")
#let occultist = yaml("/data/occultist.yaml")
#let race-data = yaml("/data/races.yaml")
#let background-data = yaml("/data/backgrounds.yaml")
#let character-data = yaml("/data/character.yaml")

#let races-by-id = {
  let d = (:)
  for r in race-data.races { d.insert(r.id, r) }
  d
}

// id -> display name, used for prerequisites.
// Includes choice-node options, so picks can require them.
#let names-of(cls, items) = {
  let d = (:)
  for i in items { d.insert(i.id, i.name) }
  for n in cls.nodes { for o in n.options { d.insert(o.id, o.name) } }
  d
}
#let gene-names = names-of(werewolf, werewolf.genes)
#let gift-names = {
  let d = names-of(vampire, vampire.gifts)
  for dom in vampire.dominions {
    d.insert(dom.id, dom.name)
    for x in dom.at("gifts", default: ()) + dom.spells { d.insert(x.id, x.name) }
  }
  d
}
#let talent-names = {
  let d = names-of(hunter, hunter.talents)
  for dis in hunter.disciplines {
    d.insert(dis.id, dis.name)
    for x in dis.at("talents", default: ()) + dis.arts { d.insert(x.id, x.name) }
  }
  d
}
#let secret-names = names-of(occultist, occultist.secrets)
