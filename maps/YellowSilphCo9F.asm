YellowSilphCo9F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 14,  0, YELLOW_SILPH_CO_10F, 1
	warp_event 16,  0, YELLOW_SILPH_CO_8F, 1
	warp_event 18,  0, YELLOW_SILPH_CO_ELEVATOR, 1
	warp_event  9,  3, YELLOW_SILPH_CO_3F, 8
	warp_event 17, 15, YELLOW_SILPH_CO_5F, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 14, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO9F_NURSE
	object_event 2, 4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO9F_ROCKET1, OPP_ROCKET, 37
	object_event 21, 13, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO9F_SCIENTIST, OPP_SCIENTIST, 10
	object_event 13, 16, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO9F_ROCKET2, OPP_ROCKET, 38

.Text:
	text "TODO"
	done
