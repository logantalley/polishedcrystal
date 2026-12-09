SafariZoneWestRestHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SafariZoneWestRestHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ScientistText, -1 ; TEXT_SAFARIZONEWESTRESTHOUSE_SCIENTIST
	object_event 0, 2, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerMText, -1 ; TEXT_SAFARIZONEWESTRESTHOUSE_COOLTRAINER_M
	object_event 6, 2, SPRITE_LADY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SilphWorkerFText, -1 ; TEXT_SAFARIZONEWESTRESTHOUSE_SILPH_WORKER_F

.ScientistText:
	text "Tossing ROCKs at"
	line "POKéMON might"
	cont "make them run,"
	cont "but they'll be"
	cont "easier to catch."
	done

.CooltrainerMText:
	text "Using BAIT will"
	line "make POKéMON"
	cont "easier to catch."
	done

.SilphWorkerFText:
	text "I hiked a lot, but"
	line "I didn't see any"
	cont "POKéMON I wanted."
	done
