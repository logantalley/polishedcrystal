CeladonMansionRoofHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CELADON_MANSION_ROOF, 3
	warp_event  3,  7, CELADON_MANSION_ROOF, 3

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_UP, CeladonMansionRoofHouseBlackboardScript
	bg_event  4,  0, BGEVENT_UP, CeladonMansionRoofHouseBlackboardScript
	bg_event  3,  4, BGEVENT_JUMPTEXT, TMNotebook

	def_object_events
	object_event  2,  2, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMansionRoofHouseHikerText, -1
	object_event  4,  3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, CeladonMansionRoofHouseEeveeScript, EVENT_TOGGLE_CELADON_MANSION_EEVEE_GIFT

	object_const_def
	const CELADONMANSION_ROOF_HOUSE_HIKER
	const CELADONMANSION_ROOF_HOUSE_EEVEE_POKEBALL

CeladonMansionRoofHouseBlackboardScript:
	; Yellow's LinkCableHelp lets you pick a heading; here they are read in turn
	opentext
	writetext CeladonMansionRoofHouseLinkCableHelpText
	writetext CeladonMansionRoofHouseLinkCableInfoText1
	writetext CeladonMansionRoofHouseLinkCableInfoText2
	writetext CeladonMansionRoofHouseLinkCableInfoText3
	endtext

CeladonMansionRoofHouseEeveeScript:
	givepoke EEVEE, 25
	iffalsefwd .no_room
	disappear CELADONMANSION_ROOF_HOUSE_EEVEE_POKEBALL
.no_room
	end

CeladonMansionRoofHouseLinkCableHelpText:
	text "Trainer Tips"

	para "Using a Game Link"
	line "Cable"
	prompt

CeladonMansionRoofHouseLinkCableInfoText1:
	text "When you have"
	line "linked your Game"
	cont "Boy with another"
	cont "Game Boy, talk to"
	cont "the attendant on"
	cont "the right in any"
	cont "#mon Center."
	prompt

CeladonMansionRoofHouseLinkCableInfoText2:
	text "Colosseum lets"
	line "you play against"
	cont "a friend."
	prompt

CeladonMansionRoofHouseLinkCableInfoText3:
	text "Trade Center is"
	line "used for trading"
	cont "#mon."
	prompt

CeladonMansionRoofHouseHikerText:
	text "I know everything"
	line "about the world"
	cont "of #mon in"
	cont "your Game Boy!"

	para "Get together with"
	line "your friends and"
	cont "trade #mon!"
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

	para "Silph Co."
	done
