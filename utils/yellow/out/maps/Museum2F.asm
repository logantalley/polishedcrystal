; yellow-import: generated sha1 8f608c703b2d4dc1541c48627e7b11acd4fdb01a (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
Museum2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, MUSEUM_1F, 5

	def_coord_events

	def_bg_events
	bg_event 11,  2, BGEVENT_JUMPTEXT, Museum2FSpaceShuttleSignText
	bg_event  2,  5, BGEVENT_JUMPTEXT, Museum2FMoonStoneSignText

	def_object_events
	object_event  1,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum2FYoungsterText, -1
	object_event  0,  5, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum2FGrampsText, -1
	object_event  7,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum2FScientistText, -1
	object_event 11,  5, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum2FBrunetteGirlText, -1
	object_event 12,  5, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum2FHikerTodoText, -1

	object_const_def
	const MUSEUM2F_YOUNGSTER
	const MUSEUM2F_GRAMPS
	const MUSEUM2F_SCIENTIST
	const MUSEUM2F_BRUNETTE_GIRL
	const MUSEUM2F_HIKER

Museum2FYoungsterText:
	text "Moon Stone?"

	para "What's so special"
	line "about it?"
	done

Museum2FGrampsText:
	text "July 20, 1969!"

	para "The 1st lunar"
	line "landing!"

	para "I bought a color"
	line "TV to watch it!"
	done

Museum2FScientistText:
	text "We have a space"
	line "exhibit now."
	done

Museum2FBrunetteGirlText:
	text "I want a Pikachu!"
	line "It's so cute!"

	para "I asked my Daddy"
	line "to catch me one!"
	done

Museum2FHikerTodoText:
	; TODO(yellow): placeholder; code (no recognisable calls)
	text "…"
	done

Museum2FSpaceShuttleSignText:
	text "Space Shuttle"
	line "Columbia"
	done

Museum2FMoonStoneSignText:
	text "Meteorite that"
	line "fell on Mt.Moon."
	cont "(Moon Stone?)"
	done

Museum2FHikerText1:
	text "Yeah, a Pikachu"
	line "soon, I promise!"
	done

Museum2FHikerText2:
	text "Your Pikachu looks"
	line "untamed."
	cont "May I have it for"
	cont "my daughter?"
	done

Museum2FHikerText3:
	text "I'd like to get"
	line "that Pikachu off"
	cont "you, but it's too"
	cont "attached to you."
	done
