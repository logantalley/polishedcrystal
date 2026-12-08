YellowSilphCo1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 10, 17, YELLOW_SAFFRON_CITY, 6
	warp_event 11, 17, YELLOW_SAFFRON_CITY, 6
	warp_event 26,  0, YELLOW_SILPH_CO_2F, 1
	warp_event 20,  0, YELLOW_SILPH_CO_ELEVATOR, 1
	warp_event 16, 10, YELLOW_SILPH_CO_3F, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO1F_LINK_RECEPTIONIST

.Text:
	text "TODO"
	done
