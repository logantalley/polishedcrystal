YellowVermilionTradeHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_VERMILION_CITY, 8
	warp_event  3,  7, YELLOW_VERMILION_CITY, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VERMILIONTRADEHOUSE_GENTLEMAN

.Text:
	text "TODO"
	done
