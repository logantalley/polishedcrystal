; TODO(yellow): scripted — 11 item(s); see utils/yellow/README.md
Route15_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  8, ROUTE_15_GATE_1F, 1
	warp_event  7,  9, ROUTE_15_GATE_1F, 1
	warp_event 14,  8, ROUTE_15_GATE_1F, 3
	warp_event 14,  9, ROUTE_15_GATE_1F, 3

	def_coord_events

	def_bg_events
	bg_event 39,  9, BGEVENT_JUMPTEXT, Route15SignText

	def_object_events
	object_event 41, 11, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route15CooltrainerF1Script, -1 ; trainer JR_TRAINER_F, JR_TRAINER_F_WENDY
	object_event 53, 10, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route15CooltrainerF2Script, -1 ; trainer JR_TRAINER_F, YOKO
	object_event 31, 13, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route15CooltrainerM1Script, -1 ; trainer BIRD_KEEPER, BIRD_KEEPER_EDDIE
	object_event 35, 13, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route15CooltrainerM2Script, -1 ; trainer BIRD_KEEPER, BIRD_KEEPER_GREG
	object_event 53, 11, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route15Beauty1Script, -1 ; trainer BEAUTY, BEAUTY_KIM
	object_event 41, 10, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route15Beauty2Script, -1 ; trainer BEAUTY, LOLA
	object_event 48, 10, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route15Biker1Script, -1 ; trainer BIKER, BIKER_GENE
	object_event 46, 10, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route15Biker2Script, -1 ; trainer BIKER, BIKER_ANDY
	object_event 37,  5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route15CooltrainerF3Script, -1 ; trainer JR_TRAINER_F, ZOE
	object_event 18, 13, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route15CooltrainerF4Script, -1 ; trainer JR_TRAINER_F, JR_TRAINER_F_AMY
	tmhmball_event 18,  5, TM_HIDDEN_POWER, EVENT_ROUTE_15_TM_HIDDEN_POWER

	object_const_def
	const ROUTE15_COOLTRAINER_F1
	const ROUTE15_COOLTRAINER_F2
	const ROUTE15_COOLTRAINER_M1
	const ROUTE15_COOLTRAINER_M2
	const ROUTE15_BEAUTY1
	const ROUTE15_BEAUTY2
	const ROUTE15_BIKER1
	const ROUTE15_BIKER2
	const ROUTE15_COOLTRAINER_F3
	const ROUTE15_COOLTRAINER_F4
	const ROUTE15_TM_RAGE

Route15CooltrainerF1Script:
; TODO(yellow): scripted in Yellow (Route15CooltrainerF1Text): code (no recognisable calls)
	end

Route15CooltrainerF2Script:
; TODO(yellow): scripted in Yellow (Route15CooltrainerF2Text): code (no recognisable calls)
	end

Route15CooltrainerM1Script:
; TODO(yellow): scripted in Yellow (Route15CooltrainerM1Text): code (no recognisable calls)
	end

Route15CooltrainerM2Script:
; TODO(yellow): scripted in Yellow (Route15CooltrainerM2Text): code (no recognisable calls)
	end

Route15Beauty1Script:
; TODO(yellow): scripted in Yellow (Route15Beauty1Text): code (no recognisable calls)
	end

Route15Beauty2Script:
; TODO(yellow): scripted in Yellow (Route15Beauty2Text): code (no recognisable calls)
	end

Route15Biker1Script:
; TODO(yellow): scripted in Yellow (Route15Biker1Text): code (no recognisable calls)
	end

Route15Biker2Script:
; TODO(yellow): scripted in Yellow (Route15Biker2Text): code (no recognisable calls)
	end

Route15CooltrainerF3Script:
; TODO(yellow): scripted in Yellow (Route15CooltrainerF3Text): code (no recognisable calls)
	end

Route15CooltrainerF4Script:
; TODO(yellow): scripted in Yellow (Route15CooltrainerF4Text): code (no recognisable calls)
	end

Route15SignText:
	text "Route 15"
	line "West to Fuchsia"
	cont "City"
	done

Route15CooltrainerF1BattleText:
	text "Let me try out the"
	line "#mon I just"
	cont "got in a trade!"
	done

Route15CooltrainerF1EndBattleText:
	text "Not"
	line "good enough!"
	prompt

Route15CooltrainerF1AfterBattleText:
	text "You can't change"
	line "the nickname of"
	cont "any #mon you"
	cont "get in a trade."

	para "Only the Original"
	line "Trainer can."
	done

Route15CooltrainerF2BattleText:
	text "You look gentle,"
	line "so I think I can"
	cont "beat you!"
	done

Route15CooltrainerF2EndBattleText:
	text "No,"
	line "wrong!"
	prompt

Route15CooltrainerF2AfterBattleText:
	text "I'm afraid of"
	line "BIKERs, they look"
	cont "so ugly and mean!"
	done

Route15CooltrainerM1BattleText:
	text "When I whistle, I"
	line "can summon bird"
	cont "#mon!"
	done

Route15CooltrainerM1EndBattleText:
	text "Ow!"
	line "That's tragic!"
	prompt

Route15CooltrainerM1AfterBattleText:
	text "Maybe I'm not cut"
	line "out for battles."
	done

Route15CooltrainerM2BattleText:
	text "Hmm? My birds are"
	line "shivering! You're"
	cont "good, aren't you?"
	done

Route15CooltrainerM2EndBattleText:
	text "Just"
	line "as I thought!"
	prompt

Route15CooltrainerM2AfterBattleText:
	text "Did you know moves"
	line "like Earthquake"
	cont "don't have any"
	cont "effect on birds?"
	done

Route15Beauty1BattleText:
	text "Oh, you're a"
	line "little cutie!"
	done

Route15Beauty1EndBattleText:
	text "You looked"
	line "so cute too!"
	prompt

Route15Beauty1AfterBattleText:
	text "I forgive you!"
	line "I can take it!"
	done

Route15Beauty2BattleText:
	text "I raise #mon"
	line "because I live"
	cont "alone!"
	done

Route15Beauty2EndBattleText:
	text "I didn't"
	line "ask for this!"
	prompt

Route15Beauty2AfterBattleText:
	text "I just like going"
	line "home to be with"
	cont "my #mon!"
	done

Route15Biker1BattleText:
	text "Hey kid! C'mon!"
	line "I just got these!"
	done

Route15Biker1EndBattleText:
	text "Why"
	line "not?"
	prompt

Route15Biker1AfterBattleText:
	text "You only live"
	line "once, so I live"
	cont "as an outlaw!"
	cont "Team Rocket Rules!"
	done

Route15Biker2BattleText:
	text "Fork over all your"
	line "cash when you"
	cont "lose to me, kid!"
	done

Route15Biker2EndBattleText:
	text "That"
	line "can't be true!"
	prompt

Route15Biker2AfterBattleText:
	text "I was just joking"
	line "about the money!"
	done

Route15CooltrainerF3BattleText:
	text "What's cool?"
	line "Trading #mon!"
	done

Route15CooltrainerF3EndBattleText:
	text "I"
	line "said trade!"
	prompt

Route15CooltrainerF3AfterBattleText:
	text "I trade #mon"
	line "with my friends!"
	done

Route15CooltrainerF4BattleText:
	text "Want to play with"
	line "my #mon?"
	done

Route15CooltrainerF4EndBattleText:
	text "I was"
	line "too impatient!"
	prompt

Route15CooltrainerF4AfterBattleText:
	text "I'll go train with"
	line "weaker people.@"
	text_end
