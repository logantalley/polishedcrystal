CinnabarLabMetronomeRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CinnabarLabMetronomeRoom.asm"

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_JUMPTEXT, .PcKeyboardText ; TEXT_CINNABARLABMETRONOMEROOM_PC_KEYBOARD
	bg_event  1,  4, BGEVENT_JUMPTEXT, .PcMonitorText ; TEXT_CINNABARLABMETRONOMEROOM_PC_MONITOR
	bg_event  2,  1, BGEVENT_JUMPTEXT, .AmberPipeText ; TEXT_CINNABARLABMETRONOMEROOM_AMBER_PIPE

	def_object_events
	object_event 7, 2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CINNABARLABMETRONOMEROOM_SCIENTIST1
	object_event 2, 3, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Scientist2Text, -1 ; TEXT_CINNABARLABMETRONOMEROOM_SCIENTIST2

.Todo:
	text "TODO"
	done

.Scientist2Text:
	text "EEVEE can evolve"
	line "into 1 of 3 kinds"
	cont "of POKéMON."
	done

.PcKeyboardText:
	text "There's an e-mail"
	line "message!"
	para "..."
	para "The 3 legendary"
	line "bird POKéMON are"
	cont "ARTICUNO, ZAPDOS"
	cont "and MOLTRES."
	para "Their whereabouts"
	line "are unknown."
	para "We plan to explore"
	line "the cavern close"
	cont "to CERULEAN."
	para "From: POKéMON"
	line "RESEARCH TEAM"
	para "..."
	done

.PcMonitorText:
	text "There's an e-mail"
	line "message!"
	para "..."
	para "The 3 legendary"
	line "bird POKéMON are"
	cont "ARTICUNO, ZAPDOS"
	cont "and MOLTRES."
	para "Their whereabouts"
	line "are unknown."
	para "We plan to explore"
	line "the cavern close"
	cont "to CERULEAN."
	para "From: POKéMON"
	line "RESEARCH TEAM"
	para "..."
	done

.AmberPipeText:
	text "An amber pipe!"
	done
