; yellow-import: generated sha1 f6a8c1ec4786faa0f760a011140abb95b2f3e80c (edit freely; any edit keeps --apply from overwriting it)
PewterSpeechHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, PEWTER_CITY, 6
	warp_event  3,  7, PEWTER_CITY, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterSpeechHouseGamblerText, -1
	object_event  4,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterSpeechHouseYoungsterText, -1

	object_const_def
	const PEWTERSPEECHHOUSE_GAMBLER
	const PEWTERSPEECHHOUSE_YOUNGSTER

PewterSpeechHouseGamblerText:
	text "#mon learn new"
	line "techniques as"
	cont "they grow!"

	para "But, some moves"
	line "must be taught by"
	cont "the trainer!"
	done

PewterSpeechHouseYoungsterText:
	text "#mon become"
	line "easier to catch"
	cont "when they are"
	cont "hurt or asleep!"

	para "But, it's not a"
	line "sure thing!"
	done
