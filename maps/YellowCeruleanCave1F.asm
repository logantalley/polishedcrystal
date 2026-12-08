YellowCeruleanCave1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 24, 17, YELLOW_CERULEAN_CITY, 7
	warp_event 25, 17, YELLOW_CERULEAN_CITY, 7
	warp_event 27,  1, YELLOW_CERULEAN_CAVE_2F, 1
	warp_event 23,  7, YELLOW_CERULEAN_CAVE_2F, 2
	warp_event 18,  9, YELLOW_CERULEAN_CAVE_2F, 3
	warp_event  7,  1, YELLOW_CERULEAN_CAVE_2F, 4
	warp_event  1,  3, YELLOW_CERULEAN_CAVE_2F, 5
	warp_event  3, 11, YELLOW_CERULEAN_CAVE_2F, 6
	warp_event  0,  6, YELLOW_CERULEAN_CAVE_B1F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 29, 16, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE1F_RARE_CANDY, RARE_CANDY
	object_event 7, 11, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE1F_MAX_ELIXER, MAX_ELIXER
	object_event 29, 9, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE1F_MAX_REVIVE, MAX_REVIVE
	object_event 18, 3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE1F_ULTRA_BALL, ULTRA_BALL

.Text:
	text "TODO"
	done
