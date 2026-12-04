InitialEvents:
	; decorations (engine/overworld/decorations.asm)
	dw EVENT_PLAYERS_HOUSE_2F_CONSOLE
	dw EVENT_PLAYERS_HOUSE_2F_DOLL_1
	dw EVENT_PLAYERS_HOUSE_2F_DOLL_2
	dw EVENT_PLAYERS_HOUSE_2F_BIG_DOLL
	dw EVENT_DECO_BED_1
	dw EVENT_DECO_POSTER_5
INCLUDE "data/events/yellow_initial_events.asm"
	dw -1

InitialEngineFlags:
	dw ENGINE_ROCKET_SIGNAL_ON_CH20
	dw ENGINE_ROCKETS_IN_MAHOGANY
	dw -1

InitialVariableSpritesAndMapScenes:
DEF varspriteaddr EQUS "wVariableSprites - SPRITE_VARS +"
	dwb varspriteaddr SPRITE_FUCHSIA_GYM_1, SPRITE_JANINE
	dwb varspriteaddr SPRITE_FUCHSIA_GYM_2, SPRITE_JANINE
	dwb varspriteaddr SPRITE_FUCHSIA_GYM_3, SPRITE_JANINE
	dwb varspriteaddr SPRITE_FUCHSIA_GYM_4, SPRITE_JANINE
	dwb varspriteaddr SPRITE_COPYCAT, SPRITE_LASS
	dwb varspriteaddr SPRITE_JANINE_IMPERSONATOR, SPRITE_CUTE_GIRL
	dw -1
