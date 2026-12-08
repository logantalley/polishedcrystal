YellowSilphCo3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 26,  0, YELLOW_SILPH_CO_2F, 2
	warp_event 24,  0, YELLOW_SILPH_CO_4F, 1
	warp_event 20,  0, YELLOW_SILPH_CO_ELEVATOR, 1
	warp_event 23, 11, YELLOW_SILPH_CO_3F, 10
	warp_event  3,  3, YELLOW_SILPH_CO_5F, 6
	warp_event  3, 15, YELLOW_SILPH_CO_5F, 7
	warp_event 27,  3, YELLOW_SILPH_CO_2F, 4
	warp_event  3, 11, YELLOW_SILPH_CO_9F, 4
	warp_event 11, 11, YELLOW_SILPH_CO_7F, 5
	warp_event 27, 15, YELLOW_SILPH_CO_3F, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 24, 8, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO3F_SILPH_WORKER_M
	object_event 20, 7, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO3F_ROCKET, OPP_ROCKET, 25
	object_event 7, 9, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO3F_SCIENTIST, OPP_SCIENTIST, 4
	object_event 8, 5, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO3F_HYPER_POTION, HYPER_POTION

.Text:
	text "TODO"
	done
