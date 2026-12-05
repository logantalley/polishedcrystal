# Wave 3, area 1: story status

Pallet Town, Route 1, Viridian City, Route 2, Route 22, Viridian Forest, Pewter City.
Tests: `tests/test_yellow_story_area1.py` (battle tests are skipped unless `YELLOW_SLOW=1`).

| Map | Status | Left / notes |
|---|---|---|
| intro (engine/menus/intro_menu.asm, engine/movie/intro.asm) | done | Yellow Oak speech text, Pikachu pic, rival naming (default "Blue"), MUSIC_YELLOW_INTRO, MUSIC_TITLE_RBY |
| RedsHouse2F, RedsHouse1F | done | Mom wakes you, then heals; TV movie from the front only |
| PalletTown | done | Oak stops you at the north exit; Oak catches the wild Pikachu in a catching-tutorial battle (`wCatchTutorialTrainer` = `CATCHTUTORIAL_OAK`, Oak's back pic, works with an empty party); Oak leads you to the lab (`follow`) |
| OaksLab | done | Blue takes Eevee; `givepoke PIKACHU, 5` (PC's nickname prompt shows); Eevee battle (can lose) sets `wRivalStarter`; parcel → Pokédex; Poké Balls after Route 22; dex rating; TODO(pikachu) at the "dislikes Poké Balls" beat |
| BluesHouse | done | Daisy gives the Town Map as PC's Map Card (`givespecialitem MAP_CARD`) |
| Route1 | done | Potion sample |
| ViridianCity | done | sleepy old man (`SPRITE_GAMBLER_ASLEEP`), cut trees, catching demo as a tutorial battle (`CATCHTUTORIAL_OLD_MAN`; the first time the Rattata breaks free after three shakes, asked again he catches it), gym door (7 badges), TM42 → TM_SHADOW_BALL |
| ViridianMart | done | Oak's Parcel scene; Yellow stock |
| ViridianPokecenter, PewterPokecenter | done | shared link receptionist (`YellowLinkReceptionistScript`); Jigglypuff song in Pewter |
| ViridianSchoolHouse, ViridianNicknameHouse | done | notebook pages, blackboard menu |
| Route2, Route2Gate, Route2TradeHouse | done | Oak's aide: TM_FLASH for 10 owned; trade Clefairy → Mr. Mime "Miles" (`NPC_TRADE_MILES`); cut trees (wave 4) |
| ViridianForest, ViridianForestNorthGate, ViridianForestSouthGate | done | |
| Route22, Route22Gate | done | both rival battles (team from `wRivalStarter`); gate needs the Boulder Badge |
| PewterCity | done | gym kid blocks the east exit and leads you to the gym; museum guy leads you to the museum (RLE routes rewritten as `follow` + movements); cut tree (wave 4) |
| Museum1F, Museum2F | done | ¥50 ticket, back-door clerk, Old Amber; fossil displays use the #mon pic (no fossil skeleton pics in PC) |
| PewterGym | done | Brock, Boulder Badge, TM34 Bide → TM_LIGHT_SCREEN (explanation text says Light Screen); guide TODO(pikachu) |
| PewterMart, PewterSpeechHouse, PewterNidoranHouse | done | Yellow mart stock |

## Rival starter

`wRivalStarter` (ram/wramx.asm, saved): `RIVAL_STARTER_JOLTEON/FLAREON/VAPOREON` = 1/2/3
(constants/yellow_area1_constants.asm). The lab sets Jolteon when Blue takes Eevee; the lab
battle sets Flareon (you won) or Vaporeon (you lost); beating him on Route 22 turns Flareon
into Jolteon. Scripts read it with `readmem wRivalStarter` or `special YellowGetRivalStarter`
(which reads an unset 0 as Jolteon).

## The starter Pikachu

Given by `givepoke PIKACHU, 5` with the player's OT and ID and no item; the lab then sets
`EVENT_GOT_STARTER`. Later code finds "the starter" the way Yellow does: species
PIKACHU with the player's OT name and ID. Yellow's catch-rate byte (LIGHT_BALL_GSC for
Gen 2 trades) is not ported.
