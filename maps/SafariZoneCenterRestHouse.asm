SafariZoneCenterRestHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SafariZoneCenterRestHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 2, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GirlText, -1 ; TEXT_SAFARIZONECENTERRESTHOUSE_GIRL
	object_event 1, 4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ScientistText, -1 ; TEXT_SAFARIZONECENTERRESTHOUSE_SCIENTIST

.GirlText:
	text "SARA: Where did"
	line "my boy friend,"
	cont "ERIK, go?"
	done

.ScientistText:
	text "I'm catching"
	line "POKéMON to take"
	cont "home as gifts!"
	done
