YellowSafariZoneWestRestHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_SAFARI_ZONE_WEST, 8
	warp_event  3,  7, YELLOW_SAFARI_ZONE_WEST, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFARIZONEWESTRESTHOUSE_SCIENTIST
	object_event 0, 2, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFARIZONEWESTRESTHOUSE_COOLTRAINER_M
	object_event 6, 2, SPRITE_LADY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFARIZONEWESTRESTHOUSE_SILPH_WORKER_F

.Text:
	text "TODO"
	done
