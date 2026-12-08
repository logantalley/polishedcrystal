YellowPokemonTower7F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  9, 16, YELLOW_POKEMON_TOWER_6F, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 10, 8, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONTOWER7F_JESSIE
	object_event 11, 8, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONTOWER7F_JAMES
	object_event 10, 3, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONTOWER7F_MR_FUJI

.Text:
	text "TODO"
	done
