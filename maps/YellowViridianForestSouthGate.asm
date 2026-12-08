YellowViridianForestSouthGate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  0, YELLOW_VIRIDIAN_FOREST, 4
	warp_event  5,  0, YELLOW_VIRIDIAN_FOREST, 4
	warp_event  4,  7, YELLOW_ROUTE_2, 6
	warp_event  5,  7, YELLOW_ROUTE_2, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event 8, 4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VIRIDIANFORESTSOUTHGATE_GIRL
	object_event 2, 4, SPRITE_TWIN, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VIRIDIANFORESTSOUTHGATE_LITTLE_GIRL

.Text:
	text "TODO"
	done
