YellowRoute15Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, YELLOW_ROUTE_15_GATE_1F, 5

	def_coord_events

	def_bg_events
	bg_event  6,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE15GATE2F_BINOCULARS

	def_object_events
	object_event 4, 2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE15GATE2F_OAKS_AIDE

.Text:
	text "TODO"
	done
