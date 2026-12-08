YellowSSAnneBow_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 13,  6, YELLOW_SS_ANNE_3F, 1
	warp_event 13,  7, YELLOW_SS_ANNE_3F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNEBOW_SUPER_NERD
	object_event 4, 9, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNEBOW_SAILOR1
	object_event 7, 11, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNEBOW_COOLTRAINER_M
	object_event 4, 4, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNEBOW_SAILOR2, OPP_SAILOR, 1
	object_event 10, 8, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNEBOW_SAILOR3, OPP_SAILOR, 2

.Text:
	text "TODO"
	done
