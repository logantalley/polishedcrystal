VermilionCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/VermilionCity.asm"

	def_coord_events

	def_bg_events
	bg_event 27,  3, BGEVENT_JUMPTEXT, .Todo ; TEXT_VERMILIONCITY_SIGN
	bg_event 37, 13, BGEVENT_JUMPTEXT, .Todo ; TEXT_VERMILIONCITY_NOTICE_SIGN
	bg_event 24, 13, BGEVENT_JUMPTEXT, .Todo ; TEXT_VERMILIONCITY_MART_SIGN
	bg_event 12,  3, BGEVENT_JUMPTEXT, .Todo ; TEXT_VERMILIONCITY_POKECENTER_SIGN
	bg_event  7, 13, BGEVENT_JUMPTEXT, .Todo ; TEXT_VERMILIONCITY_POKEMON_FAN_CLUB_SIGN
	bg_event  7, 19, BGEVENT_JUMPTEXT, .Todo ; TEXT_VERMILIONCITY_GYM_SIGN
	bg_event 29, 15, BGEVENT_JUMPTEXT, .Todo ; TEXT_VERMILIONCITY_HARBOR_SIGN

	def_object_events
	object_event 19, 7, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BeautyText, -1 ; TEXT_VERMILIONCITY_BEAUTY
	object_event 14, 6, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_VERMILIONCITY_GAMBLER1
	object_event 19, 30, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_VERMILIONCITY_SAILOR1
	object_event 30, 7, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Gambler2Text, -1 ; TEXT_VERMILIONCITY_GAMBLER2
	pokemon_event 29, 9, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Todo, -1 ; TEXT_VERMILIONCITY_MACHOP
	object_event 25, 27, SPRITE_SAILOR, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Sailor2Text, -1 ; TEXT_VERMILIONCITY_SAILOR2
	object_event 19, 15, SPRITE_OFFICER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_VERMILIONCITY_OFFICER_JENNY
	cuttree_event 15, 18, -1

.BeautyText:
	text "We're careful"
	line "about pollution!"
	para "We've heard GRIMER"
	line "multiplies in"
	cont "toxic sludge!"
	done

.Todo:
	text "TODO"
	done

.Gambler2Text:
	text "I'm putting up a"
	line "building on this"
	cont "plot of land."
	para "My POKéMON is"
	line "tamping the land."
	done

.Sailor2Text:
	text "S.S.ANNE is a"
	line "famous luxury"
	cont "cruise ship."
	para "We visit VERMILION"
	line "once a year."
	done
