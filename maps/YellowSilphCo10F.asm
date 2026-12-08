YellowSilphCo10F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  8,  0, YELLOW_SILPH_CO_9F, 1
	warp_event 10,  0, YELLOW_SILPH_CO_11F, 1
	warp_event 12,  0, YELLOW_SILPH_CO_ELEVATOR, 1
	warp_event  9, 11, YELLOW_SILPH_CO_4F, 4
	warp_event 13, 15, YELLOW_SILPH_CO_4F, 6
	warp_event 13,  7, YELLOW_SILPH_CO_4F, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event 1, 9, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO10F_ROCKET, OPP_ROCKET, 39
	object_event 10, 2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO10F_SCIENTIST, OPP_SCIENTIST, 11
	object_event 9, 15, SPRITE_LADY, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO10F_SILPH_WORKER_F
	object_event 2, 12, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO10F_TM_EARTHQUAKE, TM_EARTHQUAKE
	object_event 4, 14, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO10F_RARE_CANDY, RARE_CANDY
	object_event 5, 11, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO10F_CARBOS, CARBOS

.Text:
	text "TODO"
	done
