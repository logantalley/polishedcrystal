YellowHallOfFame_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, YELLOW_CHAMPIONS_ROOM, 3
	warp_event  5,  7, YELLOW_CHAMPIONS_ROOM, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_HALLOFFAME_OAK

.Text:
	text "TODO"
	done
