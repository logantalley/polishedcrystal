YellowRoute12Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, YELLOW_ROUTE_12_GATE_1F, 5

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE12GATE2F_LEFT_BINOCULARS
	bg_event  6,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE12GATE2F_RIGHT_BINOCULARS

	def_object_events
	object_event 3, 4, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE12GATE2F_BRUNETTE_GIRL

.Text:
	text "TODO"
	done
