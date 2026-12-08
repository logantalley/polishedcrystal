YellowCeladonMartRoof_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 15,  2, YELLOW_CELADON_MART_5F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMARTROOF_VENDING_MACHINE1
	bg_event 11,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMARTROOF_VENDING_MACHINE2
	bg_event 12,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMARTROOF_VENDING_MACHINE3
	bg_event 13,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMARTROOF_CURRENT_FLOOR_SIGN

	def_object_events
	object_event 10, 4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMARTROOF_SUPER_NERD
	object_event 5, 5, SPRITE_TWIN, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMARTROOF_LITTLE_GIRL

.Text:
	text "TODO"
	done
