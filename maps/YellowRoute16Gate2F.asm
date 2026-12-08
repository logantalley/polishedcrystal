YellowRoute16Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, YELLOW_ROUTE_16_GATE_1F, 9

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE16GATE2F_LEFT_BINOCULARS
	bg_event  6,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE16GATE2F_RIGHT_BINOCULARS

	def_object_events
	object_event 4, 2, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE16GATE2F_LITTLE_BOY
	object_event 2, 5, SPRITE_TWIN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE16GATE2F_LITTLE_GIRL

.Text:
	text "TODO"
	done
