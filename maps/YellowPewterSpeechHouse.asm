YellowPewterSpeechHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_PEWTER_CITY, 6
	warp_event  3,  7, YELLOW_PEWTER_CITY, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_PEWTERSPEECHHOUSE_GAMBLER
	object_event 4, 5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_PEWTERSPEECHHOUSE_YOUNGSTER

.Text:
	text "TODO"
	done
