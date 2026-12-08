YellowCeruleanBadgeHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  0, YELLOW_CERULEAN_CITY, 10
	warp_event  2,  7, YELLOW_CERULEAN_CITY, 9
	warp_event  3,  7, YELLOW_CERULEAN_CITY, 9

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANBADGEHOUSE_MIDDLE_AGED_MAN

.Text:
	text "TODO"
	done
