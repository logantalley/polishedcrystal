YellowRoute10_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 11, 19, YELLOW_ROCK_TUNNEL_POKECENTER, 1
	warp_event  8, 17, YELLOW_ROCK_TUNNEL_1F, 1
	warp_event  8, 53, YELLOW_ROCK_TUNNEL_1F, 3
	warp_event  6, 39, YELLOW_POWER_PLANT, 1

	def_coord_events

	def_bg_events
	bg_event  7, 19, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE10_ROCKTUNNEL_NORTH_SIGN
	bg_event 12, 19, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE10_POKECENTER_SIGN
	bg_event  9, 55, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE10_ROCKTUNNEL_SOUTH_SIGN
	bg_event  5, 41, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE10_POWERPLANT_SIGN

	def_object_events
	object_event 10, 44, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE10_SUPER_NERD1, OPP_POKEMANIAC, 1
	object_event 3, 57, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE10_HIKER1, OPP_HIKER, 7
	object_event 14, 64, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE10_SUPER_NERD2, OPP_POKEMANIAC, 2
	object_event 7, 25, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE10_COOLTRAINER_F1, OPP_JR_TRAINER_F, 7
	object_event 3, 61, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE10_HIKER2, OPP_HIKER, 8
	object_event 7, 54, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE10_COOLTRAINER_F2, OPP_JR_TRAINER_F, 8
	cuttree_event 9, 18, -1
	cuttree_event 9, 20, -1
	cuttree_event 9, 22, -1
	cuttree_event 9, 24, -1

.Text:
	text "TODO"
	done
