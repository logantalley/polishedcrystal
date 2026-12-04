BluesHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, BluesHouseEnteredCallback

	def_warp_events
	warp_event  2,  7, PALLET_TOWN, 2
	warp_event  3,  7, PALLET_TOWN, 2

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  1,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  7,  1, BGEVENT_JUMPSTD, difficultbookshelf

	def_object_events
	object_event  2,  3, SPRITE_DAISY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, BluesHouseDaisySittingScript, EVENT_TOGGLE_DAISY_SITTING
	object_event  6,  4, SPRITE_DAISY, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, BluesHouseDaisyWalkingText, EVENT_TOGGLE_DAISY_WALKING
	object_event  3,  3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, BluesHouseTownMapText, EVENT_TOGGLE_TOWN_MAP

	object_const_def
	const BLUESHOUSE_DAISY1
	const BLUESHOUSE_DAISY2
	const BLUESHOUSE_TOWN_MAP

BluesHouseEnteredCallback:
	setevent EVENT_ENTERED_BLUES_HOUSE
	endcallback

BluesHouseDaisySittingScript:
	faceplayer
	checkevent EVENT_GOT_TOWN_MAP
	iftrue_jumptext BluesHouseDaisyUseMapText
	checkevent EVENT_GOT_POKEDEX
	iffalse_jumptext BluesHouseDaisyRivalAtLabText
	opentext
	writetext BluesHouseDaisyOfferMapText
	; Yellow's Town Map is PC's Map Card (special item)
	givespecialitem MAP_CARD
	setflag ENGINE_MAP_CARD
	closetext
	disappear BLUESHOUSE_TOWN_MAP
	setevent EVENT_GOT_TOWN_MAP
	end

BluesHouseDaisyWalkingText:
	text "Spending time"
	line "with your #mon"
	cont "makes them more"
	cont "friendly to you."
	done

BluesHouseTownMapText:
	text "It's a big map!"
	line "This is useful!"
	done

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
	prompt

BluesHouseDaisyBagFullText:
	text "You have too much"
	line "stuff with you."
	done

BluesHouseDaisyUseMapText:
	text "Use the Town Map"
	line "to find out where"
	cont "you are."
	done
