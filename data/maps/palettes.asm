MACRO special_bg_pal
	if "\1" === "map"
		db PAL_FOR_MAP
		map_id \2 ; map id
		shift
	elif "\1" === "landmark"
		db PAL_FOR_LANDMARK
		db \2 ; landmark
		shift
	elif "\1" === "tileset"
		db PAL_FOR_TILESET
		db \2 ; tileset
		shift
	elif "\1" === "overcast"
		db PAL_FOR_OVERCAST
	elif "\1" === "darkness"
		db PAL_FOR_DARKNESS
	else
		fail "Invalid constraint for 'special_bg_pal'."
	endc
	db (PALTYPE_\2 << 6) | (PAL_BG_\3 << 3) | (\4 - 1) ; type, first pal, pal count
	dw \5 ; source
ENDM

SpecialBGPalettes:
	special_bg_pal darkness,                                   SINGLE,      GRAY,   7, DarknessBGPalette
	special_bg_pal tileset,  TILESET_SHAMOUTI_ISLAND,          TIMEOFDAY,   RED,    5, ShamoutiIslandPalette
	special_bg_pal tileset,  TILESET_VALENCIA_ISLAND,          TIMEOFDAY,   WATER,  1, ValenciaIslandPalette
	special_bg_pal tileset,  TILESET_FARAWAY_ISLAND,           TIMEOFDAY,   GRAY,   7, FarawayIslandPalette
	special_bg_pal tileset,  TILESET_POKECENTER,               SPECIAL,     WATER,  4, PokeCenterSpecialCase ; *
	special_bg_pal tileset,  TILESET_POKECOM_CENTER,           SINGLE,      WATER,  2, PokeComPalette
	special_bg_pal tileset,  TILESET_MART,                     SPECIAL,     YELLOW, 1, MartSpecialCase ; *
	special_bg_pal tileset,  TILESET_GATE,                     SINGLE,      YELLOW, 1, GatePalette
	special_bg_pal tileset,  TILESET_MAGNET_TRAIN,             SPECIAL,     YELLOW, 1, MagnetTrainSpecialCase ; *
	special_bg_pal tileset,  TILESET_PORT,                     TIMEOFDAY,   YELLOW, 1, PortPalette
	special_bg_pal tileset,  TILESET_GAME_CORNER,              SINGLE,      YELLOW, 1, GameCornerPalette
	special_bg_pal tileset,  TILESET_HOTEL,                    SINGLE,      YELLOW, 3, HotelPalette
	special_bg_pal tileset,  TILESET_BATTLE_TOWER_INSIDE,      SINGLE,      RED,    6, BattleTowerPalette
	special_bg_pal tileset,  TILESET_BATTLE_FACTORY,           SINGLE,      GRAY,   7, BattleFactoryPalette
	special_bg_pal tileset,  TILESET_RADIO_TOWER,              SINGLE,      GREEN,  5, RadioTowerPalette
	special_bg_pal tileset,  TILESET_QUIET_CAVE,               SINGLE,      GRAY,   6, QuietCavePalette
	special_bg_pal tileset,  TILESET_VOLCANO,                  SINGLE,      GRAY,   6, VolcanoPalette
	special_bg_pal tileset,  TILESET_ICE_PATH,                 SINGLE,      GREEN,  5, IcePathPalette
	special_bg_pal tileset,  TILESET_HIDEOUT,                  SINGLE,      GRAY,   7, HideoutPalette
	special_bg_pal tileset,  TILESET_SAFARI_ZONE,              TIMEOFDAY,   RED,    5, SafariZonePalette
	special_bg_pal tileset,  TILESET_RUINS_OF_ALPH,            SINGLE,      WATER,  3, RuinsOfAlphPalette
	special_bg_pal tileset,  TILESET_SNOWTOP_MOUNTAIN,         TIMEOFDAY,   GRAY,   7, SnowtopMountainPalette
INCLUDE "data/maps/gen1_special_bg_pals.asm"
	special_bg_pal overcast,                                   TIMEOFDAY,   GRAY,   8, OvercastBGPalette
	db 0 ; end

BlindingFlashPalette:
if !DEF(MONOCHROME)
	RGB 31, 31, 31
	RGB 08, 19, 28
	RGB 05, 05, 16
	RGB 00, 00, 00
else
	MONOCHROME_RGB_FOUR
endc

LinkTradePalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/link_trade.pal"
else
rept 6
	RGB_MONOCHROME_BLACK
	RGB_MONOCHROME_DARK
	RGB_MONOCHROME_LIGHT
	RGB_MONOCHROME_WHITE
endr
endc

PokeComPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/pokecom_center.pal"
else
	MONOCHROME_RGB_FOUR ; water
	MONOCHROME_RGB_FOUR ; yellow
endc

BattleTowerPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/battle_tower_inside.pal"
else
rept 4
	MONOCHROME_RGB_FOUR
endr
	RGB_MONOCHROME LIGHT, WHITE, DARK, BLACK
	MONOCHROME_RGB_FOUR
endc

BattleFactoryPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/battle_factory.pal"
else
rept 5
	MONOCHROME_RGB_FOUR
endr
	RGB_MONOCHROME LIGHT, WHITE, DARK, BLACK
	MONOCHROME_RGB_FOUR
endc

IcePathPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/ice_path.pal"
else
	RGB_MONOCHROME WHITE, LIGHT, WHITE, BLACK ; green
rept 4
	MONOCHROME_RGB_FOUR
endr
endc

HideoutPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/hideout.pal"
else
rept 7
	MONOCHROME_RGB_FOUR
endr
endc

GatePalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/gate.pal"
else
	MONOCHROME_RGB_FOUR ; yellow
endc

PortPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/port.pal"
else
	MONOCHROME_RGB_FOUR
	MONOCHROME_RGB_FOUR
	MONOCHROME_RGB_FOUR_NIGHT
	MONOCHROME_RGB_FOUR
endc

HotelPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/hotel.pal"
else
	MONOCHROME_RGB_FOUR ; yellow
	MONOCHROME_RGB_FOUR ; brown
	MONOCHROME_RGB_FOUR ; roof
endc

QuietCavePalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/quiet_cave.pal"
else
rept 4
	MONOCHROME_RGB_FOUR_NIGHT
endr
	RGB_MONOCHROME WHITE, DARK, DARK, BLACK
	MONOCHROME_RGB_FOUR_NIGHT
endc

RuinsOfAlphPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/ruins_of_alph.pal"
else
	MONOCHROME_RGB_FOUR ; water
	MONOCHROME_RGB_FOUR ; yellow
	MONOCHROME_RGB_FOUR ; brown
endc

SafariZonePalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/safari_zone.pal"
else
; morn
rept 5
	MONOCHROME_RGB_FOUR
endr
; day
rept 5
	MONOCHROME_RGB_FOUR
endr
; nite
rept 3
	MONOCHROME_RGB_FOUR_NIGHT
endr
	RGB_MONOCHROME WHITE, DARK, DARK, BLACK
	MONOCHROME_RGB_FOUR_NIGHT
; eve
rept 5
	MONOCHROME_RGB_FOUR
endr
endc

SnowtopMountainPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/snowtop_mountain.pal"
else
; morn
rept 7
	MONOCHROME_RGB_FOUR
endr
; day
rept 7
	MONOCHROME_RGB_FOUR
endr
; nite
rept 4
	MONOCHROME_RGB_FOUR_NIGHT
endr
	RGB_MONOCHROME WHITE, DARK, DARK, BLACK
	MONOCHROME_RGB_FOUR_NIGHT
	MONOCHROME_RGB_FOUR_NIGHT
; eve
rept 7
	MONOCHROME_RGB_FOUR
endr
endc

PokeCenterPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/pokecenter.pal"
else
rept 4
	MONOCHROME_RGB_FOUR
endr
endc

FarawayIslandPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/faraway_island.pal"
else
; morn
rept 6
	MONOCHROME_RGB_FOUR
endr
	RGB_MONOCHROME LIGHT, WHITE, DARK, BLACK
; day
rept 6
	MONOCHROME_RGB_FOUR
endr
	RGB_MONOCHROME LIGHT, WHITE, DARK, BLACK
; nite
rept 6
	MONOCHROME_RGB_FOUR_NIGHT
endr
	RGB_MONOCHROME DARK, LIGHT, DARK, BLACK
; eve
rept 6
	MONOCHROME_RGB_FOUR
endr
	RGB_MONOCHROME LIGHT, WHITE, DARK, BLACK
endc

ShamoutiIslandPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/shamouti_island.pal"
else
; morn
rept 5
	MONOCHROME_RGB_FOUR
endr
; day
rept 5
	MONOCHROME_RGB_FOUR
endr
; nite
rept 3
	MONOCHROME_RGB_FOUR_NIGHT
endr
	RGB_MONOCHROME WHITE, DARK, DARK, BLACK
	MONOCHROME_RGB_FOUR_NIGHT
; eve
rept 3
	MONOCHROME_RGB_FOUR_EVE
endr
	RGB_MONOCHROME WHITE, LIGHT, DARK, BLACK
	MONOCHROME_RGB_FOUR_EVE
endc

ValenciaIslandPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/valencia_island.pal"
else
	MONOCHROME_RGB_FOUR
	MONOCHROME_RGB_FOUR
	MONOCHROME_RGB_FOUR_NIGHT
	MONOCHROME_RGB_FOUR
endc

RadioTowerPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/radio_tower.pal"
else
	RGB_MONOCHROME LIGHT, LIGHT, DARK, BLACK ; green
rept 4
	MONOCHROME_RGB_FOUR
endr
endc

GameCornerPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/game_corner.pal"
else
	MONOCHROME_RGB_FOUR ; yellow
endc

MartPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/mart.pal"
else
	MONOCHROME_RGB_FOUR ; yellow
endc

MartBluePalette:
if !DEF(MONOCHROME)
	RGB 20, 27, 28
	RGB 06, 22, 25
	RGB 04, 17, 19
	RGB 07, 07, 07
else
	MONOCHROME_RGB_FOUR ; green
endc

VolcanoPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/volcano.pal"
else
	MONOCHROME_RGB_FOUR_NIGHT ; gray
	RGB_MONOCHROME WHITE, LIGHT, DARK, BLACK ; red
	MONOCHROME_RGB_FOUR_NIGHT ; green
	MONOCHROME_RGB_FOUR_NIGHT ; water
	RGB_MONOCHROME WHITE, DARK, DARK, BLACK ; yellow
	MONOCHROME_RGB_FOUR_NIGHT ; brown
endc

DarknessBGPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/darkness.pal"
else
	RGB_MONOCHROME BLACK, BLACK, BLACK, BLACK ; gray
	RGB_MONOCHROME BLACK, BLACK, BLACK, BLACK ; red
	RGB_MONOCHROME BLACK, BLACK, BLACK, BLACK ; green
	RGB_MONOCHROME BLACK, BLACK, BLACK, BLACK ; water
	RGB_MONOCHROME WHITE, BLACK, BLACK, BLACK ; yellow
	RGB_MONOCHROME BLACK, BLACK, BLACK, BLACK ; brown
	RGB_MONOCHROME BLACK, BLACK, BLACK, BLACK ; roof
endc

OvercastBGPalette:
INCLUDE "gfx/tilesets/bg_tiles_overcast.pal"

INCLUDE "data/maps/gen1_palettes.asm"
