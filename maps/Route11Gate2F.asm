Route11Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route11Gate2F.asm"

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_UP, .LeftBinocularsScript ; TEXT_ROUTE11GATE2F_LEFT_BINOCULARS
	bg_event  6,  2, BGEVENT_UP, .RightBinocularsScript ; TEXT_ROUTE11GATE2F_RIGHT_BINOCULARS

	def_object_events
	object_event 4, 2, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, trade, NPC_TRADE_GURIO, -1 ; TEXT_ROUTE11GATE2F_YOUNGSTER
	object_event 2, 6, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .AideScript, -1 ; TEXT_ROUTE11GATE2F_OAKS_AIDE

.AideScript:
	oaks_aide 30, verbosegivekeyitem, ITEMFINDER, "ITEMFINDER", EVENT_GOT_ITEMFINDER

.AfterText:
	text "There are items on"
	line "the ground that"
	cont "can't be seen."

	para "ITEMFINDER will"
	line "detect an item"
	cont "close to you."

	para "It can't pinpoint"
	line "it, so you have"
	cont "to look yourself!"
	done

.LeftBinocularsScript:
	checkevent EVENT_BEAT_ROUTE12_SNORLAX
	iftrue_jumptext .NoSnorlaxText
	jumpthistext

	text "Looked into the"
	line "binoculars."

	para "A big POKéMON is"
	line "asleep on a road!"
	done

.NoSnorlaxText:
	text "Looked into the"
	line "binoculars."

	para "It's a beautiful"
	line "view!"
	done

.RightBinocularsScript:
	jumpthistext

	text "Looked into the"
	line "binoculars."

	para "The only way to"
	line "get from CERULEAN"
	cont "CITY to LAVENDER"
	cont "is by way of the"
	cont "ROCK TUNNEL."
	done
