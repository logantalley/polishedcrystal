; yellow-import: generated sha1 d14b5aa9214bc72e278ec25706cfe27f4ac54427 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 4 item(s); see utils/yellow/README.md
PalletTown_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PalletTownFlyPoint

	def_warp_events
	warp_event  5,  5, REDS_HOUSE_1F, 1
	warp_event 13,  5, BLUES_HOUSE, 1
	warp_event 12, 11, OAKS_LAB, 2

	def_coord_events

	def_bg_events
	bg_event 13, 13, BGEVENT_JUMPTEXT, PalletTownOaksLabSignText
	bg_event  7,  9, BGEVENT_READ, PalletTownSignScript
	bg_event  3,  5, BGEVENT_JUMPTEXT, PalletTownPlayersHouseSignText
	bg_event 11,  5, BGEVENT_JUMPTEXT, PalletTownRivalsHouseSignText

	def_object_events
	object_event 10,  4, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PalletTownOakHeyWaitDontGoOutText, EVENT_TOGGLE_PALLET_TOWN_OAK
	object_event  3,  8, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PalletTownGirlText, -1
	object_event 11, 14, SPRITE_FISHER, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PalletTownFisherText, -1

	object_const_def
	const PALLETTOWN_OAK
	const PALLETTOWN_GIRL
	const PALLETTOWN_FISHER

PalletTownFlyPoint:
	setflag ENGINE_FLYPOINT_PALLET
	endcallback

PalletTownSignScript:
; TODO(yellow): scripted in Yellow (PalletTownSignText): text .Text; text _PalletTownSignText
	jumptext PalletTownSignText

PalletTownOakHeyWaitDontGoOutText:
	text "Oak: Hey! Wait!"
	line "Don't go out!@"
	text_end

PalletTownGirlText:
	text "I'm raising"
	line "#mon too!"

	para "When they get"
	line "strong, they can"
	cont "protect me!"
	done

PalletTownFisherText:
	text "Technology is"
	line "incredible!"

	para "You can now store"
	line "and recall items"
	cont "and #mon as"
	cont "data via PC!"
	done

PalletTownOaksLabSignText:
	text "Oak #mon"
	line "Research Lab"
	done

PalletTownSignText:
	text "Pallet Town"
	line "Shades of your"
	cont "journey await!"
	done

PalletTownPlayersHouseSignText:
	text "<PLAYER>'s house "
	done

PalletTownRivalsHouseSignText:
	text "<RIVAL>'s house "
	done

PalletTownOakThatWasCloseText:
	text "Oak: That was"
	line "close!"

	para "Wild #mon live"
	line "in tall grass!"
	done

PalletTownOakWhewText:
	text "Oak: Whew..."
	done

PalletTownOakComeWithMe:
	text "Oak: A #mon can"
	line "appear anytime in"
	cont "tall grass."

	para "You need your own"
	line "#mon for your"
	cont "protection."
	cont "I know!"

	para "Here, come with"
	line "me!"
	done
