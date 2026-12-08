YellowBillsHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_ROUTE_25, 1
	warp_event  3,  7, YELLOW_ROUTE_25, 1

	def_coord_events

	def_bg_events

	def_object_events
	pokemon_event 6, 5, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Text, -1 ; TEXT_BILLSHOUSE_BILL_POKEMON
	object_event 4, 4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_BILLSHOUSE_BILL_SS_TICKET
	object_event 6, 5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_BILLSHOUSE_BILL_CHECK_OUT_MY_RARE_POKEMON

.Text:
	text "TODO"
	done
