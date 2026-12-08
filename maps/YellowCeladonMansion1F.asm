YellowCeladonMansion1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, YELLOW_CELADON_CITY, 3
	warp_event  5, 11, YELLOW_CELADON_CITY, 3
	warp_event  4,  0, YELLOW_CELADON_CITY, 5
	warp_event  7,  1, YELLOW_CELADON_MANSION_2F, 2
	warp_event  2,  1, YELLOW_CELADON_MANSION_2F, 3

	def_coord_events

	def_bg_events
	bg_event  4,  9, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMANSION1F_MANAGERS_SUITE_SIGN

	def_object_events
	pokemon_event 0, 5, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Text, -1 ; TEXT_CELADONMANSION1F_MEOWTH
	object_event 1, 5, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMANSION1F_GRANNY
	object_event 1, 8, SPRITE_CLEFAIRY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMANSION1F_CLEFAIRY
	pokemon_event 4, 4, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Text, -1 ; TEXT_CELADONMANSION1F_NIDORANF

.Text:
	text "TODO"
	done
