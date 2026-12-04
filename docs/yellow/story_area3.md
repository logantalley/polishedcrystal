# Wave 3, area 3: story status

Route 9, Route 10, Rock Tunnel, Lavender Town, Pokémon Tower, Routes 7/8,
Celadon City, Game Corner, Rocket Hideout. Tests: `tests/test_yellow_story_area3.py`.

| Map | Status | Left / notes |
|---|---|---|
| Route9, Route10, Route7, Route8 | data only | cut trees (tileset gap: `cuttree_event` + cut block variants) |
| RockTunnelPokecenter, LavenderPokecenter, CeladonPokecenter | done | link receptionist only explains the Cable Club (no link from 1F) |
| RockTunnel1F, RockTunnelB1F | done | dark (`PALETTE_NITE \| IN_DARKNESS`, set by the importer); needs Flash |
| LavenderTown, LavenderMart, LavenderCuboneHouse | done | |
| MrFujisHouse | done | Poké Flute |
| NameRatersHouse | done | uses PC's Name Rater (PC text) |
| PokemonTower1F/3F/4F | data only | wild Pokémon are Ghosts without the Silph Scope (`GhostMaps`) |
| PokemonTower2F | done | rival from `wRivalStarter`; TODO(pikachu) step |
| PokemonTower5F | done | purified zone heals (scene in/out); Yellow's no-battle-in-zone not ported |
| PokemonTower6F | done | ghost Marowak blocks the stairs; after the reveal it can be caught (PC ghost battle turns normal) |
| PokemonTower7F | done | Jessie & James, Mr. Fuji rescue, warp to his house |
| Route7Gate, Route8Gate | done | drink check (`EVENT_GAVE_SAFFRON_GUARDS_DRINK`) |
| UndergroundPath* | data only | nothing scripted in Yellow |
| CeladonCity | done | TM41 → TM_ROOST; cut trees (tileset gap) |
| CeladonDiner | done | Coin Case |
| CeladonGym | done | Erika, Rainbow Badge, TM21 → TM_GIGA_DRAIN; PC statue text |
| CeladonHotel | done | |
| CeladonMansion1F/3F/RoofHouse | done | TODO(pikachu) granny; Game Freak room via `CountCaught` 150; Eevee gift; link blackboard reads all headings in turn |
| CeladonMart1F–5F, Roof, Elevator | done | TM18 → TM_BULK_UP; roof girl menu lists all drinks; elevator = PC `elevator` |
| GameCorner | done | poster/stairs block, Rocket, clerk, coin NPCs, slots (PC slots, 1-in-6 lucky), hidden coins |
| GameCornerPrizeRoom | done | Yellow prizes; TM23 → TM_DRAGON_PULSE |
| RocketHideoutB1F–B4F, Elevator | done | door, spinners, Lift Key, J&J, Giovanni, Silph Scope |

## Spinners (for area 5's Viridian Gym)

`engine/events/yellow/spinners.asm` (`special YellowSpinnerArrow`) holds Yellow's
arrow tables for Rocket Hideout B2F/B3F **and Viridian Gym** (already converted).
A map adds `coord_event x, y, SCENE_ALWAYS, <Map>SpinnerScript` for each arrow
in its table, plus the 6-line script documented at the top of that file (see
`maps/RocketHideoutB2F.asm`).

## Elevators (for area 4's Silph Co.)

PC's `elevator` command: the elevator map's warps use `-1`, and the button
script lists `elevfloor FLOOR_xF, <1-based warp>, MAP` (Yellow's 0-based warp
number + 1). See `maps/CeladonMartElevator.asm`, `maps/RocketHideoutElevator.asm`.
