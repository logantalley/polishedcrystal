PewterSpeechHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/PewterSpeechHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GamblerText, -1 ; TEXT_PEWTERSPEECHHOUSE_GAMBLER
	object_event 4, 5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .YoungsterText, -1 ; TEXT_PEWTERSPEECHHOUSE_YOUNGSTER

.GamblerText:
	text "POKéMON learn new"
	line "techniques as"
	cont "they grow!"
	para "But, some moves"
	line "must be taught by"
	cont "the trainer!"
	done

.YoungsterText:
	text "POKéMON become"
	line "easier to catch"
	cont "when they are"
	cont "hurt or asleep!"
	para "But, it's not a"
	line "sure thing!"
	done
