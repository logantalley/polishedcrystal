YellowVermilionGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 17, YELLOW_VERMILION_CITY, 4
	warp_event  5, 17, YELLOW_VERMILION_CITY, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 1, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VERMILIONGYM_LT_SURGE, OPP_LT_SURGE, 1
	object_event 9, 6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VERMILIONGYM_GENTLEMAN, OPP_GENTLEMAN, 3
	object_event 3, 8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VERMILIONGYM_SUPER_NERD, OPP_ROCKER, 1
	object_event 0, 10, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VERMILIONGYM_SAILOR, OPP_SAILOR, 8
	object_event 4, 14, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VERMILIONGYM_GYM_GUIDE

.Text:
	text "TODO"
	done
