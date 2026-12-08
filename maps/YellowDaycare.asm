YellowDaycare_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_ROUTE_5, 5
	warp_event  3,  7, YELLOW_ROUTE_5, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_DAYCARE_GENTLEMAN

.Text:
	text "TODO"
	done
