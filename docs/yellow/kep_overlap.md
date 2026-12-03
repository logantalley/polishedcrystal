# KEP ↔ Polished Crystal overlap

What the Kanto Expansion Pak (KEP) adds on top of pokered (species, forms, types, moves), compared with what Polished Crystal (PC) already has. It's for the Yellow-on-Crystal port (`docs/yellow/PORTING.md`, "Species"; that file links this audit as `kep_audit.md`).

- **KEP source:** https://github.com/MementoMartha/kep-hack, branch `master`, commit `77c92b487eb427aa20fc58f16f4584692032b3c6` (2026-08-08, "good job fixing that link martha"). The files were only read, never built or run.
- **KEP files read:** `constants/pokemon_constants.asm`, `constants/pokedex_constants.asm`, `constants/type_constants.asm`, `constants/move_constants.asm`, `data/types/type_matchups.asm`, `data/moves/moves.asm`, `data/pokemon/base_stats/*.asm`, `data/pokemon/evos_moves.asm`, `data/events/trades.asm`, `data/wild/`, `data/trainers/parties.asm`, `README.md`.
- **PC files read:** `constants/pokemon_constants.asm`, `constants/pokemon_data_constants.asm`, `constants/type_constants.asm`, `constants/move_constants.asm`, `data/types/type_matchups.asm`, `data/pokemon/base_stats/*.asm`, `data/pokemon/evos_attacks.asm`.
- **pokeyellow files read:** `docs/proposals.md` §1, `tools/kep_import.py`, `constants/kep_move_constants.asm`, `tests/test_kep.py`.

## 1. Summary

**Species.** KEP adds **100 species** beyond the original 151. Its dex (`constants/pokedex_constants.asm`) has 251 entries; the 100 new ones are the entries without a Gen 1 dex-number comment, plus Bittybat (which reuses Zubat's "41"). They fill nearly the whole 8-bit index space: `NUM_POKEMON_INDEXES` = `$FE`, including the three non-species slots `FOSSIL_KABUTOPS`, `FOSSIL_AERODACTYL` and `MON_GHOST`.

| KEP category | Count | In PC | Missing from PC |
|---|---:|---:|---:|
| Beta / prototype originals (Red/Green prototypes, SpaceWorld '97, 2024 leak) | 43 | 0 | 43 |
| Regional forms (10 Alolan, 2 Hisuian, 7 Galarian, 3 Paldean Tauros) | 22 | 22 (as forms) | 0 |
| Cross-gen evolutions and relatives (incl. Galarian-form evos Perrserker, Sirfetch'd, Mr. Rime) | 27 | 27 | 0 |
| Other (Wiglett/Wugtrio, Toedscool/Toedscruel, Scream Tail, Sandy Shocks, Meltan, Melmetal) | 8 | 0 | 8 |
| **Total** | **100** | **49** | **51** |

- **Overlap:** PC has all 49 non-beta, non-"other" species, as a species or as a variant form. All 49 share KEP's typing in PC's default (non-`FAITHFUL`) build, with five exceptions: PC's default build retypes Bellossom (Grass/Fairy), Politoed (Water/Grass), Rhyperior (Steel/Rock), Electivire (Electric/Fighting) and Magmortar (Fire/Fighting). In `make faithful` all five match KEP.
- **What PC lacks:** all 43 beta/prototype species and the 8 "other" species.
- **Gen 1 retypes:** KEP keeps every original 151 species on its RBY typing ("no vanilla Pokemon … being changed", README). PC differs:
  - Canonical, both builds: Clefairy and Clefable (Fairy), Jigglypuff and Wigglytuff (Normal/Fairy), Mr. Mime (Psychic/Fairy), Magnemite and Magneton (Electric/Steel).
  - Default build only: Growlithe and Arcanine (Fire/Normal), Ninetales (Fire/Ghost), Charizard (Fire/Dragon), Blastoise (Water/Steel), Butterfree (Bug/Psychic), Golduck (Water/Psychic), Goldeen and Seaking (Water/Normal).
- **Types:** both games have Dark, Steel and Fairy, but KEP uses non-canonical charts: SpaceWorld '97 Dark and Steel, and the beta X/Y Fairy chart. KEP also keeps the rest of the RBY chart (Ghost has no effect on Psychic, Bug and Poison are super effective on each other, Ice→Fire is neutral). PC uses the modern chart. KEP's chart therefore can't be reused; the port should take PC's (see §1.1).
- **Moves:** KEP adds 22 moves (`$A5`–`$BA`). PC already has 10 of them and lacks 12. PC's 8-bit move IDs are full (`DISARM_VOICE` = `$FE`, `STRUGGLE` = `$FF`), so the missing 12 can't simply be appended (see §1.2).
- **pokeyellow:** so far it has imported only KEP's 22 moves (into `data/kep/` and `constants/kep_move_constants.asm`) and KEP's type chart. Species were the importer's next step. None of this carries over to the Crystal port, which uses PC's engine, chart and moves.

### 1.1 Type chart differences (KEP vs PC, for Dark, Steel and Fairy)

From KEP `data/types/type_matchups.asm` and PC `data/types/type_matchups.asm`. Only pairs that differ are listed.

| Attacker → defender | KEP | PC |
|---|---|---|
| Dark → Dark | 2× | ½× |
| Dark → Normal | ½× | 1× |
| Dark → Fighting | 1× | ½× |
| Normal → Dark | 2× | 1× |
| Fighting → Dark | 1× | 2× |
| Psychic → Dark | ½× | 0× |
| Steel → Steel | 0× | ½× |
| Steel → Ice | 1× | 2× |
| Steel → Fire | 1× | ½× |
| Water / Electric → Steel | 2× | 1× |
| Fire / Fighting / Ground → Steel | 1× / ½× / 1× | 2× |
| Normal, Grass, Ice, Flying, Psychic, Bug, Dragon → Steel | 1× | ½× |
| Poison → Steel | ½× | 0× |
| Fairy → Bug | 2× | 1× |
| Fairy → Ice | ½× | 1× |
| Fairy → Poison | 1× | ½× |
| Fire / Ice → Fairy | 2× | 1× |
| Poison → Fairy | 1× | 2× |

Pairs that match: Dark→Psychic/Ghost 2×, Bug→Dark 2×, Ghost→Dark ½×, Fairy→Dark/Fighting/Dragon 2×, Steel→Rock/Fairy 2×, Steel→Water/Electric ½×, Rock→Steel ½×, Dragon→Fairy 0×, Steel→Fairy 2×.

KEP's type constants also differ from PC's: the unused `BIRD` type at `$06`, a gap at `$0A`–`$13`, `PSYCHIC_TYPE` instead of `PSYCHIC`, and Dark/Fairy at `$1B`/`$1C`. KEP data that names types needs renaming, not renumbering, when it's imported.

### 1.2 Moves

KEP's new moves are in `constants/move_constants.asm` and `data/moves/moves.asm`. All of them are re-implementations built from existing RBY effects; KEP's Bullet Punch, for example, is a plain 40-power move with no priority.

| KEP move | KEP type / power / effect | In PC? |
|---|---|---|
| FAIRY_WIND | Fairy 40 | no |
| DRAININGKISS | Fairy 50, drain | yes `DRAINING_KISS` |
| METAL_SOUND | Steel, Sp −2 | no |
| MAGNET_BOMB | Steel 60, never misses | no |
| IRON_DEFENSE | Steel, Def +2 | no |
| DAZZLE_GLEAM | Fairy 80 | yes `DAZZLINGLEAM` |
| NIGHT_SLASH | Dark 70 | yes |
| FEINT_ATTACK | Dark 60, never misses | yes |
| IRON_HEAD | Steel 80, flinch | yes |
| BRUTAL_SWING | Dark 60 | no |
| CHARM | Fairy, Atk −2 | yes |
| SWEET_KISS | Fairy, confuse | yes |
| BULLET_PUNCH | Steel 40 | yes (priority in PC) |
| MIRROR_SHOT | Steel 65, acc −1 | no |
| SMART_STRIKE | Steel 70, never misses | no |
| FAKE_TEARS | Dark, Sp −2 | no |
| FALSE_SURRENDER | Dark 80, never misses | no |
| KOWTOW_CLEAVE | Dark 85, never misses | no |
| DISARMING_VOICE | Fairy 40, never misses | yes `DISARM_VOICE` |
| NASTY_PLOT | Dark, Sp +2 | yes |
| UPPERCUT | Fighting 55, flinch (beta move) | no |
| POWDER_SNOW | Ice 40, freeze | no |

PC has 10 of the 22. For the 12 it lacks, the port should remap KEP learnsets to PC moves rather than add moves, because PC's move space is full. The following stand-ins are suggestions, not checked against PC's balance:

- Fairy Wind → Disarming Voice
- Powder Snow → Ice Shard or Icy Wind
- Magnet Bomb, Smart Strike, Mirror Shot → Metal Claw or Flash Cannon
- Brutal Swing, False Surrender, Kowtow Cleave → Crunch, Knock Off or Feint Attack
- Fake Tears and Metal Sound → Screech
- Uppercut → Karate Chop or DynamicPunch

## 2. Species table

**Columns:**
- **Idx:** KEP internal index, counted from `const_def` order. KEP's own comments are wrong for `ZAPDOS_G` and `MOLTRES_G`, which are really `$B7` and `$B8`.
- **Dex:** KEP's regional dex number.
- **KEP type:** from `data/pokemon/base_stats/<name>.asm`.
- **Stats:** HP/Atk/Def/Spd/Spc.
- **Typing in PC:** PC's `data/pokemon/base_stats/<name>[_form].asm`. Where PC has an `if DEF(FAITHFUL)` split, both values are given.
- **Notes:** KEP's evolution method from `data/pokemon/evos_moves.asm`.

KEP's regional forms have no pre-evolutions; they come from in-game trades (`data/events/trades.asm`), wild encounters in Bill's Garden (Hisuian forms) or static encounters (Galarian birds).

| KEP species | Idx | Dex | Category | KEP type | Stats | In PC? | Typing in PC | Notes (KEP) |
|---|---|---|---|---|---|---|---|---|
| TOTARTLE | $B5 | 009 | beta/prototype | WATER/GRASS | 79/83/85/78/100 | no | - | from Wartortle (EV_LEVEL 36) |
| RAICHU_A | $EB | 012 | regional form (Alolan) | ELECTRIC/PSYCHIC | 60/85/50/100/95 | as form `RAICHU, ALOLAN_FORM` | same |  |
| GOROCHU | $AF | 013 | beta/prototype | ELECTRIC | 70/100/65/110/100 | no | - | from Raichu (EV_TRADE 1) |
| ESPEON | $C3 | 018 | cross-gen evo/relative | PSYCHIC | 65/65/60/110/130 | yes `ESPEON` | same | from Eevee (EV_ITEM HEART_STONE 1) |
| UMBREON | $C4 | 019 | cross-gen evo/relative | DARK | 95/65/110/65/130 | yes `UMBREON` | same | from Eevee (EV_ITEM POISON_STONE 1) |
| LEAFEON | $C5 | 020 | cross-gen evo/relative | GRASS | 65/110/130/95/65 | yes `LEAFEON` | same | from Eevee (EV_ITEM LEAF_STONE 1) |
| GLACEON | $C6 | 021 | cross-gen evo/relative | ICE | 65/60/110/65/130 | yes `GLACEON` | same | from Eevee (EV_ITEM ICE_STONE 1) |
| SYLVEON | $C7 | 022 | cross-gen evo/relative | FAIRY | 95/65/65/60/130 | yes `SYLVEON` | same | from Eevee (EV_ITEM MOON_STONE 1) |
| RATICATE_A | $EA | 025 | regional form (Alolan) | DARK/NORMAL | 75/71/70/77/40 | as form `RATICATE, ALOLAN_FORM` | same |  |
| COINPUR | $86 | 029 | beta/prototype | NORMAL | 35/40/30/85/35 | no | - | to Meowth |
| PERSIAN_A | $EF | 032 | regional form (Alolan) | DARK | 65/60/60/115/75 | as form `PERSIAN, ALOLAN_FORM` | same |  |
| PERRSERKER | $E3 | 033 | cross-gen (Galarian-form evo) | STEEL | 60/110/100/50/60 | yes `PERRSERKER` | same | standalone in KEP (trade for Persian); PC: from Galarian Meowth L28 |
| GENTLARVA | $D9 | 040 | beta/prototype | BUG | 40/35/30/45/25 | no | - | to Pupal |
| PUPAL | $DA | 041 | beta/prototype | BUG | 45/20/50/40/30 | no | - | from Gentlarva (EV_LEVEL 7); to Carapthor |
| CARAPTHOR | $DB | 042 | beta/prototype | BUG/FIGHTING | 60/85/50/60/60 | no | - | from Pupal (EV_LEVEL 10) |
| KOTORA | $9F | 043 | beta/prototype | ELECTRIC | 50/65/45/40/55 | no | - | to Gaotora |
| GAOTORA | $A0 | 044 | beta/prototype | ELECTRIC | 65/80/65/60/75 | no | - | from Kotora (EV_LEVEL 16); to Gorotora |
| GOROTORA | $A1 | 045 | beta/prototype | ELECTRIC | 90/105/85/80/95 | no | - | from Gaotora (EV_LEVEL 36) |
| NIDOREIGN | $20 | 054 | beta/prototype | POISON/ROCK | 90/92/87/85/75 | no | - | from Nidorino/Nidorina (EV_ITEM MOON_STONE 1; EV_ITEM MOON_STONE 1) |
| BITTYBAT | $45 | 055 | beta/prototype | POISON/FLYING | 35/40/30/50/35 | no | - | to Zubat |
| CROBAT | $CF | 058 | cross-gen evo/relative | POISON/FLYING | 85/90/80/130/80 | yes `CROBAT` | same | from Golbat (EV_LEVEL 40) |
| GOLEM_A | $F0 | 062 | regional form (Alolan) | ROCK/ELECTRIC | 80/110/130/45/55 | as form `GOLEM, ALOLAN_FORM` | same |  |
| SANDSLASH_A | $EC | 071 | regional form (Alolan) | ICE/STEEL | 75/100/120/65/65 | as form `SANDSLASH, ALOLAN_FORM` | same |  |
| VULPIII | $51 | 074 | beta/prototype | FIRE | 28/31/30/60/60 | no | - | to Vulpix |
| NINETALES_A | $ED | 077 | regional form (Alolan) | ICE/FAIRY | 73/67/75/109/100 | as form `NINETALES, ALOLAN_FORM` | same |  |
| ANNIHILAPE | $DE | 080 | cross-gen evo/relative | FIGHTING/GHOST | 110/115/80/90/50 | yes `ANNIHILAPE` | same | from Primeape (EV_TRADE 1) |
| BELLOSSOM | $D1 | 084 | cross-gen evo/relative | GRASS | 75/80/85/50/100 | yes `BELLOSSOM` | faithful GRASS; default build GRASS/FAIRY | from Gloom (EV_ITEM LEAF_STONE 1) |
| BELLIGNAN | $CB | 088 | beta/prototype | GRASS/POISON | 80/120/65/70/85 | no | - | from Weepinbell (EV_ITEM POISON_STONE 1) |
| ORFRY | $9C | 091 | beta/prototype | WATER | 35/57/50/53/40 | no | - | to Goldeen |
| WEIRDUCK | $7F | 097 | beta/prototype | WATER | 65/67/63/70/65 | no | - | from Psyduck (EV_LEVEL 22); to Golduck |
| POLITOED | $D4 | 102 | cross-gen evo/relative | WATER | 90/75/75/70/90 | yes `POLITOED` | faithful WATER; default build WATER/GRASS | from Poliwhirl (EV_ITEM HEART_STONE 1) |
| CHEEP | $4F | 106 | beta/prototype | WATER | 45/65/40/60/40 | no | - | to Jabetta |
| JABETTA | $50 | 107 | beta/prototype | WATER/FIGHTING | 80/125/70/80/80 | no | - | from Cheep (EV_LEVEL 30) |
| LICKILICKY | $C8 | 109 | cross-gen evo/relative | NORMAL | 110/85/95/50/80 | yes `LICKILICKY` | same | from Lickitung (EV_LEVEL 32) |
| ARCANINE_H | $E8 | 112 | regional form (Hisuian) | FIRE/ROCK | 95/115/80/90/80 | as form `ARCANINE, HISUIAN_FORM` | same |  |
| LUXWAN | $73 | 114 | beta/prototype | NORMAL/FLYING | 72/105/75/70/63 | no | - | from Farfetchd (EV_LEVEL 24) |
| SIRFETCHD | $E4 | 115 | cross-gen (Galarian-form evo) | FIGHTING | 62/135/95/65/68 | yes `SIRFETCH_D` | same | standalone in KEP (trade for Luxwan); PC: from Galarian Farfetch'd (crit evo) |
| MAGNETITE | $8C | 119 | beta/prototype | ELECTRIC | 30/40/75/50/100 | no | - | from Magnemite (EV_LEVEL 20); to Magneton |
| MAGNEZONE | $DC | 121 | cross-gen evo/relative | ELECTRIC/STEEL | 70/70/115/60/130 | yes `MAGNEZONE` | same | from Magneton (EV_ITEM THUNDER_STONE 1) |
| DUGTRIO_A | $EE | 124 | regional form (Alolan) | GROUND/STEEL | 35/80/60/110/70 | as form `DUGTRIO, ALOLAN_FORM` | same |  |
| WIGLETT | $BF | 125 | other: Gen 9 convergent (Diglett look-alike) | WATER | 10/55/25/95/35 | no | - | to Wugtrio |
| WUGTRIO | $C0 | 126 | other: Gen 9 convergent (Dugtrio look-alike) | WATER | 35/80/50/120/70 | no | - | from Wiglett (EV_LEVEL 26) |
| STEELIX | $CC | 128 | cross-gen evo/relative | STEEL/GROUND | 75/85/200/30/55 | yes `STEELIX` | same | from Onix/Onix (EV_ITEM METAL_COAT 1; EV_LEVEL 38) |
| ELECTRODE_H | $E9 | 131 | regional form (Hisuian) | ELECTRIC/GRASS | 60/50/70/140/80 | as form `ELECTRODE, HISUIAN_FORM` | same |  |
| TOEDSCOOL | $E1 | 134 | other: Gen 9 convergent (Tentacool look-alike) | GROUND/GRASS | 40/40/35/70/100 | no | - | to Toedscruel |
| TOEDSCRUEL | $E2 | 135 | other: Gen 9 convergent (Tentacruel look-alike) | GROUND/GRASS | 80/70/65/100/120 | no | - | from Toedscool (EV_LEVEL 30) |
| BLOTTLE | $3F | 136 | beta/prototype | WATER/FAIRY | 60/35/60/50/65 | no | - | to Pendraken |
| PENDRAKEN | $7A | 137 | beta/prototype | WATER/FAIRY | 80/60/85/90/95 | no | - | from Blottle (EV_LEVEL 30) |
| RIBBITO | $56 | 138 | beta/prototype | WATER | 94/55/50/40/55 | no | - | to Croakozuna |
| CROAKOZUNA | $57 | 139 | beta/prototype | WATER/DARK | 134/75/70/60/75 | no | - | from Ribbito (EV_LEVEL 30) |
| SLOWBRO_G | $F2 | 147 | regional form (Galarian) | POISON/PSYCHIC | 95/100/95/30/70 | as form `SLOWBRO, GALARIAN_FORM` | same |  |
| SLOWKING | $D5 | 148 | cross-gen evo/relative | WATER/PSYCHIC | 95/75/80/30/100 | yes `SLOWKING` | same | from Slowpoke (EV_ITEM HEART_STONE 1) |
| SLOWKING_G | $F3 | 149 | regional form (Galarian) | POISON/PSYCHIC | 95/65/80/30/110 | as form `SLOWKING, GALARIAN_FORM` | same |  |
| GAVILLAIN | $3E | 150 | beta/prototype | DRAGON/ELECTRIC | 80/80/75/95/90 | no | - |  |
| KOLTA | $A2 | 151 | beta/prototype | FIRE | 30/65/35/70/45 | no | - | to Ponyta |
| RAPIDASH_G | $F1 | 154 | regional form (Galarian) | PSYCHIC/FAIRY | 65/100/70/105/80 | as form `RAPIDASH, GALARIAN_FORM` | same |  |
| MAROWAK_A | $F6 | 160 | regional form (Alolan) | FIRE/GHOST | 60/80/110/45/50 | as form `MAROWAK, ALOLAN_FORM` | same |  |
| GUARDIA | $92 | 161 | beta/prototype | GROUND | 70/90/120/65/100 | no | - | from Marowak (EV_ITEM HEART_STONE 1) |
| BALUMBA | $32 | 162 | beta/prototype | FAIRY/FLYING | 90/50/30/125/100 | no | - |  |
| MUK_A | $F4 | 167 | regional form (Alolan) | POISON/DARK | 105/105/75/50/65 | as form `MUK, ALOLAN_FORM` | same |  |
| WEEZING_G | $F7 | 170 | regional form (Galarian) | POISON/FAIRY | 65/90/120/60/85 | as form `WEEZING, GALARIAN_FORM` | same |  |
| TANGROWTH | $C9 | 172 | cross-gen evo/relative | GRASS | 100/100/125/50/110 | yes `TANGROWTH` | same | from Tangela (EV_LEVEL 44) |
| RAMOOSE | $38 | 173 | beta/prototype | NORMAL/GRASS | 85/110/85/60/90 | no | - |  |
| HITMONTOP | $CE | 176 | cross-gen evo/relative | FIGHTING | 50/95/95/70/35 | yes `HITMONTOP` | same | Gen 2 relative; Fighting Dojo gift in KEP; PC: Tyrogue |
| KINGDRA | $D3 | 179 | cross-gen evo/relative | WATER/DRAGON | 75/95/95/85/95 | yes `KINGDRA` | same | from Seadra (EV_TRADE 1) |
| DISTURBAN | $D8 | 184 | beta/prototype | WATER | 70/125/145/50/70 | no | - | from Shellder (EV_ITEM WATER_STONE 1) |
| BLASTYKE | $AC | 187 | beta/prototype | WATER | 49/43/60/48/45 | no | - | to Blastoise |
| SHARPOON | $44 | 189 | beta/prototype | WATER/STEEL | 80/115/100/60/85 | no | - |  |
| EXEGGUTOR_A | $F5 | 192 | regional form (Alolan) | GRASS/DRAGON | 95/105/85/45/125 | as form `EXEGGUTOR, ALOLAN_FORM` | same |  |
| RHYPERIOR | $C2 | 195 | cross-gen evo/relative | GROUND/ROCK | 115/140/130/40/55 | yes `RHYPERIOR` | faithful GROUND/ROCK; default build STEEL/ROCK | from Rhydon (EV_ITEM PROTECTOR 1) |
| SCIZOR | $C1 | 197 | cross-gen evo/relative | BUG/STEEL | 70/130/100/65/55 | yes `SCIZOR` | same | from Scyther/Scyther (EV_ITEM METAL_COAT 1; EV_LEVEL 41) |
| KLEAVOR | $CA | 198 | cross-gen evo/relative | BUG/ROCK | 70/135/95/85/45 | yes `KLEAVOR` | same | from Scyther (EV_ITEM BLK_AUGURITE 1) |
| TRICULES | $79 | 200 | beta/prototype | BUG/STEEL | 65/125/140/45/55 | no | - | from Pinsir/Pinsir (EV_ITEM METAL_COAT 1; EV_LEVEL 42) |
| TRAMPEL | $3D | 202 | beta/prototype | NORMAL/GROUND | 110/100/90/56/64 | no | - |  |
| TAUROS_P | $F8 | 204 | regional form (Paldean) | FIGHTING | 75/110/105/100/70 | as form `TAUROS, PALDEAN_FORM` | same |  |
| TAUROS_PB | $FA | 205 | regional form (Paldean (Blaze)) | FIGHTING/FIRE | 75/110/105/100/70 | as form `TAUROS, TAUROS_PALDEAN_FIRE_FORM` | same |  |
| TAUROS_PA | $F9 | 206 | regional form (Paldean (Aqua)) | FIGHTING/WATER | 75/110/105/100/70 | as form `TAUROS, TAUROS_PALDEAN_WATER_FORM` | same |  |
| BLISSEY | $CD | 208 | cross-gen evo/relative | NORMAL | 255/10/10/55/135 | yes `BLISSEY` | same | from Chansey (EV_LEVEL 45) |
| GORILLAIMO | $FB | 209 | beta/prototype | NORMAL/FIGHTING | 130/100/75/65/40 | no | - |  |
| CACTORMUS | $43 | 210 | beta/prototype | GRASS/GROUND | 60/95/100/90/75 | no | - |  |
| MR_RIME | $E5 | 212 | cross-gen (Galarian-form evo) | ICE/PSYCHIC | 80/85/75/70/110 | yes `MR__RIME` | same | standalone in KEP (trade for Mr. Mime); PC: from Galarian Mr. Mime L42 |
| BUU | $34 | 214 | beta/prototype | ICE | 65/93/57/95/85 | no | - |  |
| ELECTIVIRE | $D6 | 216 | cross-gen evo/relative | ELECTRIC | 75/123/67/95/85 | yes `ELECTIVIRE` | faithful ELECTRIC; default build ELECTRIC/FIGHTING | from Electabuzz (EV_ITEM THUNDER_STONE 1) |
| MAGMORTAR | $D7 | 218 | cross-gen evo/relative | FIRE | 75/95/67/83/95 | yes `MAGMORTAR` | faithful FIRE; default build FIRE/FIGHTING | from Magmar (EV_ITEM FIRE_STONE 1) |
| MIMMEO | $D0 | 221 | beta/prototype | STEEL | 100/55/50/150/50 | no | - | from Ditto (EV_ITEM METAL_COAT 1) |
| PORYGON2 | $D2 | 223 | cross-gen evo/relative | NORMAL | 85/80/90/60/95 | yes `PORYGON2` | same | from Porygon (EV_ITEM UP_GRADE 1); to Porygonz |
| PORYGONZ | $DD | 224 | cross-gen evo/relative | NORMAL | 85/80/70/90/135 | yes `PORYGON_Z` | same | from Porygon2 (EV_ITEM DUBIOUS_DISC 1) |
| DECILLA | $89 | 230 | beta/prototype | ROCK | 61/90/70/15/40 | no | - | to Gawarhed |
| GAWARHED | $1F | 231 | beta/prototype | ROCK | 101/124/100/30/95 | no | - | from Decilla (EV_LEVEL 40) |
| OMEGADGE | $87 | 232 | beta/prototype | STEEL | 101/106/120/28/95 | no | - |  |
| SCREAM_TAIL | $DF | 234 | other: Gen 9 Paradox (Jigglypuff) | FAIRY/PSYCHIC | 115/65/99/111/115 | no | - |  |
| SANDY_SHOCKS | $E0 | 235 | other: Gen 9 Paradox (Magneton) | ELECTRIC/GROUND | 85/81/97/101/121 | no | - |  |
| SQUEAMATA | $AE | 236 | beta/prototype | DRAGON | 62/43/36/88/71 | no | - | to Ministare |
| MINISTARE | $5E | 237 | beta/prototype | DRAGON | 72/53/46/98/81 | no | - | from Squeamata (EV_LEVEL 30); to Iguanarch |
| IGUANARCH | $5F | 238 | beta/prototype | DRAGON | 102/93/76/108/121 | no | - | from Ministare (EV_LEVEL 55) |
| ARTICUNO_G | $B6 | 243 | regional form (Galarian) | PSYCHIC/FLYING | 90/85/85/95/125 | as form `ARTICUNO, GALARIAN_FORM` | same |  |
| ZAPDOS_G | $B7 | 245 | regional form (Galarian) | FIGHTING/FLYING | 90/125/90/100/85 | as form `ZAPDOS, GALARIAN_FORM` | same |  |
| MOLTRES_G | $B8 | 247 | regional form (Galarian) | DARK/FLYING | 90/85/90/90/125 | as form `MOLTRES, GALARIAN_FORM` | same |  |
| MELTAN | $E6 | 250 | other: LGPE/Gen 7 mythical | STEEL | 46/65/55/34/35 | no | - | to Melmetal |
| MELMETAL | $E7 | 251 | other: LGPE/Gen 7 mythical | STEEL | 135/143/143/34/65 | no | - | from Meltan (EV_ITEM CANDY_JAR 1) |

KEP also keeps unused prototype data that isn't in the game: `data/pokemon/base_stats/unused/` (Betobebii, Hinaazu, Monja, Para, Pudi, MissingNo) and `gfx/pokemon/unused/` (Burgela, Dodaerie, Bawligua, beta Leafeon, …). These aren't counted above.

## 3. What PC lacks, and the cost of porting it

PC lacks 51 species: the 43 beta/prototype species and Wiglett, Wugtrio, Toedscool, Toedscruel, Scream Tail, Sandy Shocks, Meltan and Melmetal.

**Room for new species.** PC has no 254-slot limit. A species is a byte plus `EXTSPECIES_MASK` (bit 5 of the form byte, `constants/pokemon_data_constants.asm`), so the index space is 9 bits, about 511. Code passes species around 16 bits wide. Today `NUM_SPECIES` = `$123`, and base-data indices for variant forms run up to `$18A` (`NUM_UNIQUE_POKEMON`). Adding 51 species shifts the form indices but fits. The exact headroom is unverified: reserved values and padding near `$100`/`$1FF` weren't checked.

KEP doesn't provide everything PC needs for each new species:

| Asset | KEP provides | PC needs | Work |
|---|---|---|---|
| Base stats | Gen 1 five stats (single Special), types, catch rate, base EXP, Gen 1 TM/HM bits | `bst` with split Sp.Atk/Sp.Def (optionally `FAITHFUL` and default variants), abilities, held items, gender ratio, egg groups, hatch cycles, EV yield, growth rate, PC TM/HM/tutor list | Moderate: design Sp.Atk/Sp.Def and abilities. The KEP spreadsheet linked in its README may already have modern stats (not checked). |
| Learnsets | Gen 1 level-up list, using KEP-only moves | `evos_attacks` (+ evolution moves), egg moves, TM/tutor lists | Moderate: remap the 12 missing moves (§1.2) |
| Evolutions | `EV_LEVEL`/`EV_ITEM`/`EV_TRADE`, KEP items (Heart Stone, Poison Stone, Black Augurite, Candy Jar) | `evo_data` | Low, but KEP's items need PC equivalents or new items. Some edits touch existing PC species: Wartortle→Totartle, Blastyke→Blastoise, Psyduck→Weirduck→Golduck, Orfry→Goldeen, Kolta→Ponyta, Coinpur→Meowth, Vulpiii→Vulpix, Bittybat→Zubat, Magnemite→Magnetite→Magneton, Nidorino/Nidorina→Nidoreign, Shellder→Disturban, Marowak→Guardia, Farfetch'd→Luxwan, Ditto→Mimmeo, Pinsir→Tricules, Weepinbell→Bellignan, Raichu→Gorochu. |
| Front pic | 56×56 2bpp grayscale PNG (`gfx/pokemon/front/`, alt `front_rg/`) | `front.png` + `anim.asm`, `anim_idle.asm`, `frames.asm`, `bitmask.asm` (animated front, Crystal-style) | High for real animations. A single-frame "animation" is cheap. The art needs recolouring for PC's 4-colour palettes. |
| Back pic | 32×32 Gen 1 back (`gfx/pokemon/back/*b.png`) | 48×48 `back.png` | Redraw or upscale |
| Palettes | One SGB palette class (`data/pokemon/palettes.asm`, e.g. `PAL_YELLOWMON`) | `normal.pal` + `shiny.pal` per species | Pick colours by hand |
| Icons | One of KEP's ~10 shared icon types (`data/pokemon/menu_icons.asm`) | Per-species mini icon (`mini_icon_pointers.asm`) + overworld icon palette pair (`overworld_icon_pals.asm`) | Draw a 16×16 icon, or reuse a related species' icon |
| Cry | `mon_cry SFX_CRY_xx, pitch, length` (Gen 1) | `mon_cry CRY_xx, pitch, length` (16-bit) | Low: map the base cry 1:1. The pitch/length conversion isn't verified. |
| Dex | Gen 1 dex entry (species name, height/weight, text; `data/pokemon/dex_entries.asm`, `dex_text.asm`, `new_dex_text.asm`) | `dex_entries.asm` + `body_data.asm` (height, weight, body shape, colour), footprints | Low–moderate: text is reusable |
| Names | `data/pokemon/names.asm` | `data/pokemon/names.asm` | Trivial |

**Credit.** KEP has no license file. Its README allows reuse with credit, and sprites need direct artist credit (pokeyellow `docs/proposals.md` §1, "Licensing").

## 4. Recommendation for the Yellow-on-Crystal port

**Zero cost: use directly in Yellow's wild and trainer tables (49).** PC already has these with full assets, so they only need table entries.

- **Cross-gen species, by PC constant:** `SCIZOR`, `KLEAVOR`, `RHYPERIOR`, `STEELIX`, `CROBAT`, `BELLOSSOM`, `POLITOED`, `SLOWKING`, `KINGDRA`, `LICKILICKY`, `TANGROWTH`, `MAGNEZONE`, `ANNIHILAPE`, `ELECTIVIRE`, `MAGMORTAR`, `BLISSEY`, `HITMONTOP`, `PORYGON2`, `PORYGON_Z`, `ESPEON`, `UMBREON`, `LEAFEON`, `GLACEON`, `SYLVEON`, `PERRSERKER`, `SIRFETCH_D`, `MR__RIME`.
- **Regional forms, as species + form:** for example `wildmon 30, RATICATE, ALOLAN_FORM` or `tr_mon 40, MUK, ALOLAN_FORM`.
  - Alolan: Raichu, Raticate, Sandslash, Ninetales, Dugtrio, Persian, Golem, Muk, Exeggutor, Marowak.
  - Galarian: Rapidash, Slowbro, Slowking, Weezing, Articuno, Zapdos, Moltres.
  - Hisuian: Arcanine, Electrode.
  - Paldean Tauros: `PALDEAN_FORM`, `TAUROS_PALDEAN_FIRE_FORM`, `TAUROS_PALDEAN_WATER_FORM`.
- **Free extras KEP couldn't fit in 8 bits but PC has** (README: "Johto baby Pokemon and regional pre-evolutions were omitted"):
  - Babies: Pichu, Cleffa, Igglybuff, Tyrogue, Smoochum, Elekid, Magby, Mime Jr., Happiny, Munchlax.
  - Regional pre-evolutions: Alolan Rattata, Sandshrew, Vulpix, Diglett, Meowth, Geodude, Graveler, Grimer; Galarian Meowth, Ponyta, Slowpoke, Farfetch'd, Mr. Mime; Hisuian Growlithe and Voltorb.
- **Placement:** KEP's own placement is a reasonable template.
  - In-game trades for the Alolan/Galarian/Paldean forms (`data/events/trades.asm`).
  - Hisuian Arcanine and Electrode wild in Bill's Garden.
  - Steelix and Crobat in Cerulean Cave.
  - Politoed and Slowking on the fishing rod.
  - Hitmontop as a third Fighting Dojo prize.
  - The Galarian birds as static encounters.
- **Typing in the default build:** Bellossom, Politoed, Rhyperior, Electivire and Magmortar carry PC's retypes, as do Gen 1 species such as Clefairy. That's intended under "PC's battle engine as is".
- **Evolution methods:** use PC's (`data/pokemon/evos_attacks.asm`), not KEP's. Some PC methods rely on Johto locations the port removes (`MAGNET_TUNNEL`/`DIM_CAVE` for Magnezone, `ILEX_FOREST`/`ICE_PATH` for Leafeon/Glaceon). These species keep their item routes (Thunderstone, Leaf Stone, Ice Stone), so nothing becomes unobtainable, but the location entries should be retargeted or dropped.

**Worth porting, in priority order (51 lack PC data):**

1. **Beta species that complete Gen 1 lines.** These give Yellow's routes "new" encounters with existing evolutions, and need only the new species plus an `evo_data` edit on the parent.
   - Pre-evolutions: Bittybat→Zubat, Coinpur→Meowth, Vulpiii→Vulpix, Orfry→Goldeen, Kolta→Ponyta, Magnetite (between Magnemite and Magneton).
   - Branch evolutions: Gorochu (Raichu), Nidoreign (Nidorino/Nidorina), Weirduck (between Psyduck and Golduck), Luxwan (from plain Farfetch'd; PC's Sirfetch'd comes from Galarian Farfetch'd, so no conflict), Bellignan (Weepinbell), Disturban (Shellder), Guardia (Marowak), Tricules (Pinsir), Mimmeo (Ditto).
   - Inserting Totartle or Blastyke changes the Squirtle line, so it's a design decision, not a drop-in.
2. **Standalone beta lines** that could fill out a Kanto dex or postgame: Kotora/Gaotora/Gorotora, Gentlarva/Pupal/Carapthor, Cheep/Jabetta, Ribbito/Croakozuna, Blottle/Pendraken, Squeamata/Ministare/Iguanarch, Decilla/Gawarhed, Balumba, Buu, Ramoose, Trampel, Gavillain, Cactormus, Sharpoon, Omegadge, Gorillaimo.
3. **Modern species KEP picked for Kanto ties:** Wiglett/Wugtrio (Diglett's Cave in KEP), Toedscool/Toedscruel, Scream Tail/Sandy Shocks, Meltan/Melmetal. Official art exists for all of them in later games, but nothing in PC to reuse. These are lower priority unless the port wants KEP's postgame areas.

**Not to port:**
- KEP's type chart and type constants: PC's engine has its own (§1.1).
- KEP's 12 moves that PC lacks: PC's move space is full; remap them instead (§1.2).
- pokeyellow's KEP move import (`tools/kep_import.py`, `constants/kep_move_constants.asm`): it targets pokeyellow's RBY engine, not PC.

**Uncertain or not checked:**
- How KEP splits its beta species between Red/Green prototypes, SpaceWorld '97 and the 2024 leak. The README gives only "35 known prototype Pokemon" and examples, so the table lumps them together.
- Whether KEP's linked Google spreadsheet has modern (split-Special) stats.
- Exact headroom for new PC species IDs.
- The cry pitch/length conversion between Gen 1 and PC.
