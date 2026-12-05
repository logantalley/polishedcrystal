# Wave 3, area 4: story status

Saffron City, Silph Co., Routes 11–18 and their gates, Fuchsia City, the Safari Zone.
Tests: `tests/test_yellow_story_area4.py` (set `YELLOW_SLOW=1` to also run the scripted-battle tests).

| Map | Status | Left / notes |
|---|---|---|
| SaffronCity | done | Team Rocket / civilian toggles flipped by Silph 11F (see below); Pidgeot cry comes from the `pokemon_event` |
| SaffronGym | done | Sabrina (PC sprite), Marsh Badge, TM46 → TM_DAZZLINGLEAM; gym guide, statue; warp panels tested (test_yellow_fixup_engine.py) |
| SaffronPokecenter, FuchsiaPokecenter | done | bench guy (Silph-dependent in Saffron); shared link receptionist |
| SaffronMart, SaffronPidgeyHouse, MrPsychicsHouse, CopycatsHouse1F/2F | done | Mr. Psychic TM29 → TM_PSYCHIC; Copycat Poké Doll → TM31 = TM_PROTECT; Copycat PC only from below |
| FightingDojo | done | Karate Master spots the player; Hitmonlee/Hitmonchan choice (Lv30) |
| SilphCo1F | done | link receptionist shown after Giovanni |
| SilphCo2F–11F | done | card-key doors (callback + `CardKeyDoorScript`), worker before/after texts, 2F TM36 → TM_VOLT_SWITCH, 7F Lapras gift (`EVENT_GOT_LAPRAS`), 9F nurse heal; teleport pads tested |
| SilphCo7F | done | rival from `wRivalStarter` |
| SilphCo11F | done | Jessie & James (3 columns), Giovanni (2 spots), Master Ball; Team Rocket leaves Saffron/Silph |
| SilphCoElevator | done | PC `elevator`, 11 floors |
| Route11, Route13, Route14, Route15, Route17 | done | trainers only; cut trees on 13/14 (wave 4); Route 17 forces the bike (Cycling Road) |
| Route12, Route16 | done | Snorlax (Poké Flute, Lv30); "calmed down" text unless caught; Route 16 Cycling Road bike forcing; cut trees (wave 4) |
| Route18 | done | Cycling Road bike forcing |
| Route11Gate1F/2F | done | Itemfinder aide (30 caught), Gurio trade (Lickitung ↔ Dugtrio), Snorlax binoculars |
| Route12Gate1F/2F, Route12SuperRodHouse | done | TM39 → TM_SWIFT; Super Rod |
| Route15Gate1F/2F | done | Exp. Share aide (50 caught), Articuno binoculars |
| Route16Gate1F/2F, Route16FlyHouse | done | bicycle guard, HM02 |
| Route18Gate1F/2F | done | bicycle guard, Spike trade (Tangela ↔ Parasect) |
| DiglettsCaveRoute11 | done | nothing scripted |
| FuchsiaCity | done | zoo signs show dex entries; fossil sign follows the fossil you took; 4 cut trees (wave 4) |
| FuchsiaGym | done | Koga (PC sprite), Soul Badge, TM06 → TM_TOXIC |
| FuchsiaMart, FuchsiaMeetingRoom, FuchsiaBillsGrandpasHouse, FuchsiaGoodRodHouse | done | Good Rod |
| WardensHouse | done | Gold Teeth → HM04 |
| SafariZoneGate | done | ¥500, 30 balls, 502 steps; Yellow's low-cost admission (pay what you have / free on the 4th try); entering warps to the Safari Zone |
| SafariZone* areas, rest houses, SafariZoneSecretHouse | done | step / ball game over warps back to the gate; HM03 |

Engine hooks: `main.asm` (section "Yellow Area 4 Events"), three `add_special` lines in
`data/events/special_pointers.asm`, `engine/events/safari_game.asm` (ends with
`farsjump YellowSafariAfterBattleScript`), `engine/overworld/events.asm` CountStep
(`farcall YellowSafariStep`).
