SSAnne1FRooms_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SSAnne1FRooms.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SSANNE1FROOMS_GENTLEMAN1, OPP_GENTLEMAN, 1
	object_event 11, 4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SSANNE1FROOMS_GENTLEMAN2, OPP_GENTLEMAN, 2
	object_event 11, 14, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SSANNE1FROOMS_YOUNGSTER, OPP_YOUNGSTER, 8
	object_event 13, 11, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SSANNE1FROOMS_COOLTRAINER_F, OPP_LASS, 11
	object_event 22, 3, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Girl1Text, -1 ; TEXT_SSANNE1FROOMS_GIRL1
	object_event 0, 14, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedManText, -1 ; TEXT_SSANNE1FROOMS_MIDDLE_AGED_MAN
	object_event 2, 11, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .LittleGirlText, -1 ; TEXT_SSANNE1FROOMS_LITTLE_GIRL
	pokemon_event 3, 11, JIGGLYPUFF, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Todo, -1 ; TEXT_SSANNE1FROOMS_WIGGLYTUFF
	object_event 10, 13, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Girl2Text, -1 ; TEXT_SSANNE1FROOMS_GIRL2
	object_event 12, 15, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SSANNE1FROOMS_TM_BODY_SLAM, TM_BODY_SLAM
	object_event 21, 13, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Gentleman3Text, -1 ; TEXT_SSANNE1FROOMS_GENTLEMAN3

.Todo:
	text "TODO"
	done

.Girl1Text:
	text "Waiter, I would"
	line "like a cherry pie"
	cont "please!"
	done

.MiddleAgedManText:
	text "A cruise is so"
	line "elegant yet cozy!"
	done

.LittleGirlText:
	text "I always travel"
	line "with WIGGLYTUFF!"
	done

.Girl2Text:
	text "We are cruising"
	line "around the world."
	done

.Gentleman3Text:
	text "Ssh! I'm a GLOBAL"
	line "POLICE agent!"
	para "I'm on the trail"
	line "of TEAM ROCKET!"
	done
