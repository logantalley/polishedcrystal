; yellow-import: generated sha1 fff579a7750c2095fc43c5c09c8e6f045fc25f3f (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
ViridianSchoolHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, VIRIDIAN_CITY, 3
	warp_event  3,  7, VIRIDIAN_CITY, 3

	def_coord_events

	def_bg_events
	bg_event  3,  4, BGEVENT_READ, ViridianSchoolHouseHiddenPrintNotebookTextScript
	bg_event  3,  0, BGEVENT_READ, ViridianSchoolHouseHiddenPrintBlackboardLinkCableTextScript

	def_object_events
	object_event  3,  5, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianSchoolHouseBrunetteGirlText, -1
	object_event  4,  1, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianSchoolHouseCooltrainerFText, -1
	object_event  4,  5, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianSchoolHouseLittleGirlText, -1

	object_const_def
	const VIRIDIANSCHOOLHOUSE_BRUNETTE_GIRL
	const VIRIDIANSCHOOLHOUSE_COOLTRAINER_F
	const VIRIDIANSCHOOLHOUSE_LITTLE_GIRL

ViridianSchoolHouseHiddenPrintNotebookTextScript:
; TODO(yellow): hidden event PrintNotebookText, ViridianSchoolNotebook
	end

ViridianSchoolHouseHiddenPrintBlackboardLinkCableTextScript:
; TODO(yellow): hidden event PrintBlackboardLinkCableText, ViridianSchoolBlackboard
	end

ViridianSchoolHouseBrunetteGirlText:
	text "Whew! I'm trying"
	line "to memorize all"
	cont "my notes."
	done

ViridianSchoolHouseCooltrainerFText:
	text "Okay!"

	para "Be sure to read"
	line "the blackboard"
	cont "carefully!"
	done

ViridianSchoolHouseLittleGirlText:
	text "Sis says #mon"
	line "will become tame"
	cont "if you treat them"
	cont "nicely."
	done
