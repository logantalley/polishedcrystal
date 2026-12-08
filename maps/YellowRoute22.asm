YellowRoute22_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  8,  5, YELLOW_ROUTE_22_GATE, 1

	def_coord_events

	def_bg_events
	bg_event  7, 11, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE22_POKEMON_LEAGUE_SIGN

	def_object_events
	object_event 25, 5, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE22_RIVAL1
	object_event 25, 5, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE22_RIVAL2

.Text:
	text "TODO"
	done
