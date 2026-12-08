YellowSilphCo4F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 24,  0, YELLOW_SILPH_CO_3F, 2
	warp_event 26,  0, YELLOW_SILPH_CO_5F, 2
	warp_event 20,  0, YELLOW_SILPH_CO_ELEVATOR, 1
	warp_event 11,  7, YELLOW_SILPH_CO_10F, 4
	warp_event 17,  3, YELLOW_SILPH_CO_6F, 4
	warp_event  3, 15, YELLOW_SILPH_CO_10F, 5
	warp_event 17, 11, YELLOW_SILPH_CO_10F, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event 6, 2, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO4F_SILPH_WORKER_M
	object_event 9, 14, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO4F_ROCKET1, OPP_ROCKET, 26
	object_event 14, 6, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO4F_SCIENTIST, OPP_SCIENTIST, 5
	object_event 26, 10, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO4F_ROCKET2, OPP_ROCKET, 27
	object_event 3, 9, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO4F_FULL_HEAL, FULL_HEAL
	object_event 4, 7, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO4F_MAX_REVIVE, MAX_REVIVE
	object_event 5, 8, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO4F_ESCAPE_ROPE, ESCAPE_ROPE

.Text:
	text "TODO"
	done
