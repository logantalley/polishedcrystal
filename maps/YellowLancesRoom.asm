YellowLancesRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 24, 16, YELLOW_AGATHAS_ROOM, 3
	warp_event  5,  0, YELLOW_CHAMPIONS_ROOM, 1
	warp_event  6,  0, YELLOW_CHAMPIONS_ROOM, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 6, 1, SPRITE_LANCE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_LANCESROOM_LANCE, OPP_LANCE, 1

.Text:
	text "TODO"
	done
