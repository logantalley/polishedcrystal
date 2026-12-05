# Wave 3, area 2: story status

Route 3/4, Mt. Moon, Cerulean City, Routes 24/25, Routes 5/6, Underground
Path (Route 5 side) and Day Care, Vermilion City, S.S. Anne.
Tests: `tests/test_yellow_story_area2.py`.

| Map | Status | Left / notes |
|---|---|---|
| Route3, Route4, MtMoon1F, MtMoonB1F | data only | trainers and items only |
| MtMoonPokecenter | done | Magikarp salesman (¥500); shared link receptionist |
| MtMoonB2F | done | Super Nerd, Dome/Helix fossil choice, Jessie & James; no wild battles in the fossil area after the Super Nerd (`YellowNoWildBattleZones`) |
| CeruleanCity | done | Rocket thief (TM28 Dig), rival on the north bridge, guard toggles, cut tree |
| CeruleanGym | done | Misty, Cascade Badge, TM11 Bubblebeam → TM_WATER_PULSE |
| CeruleanPokecenter, VermilionPokecenter | done | bench guy, Chansey; shared link receptionist |
| CeruleanMelaniesHouse | done | Bulbasaur gift; TODO(pikachu) happiness check |
| CeruleanTrashedHouse, CeruleanBadgeHouse, BikeShop | done | Bike Voucher → Bicycle |
| Route24 | done | Nugget Bridge Rocket, Charmander gift |
| Route25 | done | Bill toggles, cut tree |
| BillsHouse | done | Cell Separator sequence, S.S. Ticket; Bill's PC Pokémon list (Eevee family dex entries) |
| Route5Gate, Route6Gate | done | `farscall SaffronGateGuardScript` (engine/events/yellow/saffron_guards.asm), flag owned by area 3 |
| Daycare | done | PC Day-Care Man special with Yellow's dialogue (data/text/common.asm) |
| UndergroundPathRoute5 | done | Ricky trade (Cubone → Machoke, `NPC_TRADE_RICKY`) |
| VermilionCity | done | ticket sailor, S.S. Anne-left texts, Squirtle (Thunderbadge), cut tree, walk off ship |
| VermilionDock | done | S.S. Anne departs (scene byte); smoke animation won't fix |
| PokemonFanClub, VermilionOldRodHouse | done | Bike Voucher, Old Rod; Fan Club printer won't fix (no printer) |
| VermilionGym | done | Lt. Surge, TM24 Thunderbolt, trash-can double lock (engine/events/yellow/vermilion_gym_trash.asm) |
| SSAnne2F | done | rival battle (`BLUE_RIVAL2`, `RIVAL2_SS_ANNE`) |
| SSAnneCaptainsRoom | done | rub back, HM01 Cut |
| SSAnneKitchen, SSAnne2FRooms | done | chef's random menu; Snorlax gentleman shows the Pokédex entry |
| other S.S. Anne maps, marts, Pidgey house, Diglett's Cave | data only | nothing scripted in Yellow beyond trainers and cries |
