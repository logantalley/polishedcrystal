# KEP audit: what pokeyellow already took from KEP

Short note. The species/forms overlap between the Kanto Expansion Pak (KEP)
and Polished Crystal (PC) is in `docs/yellow/kep_overlap.md` (written from the
kep-hack repo itself); this file only covers what pokeyellow imported.

## What pokeyellow imported (`make KEP=1`)

Sources: pokeyellow `docs/proposals.md` §1, `tools/kep_import.py`,
`constants/kep_move_constants.asm`, `data/kep/`, `tests/test_kep.py`, README
credits, and its git log (#15 types, #16 build fix, #37 moves, #39 credits).

- **Types:** Steel (`$09`), Dark (`$1B`), Fairy (`$1C`) with KEP's type chart.
  PC already has all three (and its own chart), so this is **free**.
- **Moves:** 22 new moves (below). No species, pics, wild or trainer data were
  imported: the proposal lists species as the next step, never done.
- **Credits** (pokeyellow README): KEP reuse needs credit to the hack and the
  people behind the reused content; sprites need direct credit to their
  artists. Keep that rule if KEP sprites or data come into this port.

## KEP's 22 moves vs PC

| KEP move | In PC? | PC constant / note |
|---|---|---|
| Fairy Wind | no | Fairy is covered by Disarming Voice, Draining Kiss, Dazzling Gleam, Moonblast, Play Rough |
| Draining Kiss | yes | `DRAINING_KISS` |
| Metal Sound | no | |
| Magnet Bomb | no | `FLASH_CANNON`/`GYRO_BALL`/`IRON_HEAD` cover Steel |
| Iron Defense | no | |
| Dazzling Gleam | yes | `DAZZLINGLEAM` |
| Night Slash | yes | `NIGHT_SLASH` |
| Feint Attack | yes | `FEINT_ATTACK` |
| Iron Head | yes | `IRON_HEAD` |
| Brutal Swing | no | |
| Charm | yes | `CHARM` |
| Sweet Kiss | yes | `SWEET_KISS` |
| Bullet Punch | yes | `BULLET_PUNCH` |
| Mirror Shot | no | |
| Smart Strike | no | |
| Fake Tears | no | |
| False Surrender | no | Gen 8 move |
| Kowtow Cleave | no | Kingambit's move |
| Disarming Voice | yes | `DISARM_VOICE` |
| Nasty Plot | yes | `NASTY_PLOT` |
| Uppercut | no | KEP-only move |
| Powder Snow | no | `ICY_WIND`/`ICE_SHARD` cover the early-Ice niche |

**10 of 22** KEP moves already exist in PC; all three KEP types do. The other
12 are not needed: PC's move list is full (`NUM_ATTACKS` uses the 1-byte move
id space up to `STRUGGLE`), so adding moves means replacing PC moves. Porting
any of them would cost an effect (most reuse existing effects), animation and
learnset edits per move; not recommended for this port.

## Species

See `docs/yellow/kep_overlap.md`. In short, PC already has many of the
cross-generation relatives KEP adds (e.g. Crobat, Bellossom, Politoed,
Slowking, Steelix, Scizor, Kingdra, Porygon2/Porygon-Z, Magnezone,
Electivire, Magmortar, Rhyperior, Tangrowth, Lickilicky, Sylveon, Kleavor,
Sirfetch'd, Mr. Rime, Annihilape, Wyrdeer) and Alolan, Galarian, Hisuian and
Paldean forms of Kanto species (`constants/pokemon_constants.asm`), so a
KEP-flavoured wild or trainer table can use them with no engine work.
`utils/yellow/species_map.json` maps Yellow's 151 to PC as plain species; any
KEP-style additions will be a separate, optional table built from the overlap
doc.
