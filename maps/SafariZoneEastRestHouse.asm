SafariZoneEastRestHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SafariZoneEastRestHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 1, 3, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ScientistText, -1 ; TEXT_SAFARIZONEEASTRESTHOUSE_SCIENTIST
	object_event 4, 2, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .RockerText, -1 ; TEXT_SAFARIZONEEASTRESTHOUSE_ROCKER
	object_event 5, 2, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SilphWorkerMText, -1 ; TEXT_SAFARIZONEEASTRESTHOUSE_SILPH_WORKER_M

.ScientistText:
	text "How many did you"
	line "catch? I'm bushed"
	cont "from the work!"
	done

.RockerText:
	text "I caught a"
	line "CHANSEY!"
	para "That makes this"
	line "all worthwhile!"
	done

.SilphWorkerMText:
	text "Whew! I'm tired"
	line "from all the fun!"
	done
