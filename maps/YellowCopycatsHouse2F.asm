YellowCopycatsHouse2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  1, YELLOW_COPYCATS_HOUSE_1F, 3

	def_coord_events

	def_bg_events
	bg_event  3,  5, BGEVENT_JUMPTEXT, .Text ; TEXT_COPYCATSHOUSE2F_SNES
	bg_event  0,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_COPYCATSHOUSE2F_PC

	def_object_events
	object_event 4, 3, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_COPYCATSHOUSE2F_COPYCAT
	pokemon_event 4, 6, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .Text, -1 ; TEXT_COPYCATSHOUSE2F_DODUO
	pokemon_event 5, 1, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Text, -1 ; TEXT_COPYCATSHOUSE2F_MONSTER
	pokemon_event 2, 0, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .Text, -1 ; TEXT_COPYCATSHOUSE2F_BIRD
	object_event 1, 6, SPRITE_CLEFAIRY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_COPYCATSHOUSE2F_FAIRY

.Text:
	text "TODO"
	done
