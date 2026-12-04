; yellow-import: generated sha1 fdbd4a478093aa03d822753059c9e8e89dfa8e8d (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 4 item(s); see utils/yellow/README.md
CeladonMansionRoofHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CELADON_MANSION_ROOF, 3
	warp_event  3,  7, CELADON_MANSION_ROOF, 3

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_READ, CeladonMansionRoofHouseHiddenPrintBlackboardLinkCableTextScript
	bg_event  4,  0, BGEVENT_READ, CeladonMansionRoofHouseHiddenPrintBlackboardLinkCableText_2Script
	bg_event  3,  4, BGEVENT_READ, CeladonMansionRoofHouseHiddenPrintNotebookTextScript

	def_object_events
	object_event  2,  2, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMansionRoofHouseHikerText, -1
	object_event  4,  3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_COMMAND, jumptext, CeladonMansionRoofHouseEeveePokeballTodoText, EVENT_TOGGLE_CELADON_MANSION_EEVEE_GIFT

	object_const_def
	const CELADONMANSION_ROOF_HOUSE_HIKER
	const CELADONMANSION_ROOF_HOUSE_EEVEE_POKEBALL

CeladonMansionRoofHouseHiddenPrintBlackboardLinkCableTextScript:
; TODO(yellow): hidden event PrintBlackboardLinkCableText, LinkCableHelp
	end

CeladonMansionRoofHouseHiddenPrintBlackboardLinkCableText_2Script:
; TODO(yellow): hidden event PrintBlackboardLinkCableText, LinkCableHelp
	end

CeladonMansionRoofHouseHiddenPrintNotebookTextScript:
; TODO(yellow): hidden event PrintNotebookText, TMNotebook
	jumptext TMNotebook

CeladonMansionRoofHouseHikerText:
	text "I know everything"
	line "about the world"
	cont "of #mon in"
	cont "your Game Boy!"

	para "Get together with"
	line "your friends and"
	cont "trade #mon!"
	done

CeladonMansionRoofHouseEeveePokeballTodoText:
	; TODO(yellow): placeholder; gives mon EEVEE, 25; hideobject TOGGLE_CELADON_MANSION_EEVEE_GIFT
	text "…"
	done

TMNotebook:
	text "It's a pamphlet"
	line "on TMs."

	para "..."

	para "There are 50 TMs"
	line "in all."

	para "There are also 5"
	line "HMs that can be"
	cont "used repeatedly."

	para "Silph Co.@"
	text_end
	text_promptbutton
	text_end
