YellowSilphCo8F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 16,  0, YELLOW_SILPH_CO_9F, 2
	warp_event 14,  0, YELLOW_SILPH_CO_7F, 1
	warp_event 18,  0, YELLOW_SILPH_CO_ELEVATOR, 1
	warp_event  3, 11, YELLOW_SILPH_CO_8F, 7
	warp_event  3, 15, YELLOW_SILPH_CO_2F, 5
	warp_event 11,  5, YELLOW_SILPH_CO_2F, 6
	warp_event 11,  9, YELLOW_SILPH_CO_8F, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 2, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO8F_SILPH_WORKER_M
	object_event 19, 2, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO8F_ROCKET1, OPP_ROCKET, 35
	object_event 10, 2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO8F_SCIENTIST, OPP_SCIENTIST, 9
	object_event 12, 15, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO8F_ROCKET2, OPP_ROCKET, 36

.Text:
	text "TODO"
	done
