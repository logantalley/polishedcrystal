YellowCeruleanCave2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 29,  1, YELLOW_CERULEAN_CAVE_1F, 3
	warp_event 22,  6, YELLOW_CERULEAN_CAVE_1F, 4
	warp_event 19,  7, YELLOW_CERULEAN_CAVE_1F, 5
	warp_event  9,  1, YELLOW_CERULEAN_CAVE_1F, 6
	warp_event  1,  3, YELLOW_CERULEAN_CAVE_1F, 7
	warp_event  3, 11, YELLOW_CERULEAN_CAVE_1F, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 11, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE2F_RARE_CANDY, RARE_CANDY
	object_event 16, 7, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE2F_ULTRA_BALL, ULTRA_BALL
	object_event 19, 11, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE2F_MAX_REVIVE, MAX_REVIVE
	object_event 27, 9, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE2F_FULL_RESTORE, FULL_RESTORE

.Text:
	text "TODO"
	done
