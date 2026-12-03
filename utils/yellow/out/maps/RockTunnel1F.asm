; TODO(yellow): scripted — 7 item(s); see utils/yellow/README.md
RockTunnel1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 15,  3, ROUTE_10, 2
	warp_event 15,  0, ROUTE_10, 2
	warp_event 15, 33, ROUTE_10, 3
	warp_event 15, 35, ROUTE_10, 3
	warp_event 37,  3, ROCK_TUNNEL_B1F, 1
	warp_event  5,  3, ROCK_TUNNEL_B1F, 2
	warp_event 17, 11, ROCK_TUNNEL_B1F, 3
	warp_event 37, 17, ROCK_TUNNEL_B1F, 4

	def_coord_events

	def_bg_events
	bg_event 11, 29, BGEVENT_JUMPTEXT, RockTunnel1FSignText

	def_object_events
	object_event  7,  5, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, RockTunnel1FHiker1Script, -1 ; trainer HIKER, SEAMUS
	object_event  5, 16, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, RockTunnel1FHiker2Script, -1 ; trainer HIKER, HANK
	object_event 17, 15, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, RockTunnel1FHiker3Script, -1 ; trainer HIKER, IRA
	object_event 23,  8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, RockTunnel1FSuperNerdScript, -1 ; trainer POKEMANIAC, POKEMANIAC_JACK
	object_event 37, 21, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, RockTunnel1FCooltrainerF1Script, -1 ; trainer JR_TRAINER_F, TINA
	object_event 22, 24, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, RockTunnel1FCooltrainerF2Script, -1 ; trainer JR_TRAINER_F, UNA
	object_event 32, 24, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, RockTunnel1FCooltrainerF3Script, -1 ; trainer JR_TRAINER_F, VERA

	object_const_def
	const ROCKTUNNEL1F_HIKER1
	const ROCKTUNNEL1F_HIKER2
	const ROCKTUNNEL1F_HIKER3
	const ROCKTUNNEL1F_SUPER_NERD
	const ROCKTUNNEL1F_COOLTRAINER_F1
	const ROCKTUNNEL1F_COOLTRAINER_F2
	const ROCKTUNNEL1F_COOLTRAINER_F3

RockTunnel1FHiker1Script:
; TODO(yellow): scripted in Yellow (RockTunnel1FHiker1Text): code (no recognisable calls)
	end

RockTunnel1FHiker2Script:
; TODO(yellow): scripted in Yellow (RockTunnel1FHiker2Text): code (no recognisable calls)
	end

RockTunnel1FHiker3Script:
; TODO(yellow): scripted in Yellow (RockTunnel1FHiker3Text): code (no recognisable calls)
	end

RockTunnel1FSuperNerdScript:
; TODO(yellow): scripted in Yellow (RockTunnel1FSuperNerdText): code (no recognisable calls)
	end

RockTunnel1FCooltrainerF1Script:
; TODO(yellow): scripted in Yellow (RockTunnel1FCooltrainerF1Text): code (no recognisable calls)
	end

RockTunnel1FCooltrainerF2Script:
; TODO(yellow): scripted in Yellow (RockTunnel1FCooltrainerF2Text): code (no recognisable calls)
	end

RockTunnel1FCooltrainerF3Script:
; TODO(yellow): scripted in Yellow (RockTunnel1FCooltrainerF3Text): code (no recognisable calls)
	end

RockTunnel1FSignText:
	text "Rock Tunnel"
	line "Cerulean City -"
	cont "Lavender Town"
	done

RockTunnel1FHiker1BattleText:
	text "This tunnel goes"
	line "a long way, kid!"
	done

RockTunnel1FHiker1EndBattleText:
	text "Doh!"
	line "You win!"
	prompt

RockTunnel1FHiker1AfterBattleText:
	text "Watch for Onix!"
	line "It can put the"
	cont "squeeze on you!"
	done

RockTunnel1FHiker2BattleText:
	text "Hmm. Maybe I'm"
	line "lost in here..."
	done

RockTunnel1FHiker2EndBattleText:
	text "Ease up!"
	line "What am I doing?"
	cont "Which way is out?"
	prompt

RockTunnel1FHiker2AfterBattleText:
	text "That sleeping"
	line "#mon on Route"
	cont "12 forced me to"
	cont "take this detour."
	done

RockTunnel1FHiker3BattleText:
	text "Outsiders like"
	line "you need to show"
	cont "me some respect!"
	done

RockTunnel1FHiker3EndBattleText:
	text "I give!"
	prompt

RockTunnel1FHiker3AfterBattleText:
	text "You're talented"
	line "enough to hike!"
	done

RockTunnel1FSuperNerdBattleText:
	text "#mon fight!"
	line "Ready, go!"
	done

RockTunnel1FSuperNerdEndBattleText:
	text "Game"
	line "over!"
	prompt

RockTunnel1FSuperNerdAfterBattleText:
	text "Oh well, I'll get"
	line "a Zubat as I go!"
	done

RockTunnel1FCooltrainerF1BattleText:
	text "Eek! Don't try"
	line "anything funny in"
	cont "the dark!"
	done

RockTunnel1FCooltrainerF1EndBattleText:
	text "It"
	line "was too dark!"
	prompt

RockTunnel1FCooltrainerF1AfterBattleText:
	text "I saw a Machop"
	line "in this tunnel!"
	done

RockTunnel1FCooltrainerF2BattleText:
	text "I came this far"
	line "for #mon!"
	done

RockTunnel1FCooltrainerF2EndBattleText:
	text "I'm"
	line "out of #mon!"
	prompt

RockTunnel1FCooltrainerF2AfterBattleText:
	text "You looked cute"
	line "and harmless!"
	done

RockTunnel1FCooltrainerF3BattleText:
	text "You have #mon!"
	line "Let's start!"
	done

RockTunnel1FCooltrainerF3EndBattleText:
	text "You"
	line "play hard!"
	prompt

RockTunnel1FCooltrainerF3AfterBattleText:
	text "Whew! I'm all"
	line "sweaty now!"
	done
