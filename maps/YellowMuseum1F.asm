YellowMuseum1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 10,  7, YELLOW_PEWTER_CITY, 1
	warp_event 11,  7, YELLOW_PEWTER_CITY, 1
	warp_event 16,  7, YELLOW_PEWTER_CITY, 2
	warp_event 17,  7, YELLOW_PEWTER_CITY, 2
	warp_event  7,  7, YELLOW_MUSEUM_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 12, 4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_MUSEUM1F_SCIENTIST1
	object_event 1, 4, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_MUSEUM1F_GAMBLER
	object_event 15, 2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_MUSEUM1F_SCIENTIST2
	object_event 17, 4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_MUSEUM1F_SCIENTIST3
	object_event 16, 2, SPRITE_ICE_BOULDER_FOSSILS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_MUSEUM1F_OLD_AMBER

.Text:
	text "TODO"
	done
