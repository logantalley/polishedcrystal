YellowSaffronPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, YELLOW_SAFFRON_CITY, 7
	warp_event  4,  7, YELLOW_SAFFRON_CITY, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFFRONPOKECENTER_NURSE
	object_event 5, 5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFFRONPOKECENTER_BEAUTY
	object_event 8, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFFRONPOKECENTER_GENTLEMAN
	object_event 11, 2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFFRONPOKECENTER_LINK_RECEPTIONIST
	pokemon_event 4, 1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Text, -1 ; TEXT_SAFFRONPOKECENTER_CHANSEY

.Text:
	text "TODO"
	done
