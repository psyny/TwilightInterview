// Twilight Interview: Player's Book (races and classes).
// Build with: python tools/build.py players

#import "/theme/theme.typ": *

#show: book.with(title: "Twilight Interview: Player's Book")

#cover(
  title: [Twilight \ Interview],
  subtitle: "The Player's Book",
  tagline: "Races · Classes · The Blood",
  art-id: "cover-players",
)

#include "chapters/00-front.typ"
#include "chapters/01-intro.typ"
#include "chapters/02-rules.typ"
#include "chapters/03-races.typ"
#include "chapters/04-backgrounds.typ"
#include "chapters/05-werewolf.typ"
#include "chapters/06-vampire.typ"
#include "chapters/07-hunter.typ"
#include "chapters/08-occultist.typ"
#include "chapters/09-reference.typ"
