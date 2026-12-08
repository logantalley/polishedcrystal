YellowRoute18_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 33,  8, YELLOW_ROUTE_18_GATE_1F, 1
	warp_event 33,  9, YELLOW_ROUTE_18_GATE_1F, 1
	warp_event 40,  8, YELLOW_ROUTE_18_GATE_1F, 3
	warp_event 40,  9, YELLOW_ROUTE_18_GATE_1F, 3

	def_coord_events

	def_bg_events
	bg_event 43,  7, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE18_SIGN
	bg_event 33,  5, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE18_CYCLING_ROAD_SIGN

	def_object_events
	object_event 36, 11, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE18_COOLTRAINER_M1, OPP_BIRD_KEEPER, 8
	object_event 40, 15, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE18_COOLTRAINER_M2, OPP_BIRD_KEEPER, 9
	object_event 42, 13, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE18_COOLTRAINER_M3, OPP_BIRD_KEEPER, 10

.Text:
	text "TODO"
	done
