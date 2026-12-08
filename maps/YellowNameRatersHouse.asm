YellowNameRatersHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_LAVENDER_TOWN, 6
	warp_event  3,  7, YELLOW_LAVENDER_TOWN, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_NAMERATERSHOUSE_NAME_RATER

.Text:
	text "TODO"
	done
