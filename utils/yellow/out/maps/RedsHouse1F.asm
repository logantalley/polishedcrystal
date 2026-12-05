; yellow-import: generated sha1 ad78aa0ec85cfffac313bc8eb94f3d45d0856eb7 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
RedsHouse1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, PALLET_TOWN, 1
	warp_event  3,  7, PALLET_TOWN, 1
	warp_event  7,  1, REDS_HOUSE_2F, 1

	def_coord_events

	def_bg_events
	bg_event  3,  1, BGEVENT_READ, RedsHouse1FTVScript

	def_object_events
	object_event  5,  4, SPRITE_REDS_MOM, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RedsHouse1FMomWakeUpText, -1

	object_const_def
	const REDSHOUSE1F_MOM

RedsHouse1FTVScript:
; TODO(yellow): scripted in Yellow (RedsHouse1FTVText): callfar RedsHouse1FPrintTVText; text .WrongSideText; jp .got_text; text .StandByMeMovieText; text _RedsHouse1FTVStandByMeMovieText; text _RedsHouse1FTVWrongSideText
	jumptext RedsHouse1FTVStandByMeMovieText

RedsHouse1FMomWakeUpText:
	text "Mom: Right."
	line "All boys leave"
	cont "home someday."
	cont "It said so on TV."

	para "Prof.Oak, next"
	line "door, is looking"
	cont "for you."
	done

RedsHouse1FTVStandByMeMovieText:
	text "There's a movie"
	line "on TV. Four boys"
	cont "are walking on"
	cont "railroad tracks."

	para "I better go too."
	done

RedsHouse1FMomYouShouldRestText:
	text "Mom: <PLAYER>, if"
	line "you drive your"
	cont "#mon too hard,"
	cont "they'll dislike"
	cont "you."

	para "You should take a"
	line "rest."
	prompt

RedsHouse1FMomLookingGreatText:
	text "Mom: Oh good!"
	line "You and your"
	cont "#mon are"
	cont "looking great!"
	cont "Take care now!"
	done

RedsHouse1FTVWrongSideText:
	text "Oops, wrong side."
	done
