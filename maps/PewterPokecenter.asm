PewterPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, PEWTER_CITY, 7
	warp_event  4,  7, PEWTER_CITY, 7

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_LEFT, PewterPokecenterBenchGuyScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event 11,  7, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterPokecenterGentlemanText, -1
	object_event  1,  3, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, JIGGLYPUFF, -1, PAL_MON_PINK, OBJECTTYPE_SCRIPT, NO_FORM, PewterPokecenterJigglypuffScript, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterPokecenterLinkReceptionistTodoText, -1
	object_event  4,  3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterPokecenterText3, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, PewterPokecenterChanseyTodoText, -1

	object_const_def
	const PEWTERPOKECENTER_NURSE
	const PEWTERPOKECENTER_GENTLEMAN
	const PEWTERPOKECENTER_JIGGLYPUFF
	const PEWTERPOKECENTER_LINK_RECEPTIONIST
	const PEWTERPOKECENTER_COOLTRAINER_F
	const PEWTERPOKECENTER_CHANSEY

PewterPokecenterBenchGuyScript:
	jumpthistext

	text "Yawn!"

	para "When Jigglypuff"
	line "sings, #mon"
	cont "get drowsy…"

	para "…Me too…"
	line "Snore…"
	done

PewterPokecenterGentlemanText:
	text "What!?"

	para "Team Rocket is"
	line "at Mt.Moon? Huh?"
	cont "I'm on the phone!"

	para "Scram!"
	done

PewterPokecenterJigglypuffScript:
	; Yellow: Jigglypuff sings and the following Pikachu falls asleep
	showtext PewterPokecenterJigglypuffText
	playmusic MUSIC_JIGGLYPUFF_SONG
	special PikachuFallAsleep
	iffalsefwd .no_pikachu
	showemote EMOTE_SLEEP, LAST_TALKED, 30
.no_pikachu
	pause 150
	pause 150
	special RestartMapMusic
	end

PewterPokecenterJigglypuffText:
	text "Jigglypuff: Puu"
	line "pupuu!"
	done

PewterPokecenterLinkReceptionistTodoText:
	; TODO(yellow): link battles/trades live on PC's Pokecenter 2F, which
	; Yellow's Pokecenters have no stairs to; this is Yellow's "not linked" line
	text "This area is"
	line "reserved for 2"
	cont "friends who are"
	cont "linked by cable."
	done

PewterPokecenterText3:
	text "#mon Centers"
	line "are wonderful!"

	para "They heal #mon"
	line "completely."

	para "Even conditions"
	line "like sleep, burn,"
	cont "poison and others"
	cont "are cured."
	done

PewterPokecenterChanseyTodoText:
	text "Chansey: Chaaan"
	line "sey!"
	done
