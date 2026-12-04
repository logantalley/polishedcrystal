Route1_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event  9, 27, BGEVENT_JUMPTEXT, Route1SignText

	def_object_events
	object_event  5, 24, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route1Youngster1Script, -1
	object_event 15, 13, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route1Youngster2Text, -1

	object_const_def
	const ROUTE1_YOUNGSTER1
	const ROUTE1_YOUNGSTER2

Route1Youngster1Script:
	faceplayer
	checkevent EVENT_GOT_POTION_SAMPLE
	iftrue_jumptext Route1Youngster1AlsoGotPokeballsText
	opentext
	writetext Route1Youngster1MartSampleText
	verbosegiveitem POTION, iffalse_jumpopenedtext Route1Youngster1NoRoomText
	setevent EVENT_GOT_POTION_SAMPLE
	endtext

Route1Youngster1MartSampleText:
	text "Hi! I work at a"
	line "#mon Mart."

	para "It's a convenient"
	line "shop, so please"
	cont "visit us in"
	cont "Viridian City."

	para "I know, I'll give"
	line "you a sample!"
	cont "Here you go!"
	prompt

Route1Youngster2Text:
	text "See those ledges"
	line "along the road?"

	para "It's a bit scary,"
	line "but you can jump"
	cont "from them."

	para "You can get back"
	line "to Pallet Town"
	cont "quicker that way."
	done

Route1SignText:
	text "Route 1"
	line "Pallet Town -"
	cont "Viridian City"
	done

Route1Youngster1AlsoGotPokeballsText:
	text "We also carry"
	line "# BALLs for"
	cont "catching #mon!"
	done

Route1Youngster1NoRoomText:
	text "You have too much"
	line "stuff with you!"
	done
