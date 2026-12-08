YellowRedsHouse1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_PALLET_TOWN, 1
	warp_event  3,  7, YELLOW_PALLET_TOWN, 1
	warp_event  7,  1, YELLOW_REDS_HOUSE_2F, 1

	def_coord_events

	def_bg_events
	bg_event  3,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_REDSHOUSE1F_TV

	def_object_events
	object_event 5, 4, SPRITE_MOM, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_REDSHOUSE1F_MOM

.Text:
	text "TODO"
	done
