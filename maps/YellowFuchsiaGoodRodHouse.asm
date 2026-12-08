YellowFuchsiaGoodRodHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  0, YELLOW_FUCHSIA_CITY, 9
	warp_event  2,  7, YELLOW_FUCHSIA_CITY, 8
	warp_event  3,  7, YELLOW_FUCHSIA_CITY, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_FUCHSIAGOODRODHOUSE_FISHING_GURU

.Text:
	text "TODO"
	done
