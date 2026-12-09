BluesHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/BluesHouse.asm"

	def_coord_events

	def_bg_events
	bg_event 0, 1, BGEVENT_JUMPSTD, picturebookshelf
	bg_event 1, 1, BGEVENT_JUMPSTD, picturebookshelf
	bg_event 7, 1, BGEVENT_JUMPSTD, picturebookshelf

	def_object_events
	object_event 2, 3, SPRITE_DAISY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, BluesHouseDaisyScript, EVENT_HIDE_DAISY_SITTING
	object_event 6, 4, SPRITE_DAISY, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, BluesHouseDaisyWalkingText, EVENT_HIDE_DAISY_WALKING
	object_event 3, 3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, BluesHouseTownMapText, EVENT_HIDE_TOWN_MAP

	object_const_def
	const_skip 2
	const BLUESHOUSE_TOWN_MAP

; M7: Yellow's Town Map; until then PC's Pokégear map card stands in.
BluesHouseDaisyScript: ; sits facing the table
	checkevent EVENT_GOT_TOWN_MAP
	iftrue_jumptext BluesHouseDaisyUseMapText
	checkevent EVENT_GOT_POKEDEX
	iffalse_jumptext BluesHouseDaisyRivalAtLabText
	opentext
	writetext BluesHouseDaisyOfferMapText
	promptbutton
	givespecialitem MAP_CARD
	setflag ENGINE_POKEGEAR
	setflag ENGINE_MAP_CARD
	setevent EVENT_GOT_TOWN_MAP
	disappear BLUESHOUSE_TOWN_MAP
	endtext

BluesHouseDaisyRivalAtLabText:
	text "Hi <PLAYER>!"
	line "<RIVAL> is out at"
	cont "Grandpa's lab."
	done

BluesHouseDaisyOfferMapText:
	text "Grandpa asked you"
	line "to run an errand?"
	cont "Here, this will"
	cont "help you!"
	done

BluesHouseDaisyUseMapText:
	text "Use the TOWN MAP"
	line "to find out where"
	cont "you are."
	done

BluesHouseDaisyWalkingText:
	text "Spending time"
	line "with your POKéMON"
	cont "makes them more"
	cont "friendly to you."
	done

BluesHouseTownMapText:
	text "It's a big map!"
	line "This is useful!"
	done
