; yellow-import: generated sha1 8f049044fcdd9b1d11095654f18ae630f7ded073 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
Route16FlyHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_16, 9
	warp_event  3,  7, ROUTE_16, 9

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route16FlyHouseBrunetteGirlText, -1
	pokemon_event  6,  4, FEAROW, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, Route16FlyHouseFearowText, -1

	object_const_def
	const ROUTE16FLYHOUSE_BRUNETTE_GIRL
	const ROUTE16FLYHOUSE_FEAROW

Route16FlyHouseBrunetteGirlText:
	text "Oh, you found my"
	line "secret retreat!"

	para "Please don't tell"
	line "anyone I'm here."
	cont "I'll make it up"
	cont "to you with this!"
	prompt

Route16FlyHouseFearowText:
	text "Fearow: Kyueen!"
	done

Route16FlyHouseBrunetteGirlReceivedHM02Text:
	text "<PLAYER> received"
	line "HM02!@"
	text_end

Route16FlyHouseBrunetteGirlHM02ExplanationText:
	text "HM02 is Fly."
	line "It will take you"
	cont "back to any town."

	para "Put it to good"
	line "use!"
	done

Route16FlyHouseBrunetteGirlHM02NoRoomText:
	text "You don't have any"
	line "room for this."
	done
