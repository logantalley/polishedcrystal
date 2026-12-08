YellowCeladonGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 17, YELLOW_CELADON_CITY, 7
	warp_event  5, 17, YELLOW_CELADON_CITY, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 3, SPRITE_LADY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONGYM_ERIKA, OPP_ERIKA, 1
	object_event 2, 11, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONGYM_COOLTRAINER_F1, OPP_LASS, 17
	object_event 7, 10, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONGYM_BEAUTY1, OPP_BEAUTY, 1
	object_event 9, 5, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONGYM_COOLTRAINER_F2, OPP_JR_TRAINER_F, 11
	object_event 1, 5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONGYM_BEAUTY2, OPP_BEAUTY, 2
	object_event 6, 3, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONGYM_COOLTRAINER_F3, OPP_LASS, 18
	object_event 3, 3, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONGYM_BEAUTY3, OPP_BEAUTY, 3
	object_event 5, 3, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONGYM_COOLTRAINER_F4, OPP_COOLTRAINER_F, 1
	cuttree_event 2, 4, -1
	cuttree_event 7, 5, -1
	cuttree_event 5, 7, -1

.Text:
	text "TODO"
	done
