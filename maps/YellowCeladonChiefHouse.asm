YellowCeladonChiefHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_CELADON_CITY, 12
	warp_event  3,  7, YELLOW_CELADON_CITY, 12

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 2, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONCHIEFHOUSE_CHIEF
	object_event 1, 4, SPRITE_ROCKET, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONCHIEFHOUSE_ROCKET
	object_event 5, 6, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONCHIEFHOUSE_SAILOR

.Text:
	text "TODO"
	done
