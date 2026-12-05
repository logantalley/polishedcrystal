; yellow-import: generated sha1 29f8f3df77bef25a519f80dea8964a19a1e10f5e (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
MrPsychicsHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SAFFRON_CITY, 8
	warp_event  3,  7, SAFFRON_CITY, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, MrPsychicsHouseMrPsychicYouWantedThisText, -1

	object_const_def
	const MRPSYCHICSHOUSE_MR_PSYCHIC

MrPsychicsHouseMrPsychicYouWantedThisText:
	text "...Wait! Don't"
	line "say a word!"

	para "You wanted this!"
	prompt

MrPsychicsHouseMrPsychicReceivedTM29Text:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

MrPsychicsHouseMrPsychicTM29ExplanationText:
	text "TM29 is Psychic!"

	para "It can lower the"
	line "target's Special"
	cont "abilities."
	done

MrPsychicsHouseMrPsychicTM29NoRoomText:
	text "Where do you plan"
	line "to put this?"
	done
