YellowVictoryRoad1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  8, 17, YELLOW_ROUTE_23, 3
	warp_event  9, 17, YELLOW_ROUTE_23, 3
	warp_event  1,  1, YELLOW_VICTORY_ROAD_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 7, 5, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VICTORYROAD1F_COOLTRAINER_F, OPP_COOLTRAINER_F, 5
	object_event 3, 2, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VICTORYROAD1F_COOLTRAINER_M, OPP_COOLTRAINER_M, 5
	object_event 11, 0, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VICTORYROAD1F_TM_SKY_ATTACK, TM_SKY_ATTACK
	object_event 9, 2, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VICTORYROAD1F_RARE_CANDY, RARE_CANDY
	strengthboulder_event 5, 15 ; TEXT_VICTORYROAD1F_BOULDER1
	strengthboulder_event 14, 2 ; TEXT_VICTORYROAD1F_BOULDER2
	strengthboulder_event 2, 10 ; TEXT_VICTORYROAD1F_BOULDER3

.Text:
	text "TODO"
	done
