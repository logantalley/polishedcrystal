; TODO(yellow): scripted — 10 item(s); see utils/yellow/README.md
Route19_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  9, SUMMER_BEACH_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 11, 11, BGEVENT_JUMPTEXT, Route19SignText

	def_object_events
	object_event  9,  7, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route19CooltrainerM1Script, -1 ; trainer SWIMMERM, TUCKER
	object_event 12,  9, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route19CooltrainerM2Script, -1 ; trainer SWIMMERM, JEROME
	object_event 13, 25, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route19Swimmer1Script, -1 ; trainer SWIMMERM, HAROLD
	object_event  4, 27, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route19Swimmer2Script, -1 ; trainer SWIMMERM, SWIMMERM_PAUL
	object_event 16, 31, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route19Swimmer3Script, -1 ; trainer SWIMMERM, SWIMMERM_QUINN
	object_event  9, 13, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route19Swimmer4Script, -1 ; trainer SWIMMERM, SWIMMERM_RAY
	object_event  8, 43, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route19Swimmer5Script, -1 ; trainer BEAUTY, NELL
	object_event 11, 43, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route19Swimmer6Script, -1 ; trainer BEAUTY, OPAL
	object_event  9, 42, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route19Swimmer7Script, -1 ; trainer SWIMMERM, SWIMMERM_REED
	object_event 10, 44, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route19Swimmer8Script, -1 ; trainer BEAUTY, PEG

	object_const_def
	const ROUTE19_COOLTRAINER_M1
	const ROUTE19_COOLTRAINER_M2
	const ROUTE19_SWIMMER1
	const ROUTE19_SWIMMER2
	const ROUTE19_SWIMMER3
	const ROUTE19_SWIMMER4
	const ROUTE19_SWIMMER5
	const ROUTE19_SWIMMER6
	const ROUTE19_SWIMMER7
	const ROUTE19_SWIMMER8

Route19CooltrainerM1Script:
; TODO(yellow): scripted in Yellow (Route19CooltrainerM1Text): code (no recognisable calls)
	end

Route19CooltrainerM2Script:
; TODO(yellow): scripted in Yellow (Route19CooltrainerM2Text): code (no recognisable calls)
	end

Route19Swimmer1Script:
; TODO(yellow): scripted in Yellow (Route19Swimmer1Text): code (no recognisable calls)
	end

Route19Swimmer2Script:
; TODO(yellow): scripted in Yellow (Route19Swimmer2Text): code (no recognisable calls)
	end

Route19Swimmer3Script:
; TODO(yellow): scripted in Yellow (Route19Swimmer3Text): code (no recognisable calls)
	end

Route19Swimmer4Script:
; TODO(yellow): scripted in Yellow (Route19Swimmer4Text): code (no recognisable calls)
	end

Route19Swimmer5Script:
; TODO(yellow): scripted in Yellow (Route19Swimmer5Text): code (no recognisable calls)
	end

Route19Swimmer6Script:
; TODO(yellow): scripted in Yellow (Route19Swimmer6Text): code (no recognisable calls)
	end

Route19Swimmer7Script:
; TODO(yellow): scripted in Yellow (Route19Swimmer7Text): code (no recognisable calls)
	end

Route19Swimmer8Script:
; TODO(yellow): scripted in Yellow (Route19Swimmer8Text): code (no recognisable calls)
	end

Route19SignText:
	text "Sea Route 19"
	line "Fuchsia City -"
	cont "Seafoam Islands"
	done

Route19CooltrainerM1BattleText:
	text "Have to warm up"
	line "before my swim!"
	done

Route19CooltrainerM1EndBattleText:
	text "All"
	line "warmed up!"
	prompt

Route19CooltrainerM1AfterBattleText:
	text "Thanks, kid! I'm"
	line "ready for a swim!"
	done

Route19CooltrainerM2BattleText:
	text "Wait! You'll have"
	line "a heart attack!"
	done

Route19CooltrainerM2EndBattleText:
	text "Ooh!"
	line "That's chilly!"
	prompt

Route19CooltrainerM2AfterBattleText:
	text "Watch out for"
	line "Tentacool!"
	done

Route19Swimmer1BattleText:
	text "I love swimming!"
	line "What about you?"
	done

Route19Swimmer1EndBattleText:
	text "Belly"
	line "flop!"
	prompt

Route19Swimmer1AfterBattleText:
	text "I can beat #mon"
	line "at swimming!"
	done

Route19Swimmer2BattleText:
	text "What's beyond the"
	line "horizon?"
	done

Route19Swimmer2EndBattleText:
	text "Glub!"
	prompt

Route19Swimmer2AfterBattleText:
	text "I see a couple of"
	line "islands!"
	done

Route19Swimmer3BattleText:
	text "I tried diving"
	line "for #mon, but"
	cont "it was a no go!"
	done

Route19Swimmer3EndBattleText:
	text "Help!"
	prompt

Route19Swimmer3AfterBattleText:
	text "You have to fish"
	line "for sea #mon!"
	done

Route19Swimmer4BattleText:
	text "I look at the"
	line "sea to forget!"
	done

Route19Swimmer4EndBattleText:
	text "Ooh!"
	line "Traumatic!"
	prompt

Route19Swimmer4AfterBattleText:
	text "I'm looking at the"
	line "sea to forget!"
	done

Route19Swimmer5BattleText:
	text "Oh, I just love"
	line "your ride! Can I"
	cont "have it if I win?"
	done

Route19Swimmer5EndBattleText:
	text "Oh!"
	line "I lost!"
	prompt

Route19Swimmer5AfterBattleText:
	text "It's still a long"
	line "way to go to"
	cont "Seafoam Islands."
	done

Route19Swimmer6BattleText:
	text "Swimming's great!"
	line "Sunburns aren't!"
	done

Route19Swimmer6EndBattleText:
	text "Shocker!"
	prompt

Route19Swimmer6AfterBattleText:
	text "My boy friend"
	line "wanted to swim to"
	cont "Seafoam Islands."
	done

Route19Swimmer7BattleText:
	text "These waters are"
	line "treacherous!"
	done

Route19Swimmer7EndBattleText:
	text "Ooh!"
	line "Dangerous!"
	prompt

Route19Swimmer7AfterBattleText:
	text "I got a cramp!"
	line "Glub, glub..."
	done

Route19Swimmer8BattleText:
	text "I swam here, but"
	line "I'm tired."
	done

Route19Swimmer8EndBattleText:
	text "I'm"
	line "exhausted..."
	prompt

Route19Swimmer8AfterBattleText:
	text "Lapras is so big,"
	line "it must keep you"
	cont "dry on water."
	done
