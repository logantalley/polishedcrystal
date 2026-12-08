YellowSSAnne3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  3, YELLOW_SS_ANNE_BOW, 1
	warp_event 19,  3, YELLOW_SS_ANNE_2F, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event 9, 3, SPRITE_SAILOR, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNE3F_SAILOR

.Text:
	text "TODO"
	done
