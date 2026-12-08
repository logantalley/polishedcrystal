YellowViridianSchoolHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_VIRIDIAN_CITY, 3
	warp_event  3,  7, YELLOW_VIRIDIAN_CITY, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VIRIDIANSCHOOLHOUSE_BRUNETTE_GIRL
	object_event 4, 1, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VIRIDIANSCHOOLHOUSE_COOLTRAINER_F
	object_event 4, 5, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VIRIDIANSCHOOLHOUSE_LITTLE_GIRL

.Text:
	text "TODO"
	done
