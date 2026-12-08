YellowLoreleisRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, YELLOW_INDIGO_PLATEAU_LOBBY, 3
	warp_event  5, 11, YELLOW_INDIGO_PLATEAU_LOBBY, 3
	warp_event  4,  0, YELLOW_BRUNOS_ROOM, 1
	warp_event  5,  0, YELLOW_BRUNOS_ROOM, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_LORELEI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_LORELEISROOM_LORELEI, OPP_LORELEI, 1

.Text:
	text "TODO"
	done
