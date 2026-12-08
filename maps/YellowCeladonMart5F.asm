YellowCeladonMart5F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 12,  1, YELLOW_CELADON_MART_ROOF, 1
	warp_event 16,  1, YELLOW_CELADON_MART_4F, 2
	warp_event  1,  1, YELLOW_CELADON_MART_ELEVATOR, 1

	def_coord_events

	def_bg_events
	bg_event 14,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMART5F_CURRENT_FLOOR_SIGN

	def_object_events
	object_event 14, 5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMART5F_GENTLEMAN
	object_event 2, 6, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMART5F_SAILOR
	object_event 5, 3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMART5F_CLERK1
	object_event 6, 3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMART5F_CLERK2

.Text:
	text "TODO"
	done
