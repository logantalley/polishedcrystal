YellowCinnabarLabMetronomeRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_CINNABAR_LAB, 4
	warp_event  3,  7, YELLOW_CINNABAR_LAB, 4

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_JUMPTEXT, .Text ; TEXT_CINNABARLABMETRONOMEROOM_PC_KEYBOARD
	bg_event  1,  4, BGEVENT_JUMPTEXT, .Text ; TEXT_CINNABARLABMETRONOMEROOM_PC_MONITOR
	bg_event  2,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_CINNABARLABMETRONOMEROOM_AMBER_PIPE

	def_object_events
	object_event 7, 2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CINNABARLABMETRONOMEROOM_SCIENTIST1
	object_event 2, 3, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CINNABARLABMETRONOMEROOM_SCIENTIST2

.Text:
	text "TODO"
	done
