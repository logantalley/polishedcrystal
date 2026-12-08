YellowCinnabarLabFossilRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_CINNABAR_LAB, 5
	warp_event  3,  7, YELLOW_CINNABAR_LAB, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CINNABARLABFOSSILROOM_SCIENTIST1
	object_event 7, 6, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CINNABARLABFOSSILROOM_SCIENTIST2

.Text:
	text "TODO"
	done
