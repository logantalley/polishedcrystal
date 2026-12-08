YellowSilphCo11F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  9,  0, YELLOW_SILPH_CO_10F, 2
	warp_event 13,  0, YELLOW_SILPH_CO_ELEVATOR, 1
	warp_event  5,  5, YELLOW_SILPH_CO_11F, -1
	warp_event  3,  2, YELLOW_SILPH_CO_7F, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 7, 5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO11F_SILPH_PRESIDENT
	object_event 10, 5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO11F_BEAUTY
	object_event 6, 9, SPRITE_GIOVANNI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO11F_GIOVANNI, OPP_GIOVANNI, 2
	object_event 2, 8, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO11F_JAMES
	object_event 15, 9, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO11F_ROCKET, OPP_ROCKET, 40
	object_event 3, 8, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO11F_JESSIE

.Text:
	text "TODO"
	done
