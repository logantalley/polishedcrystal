SafariZoneGate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SafariZoneGate.asm"

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_ITEM + NUGGET, EVENT_SAFARI_ZONE_GATE_HIDDEN_NUGGET ; HiddenItems

	def_object_events
	object_event 6, 2, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SafariZoneWorker1Text, -1 ; TEXT_SAFARIZONEGATE_SAFARI_ZONE_WORKER1
	object_event 1, 4, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Worker2Script, -1 ; TEXT_SAFARIZONEGATE_SAFARI_ZONE_WORKER2

.SafariZoneWorker1Text:
	text "Welcome to the"
	line "SAFARI ZONE!"
	done

.Worker2Script:
	ask .FirstTimeText, .ExplanationText, .RegularText

.FirstTimeText:
	text "Hi! Is it your"
	line "first time here?"
	done

.ExplanationText:
	text "SAFARI ZONE has 4"
	line "zones in it."

	para "Each zone has"
	line "different kinds"
	cont "of POKéMON. Use"
	cont "SAFARI BALLs to"
	cont "catch them!"

	para "When you run out"
	line "of time or SAFARI"
	cont "BALLs, it's game"
	cont "over for you!"

	para "Before you go,"
	line "open an unused"
	cont "POKéMON BOX so"
	cont "there's room for"
	cont "new POKéMON!"
	done

.RegularText:
	text "Sorry, you're a"
	line "regular here!"
	done
