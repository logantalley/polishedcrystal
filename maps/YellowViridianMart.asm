YellowViridianMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, YELLOW_VIRIDIAN_CITY, 2
	warp_event  4,  7, YELLOW_VIRIDIAN_CITY, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VIRIDIANMART_CLERK
	object_event 5, 5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VIRIDIANMART_YOUNGSTER
	object_event 3, 3, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VIRIDIANMART_COOLTRAINER_M

.Text:
	text "TODO"
	done
