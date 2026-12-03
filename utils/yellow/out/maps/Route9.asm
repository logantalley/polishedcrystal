; TODO(yellow): scripted — 10 item(s); see utils/yellow/README.md
Route9_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event 25,  7, BGEVENT_JUMPTEXT, Route9SignText
	bg_event 14,  7, BGEVENT_ITEM + ETHER, EVENT_ROUTE_9_HIDDEN_ETHER

	def_object_events
	object_event 13, 10, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route9CooltrainerF1Script, -1 ; trainer JR_TRAINER_F, JR_TRAINER_F_IRIS
	object_event 24,  7, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route9AJScript, -1 ; trainer YOUNGSTER, DREW
	object_event 31,  7, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route9CooltrainerM2Script, -1 ; trainer JR_TRAINER_M, JR_TRAINER_M_DEREK
	object_event 48,  8, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route9CooltrainerF2Script, -1 ; trainer JR_TRAINER_F, RELI
	object_event 16, 15, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route9Hiker1Script, -1 ; trainer HIKER, EOIN
	object_event 43,  3, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route9Hiker2Script, -1 ; trainer HIKER, CLARKE
	object_event 22,  2, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route9Youngster1Script, -1 ; trainer BUG_CATCHER, RICK
	object_event 45, 15, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route9Hiker3Script, -1 ; trainer HIKER, HIKER_DREW
	object_event 40,  8, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route9Youngster2Script, -1 ; trainer BUG_CATCHER, BUG_CATCHER_DOUG
	tmhmball_event 10, 15, TM_CALM_MIND, EVENT_ROUTE_9_TM_CALM_MIND

	object_const_def
	const ROUTE9_COOLTRAINER_F1
	const ROUTE9_COOLTRAINER_M1
	const ROUTE9_COOLTRAINER_M2
	const ROUTE9_COOLTRAINER_F2
	const ROUTE9_HIKER1
	const ROUTE9_HIKER2
	const ROUTE9_YOUNGSTER1
	const ROUTE9_HIKER3
	const ROUTE9_YOUNGSTER2
	const ROUTE9_TM_TELEPORT

Route9CooltrainerF1Script:
; TODO(yellow): scripted in Yellow (Route9CooltrainerF1Text): code (no recognisable calls)
	end

Route9AJScript:
; TODO(yellow): scripted in Yellow (Route9AJText): code (no recognisable calls)
	end

Route9CooltrainerM2Script:
; TODO(yellow): scripted in Yellow (Route9CooltrainerM2Text): code (no recognisable calls)
	end

Route9CooltrainerF2Script:
; TODO(yellow): scripted in Yellow (Route9CooltrainerF2Text): code (no recognisable calls)
	end

Route9Hiker1Script:
; TODO(yellow): scripted in Yellow (Route9Hiker1Text): code (no recognisable calls)
	end

Route9Hiker2Script:
; TODO(yellow): scripted in Yellow (Route9Hiker2Text): code (no recognisable calls)
	end

Route9Youngster1Script:
; TODO(yellow): scripted in Yellow (Route9Youngster1Text): code (no recognisable calls)
	end

Route9Hiker3Script:
; TODO(yellow): scripted in Yellow (Route9Hiker3Text): code (no recognisable calls)
	end

Route9Youngster2Script:
; TODO(yellow): scripted in Yellow (Route9Youngster2Text): code (no recognisable calls)
	end

Route9SignText:
	text "Route 9"
	line "Cerulean City-"
	cont "Rock Tunnel"
	done

Route9CooltrainerF1BattleText:
	text "You have #mon"
	line "with you!"
	cont "You're mine!"
	done

Route9CooltrainerF1EndBattleText:
	text "You"
	line "deceived me!"
	prompt

Route9CooltrainerF1AfterBattleText:
	text "You need light to"
	line "get through that"
	cont "dark tunnel ahead."
	done

Route9AJBattleText:
	text "I aim to be the"
	line "ultimate trainer!"
	done

Route9AJEndBattleText:
	text "My"
	line "Sandshrew lost?"
	prompt

Route9AJAfterBattleText:
	text "I'll restart my"
	line "100-win streak"
	cont "with Sandshrew."
	done

Route9CooltrainerM2BattleText:
	text "I'm taking Rock"
	line "Tunnel to go to"
	cont "Lavender..."
	done

Route9CooltrainerM2EndBattleText:
	text "Can't"
	line "measure up!"
	prompt

Route9CooltrainerM2AfterBattleText:
	text "Are you off to"
	line "Rock Tunnel too?"
	done

Route9CooltrainerF2BattleText:
	text "Don't you dare"
	line "condescend me!"
	done

Route9CooltrainerF2EndBattleText:
	text "No!"
	line "You're too much!"
	prompt

Route9CooltrainerF2AfterBattleText:
	text "You're obviously"
	line "talented! Good"
	cont "luck to you!"
	done

Route9Hiker1BattleText:
	text "Bwahaha!"
	line "Great! I was"
	cont "bored, eh!"
	done

Route9Hiker1EndBattleText:
	text "Keep it"
	line "coming, eh!"

	para "Oh wait. I'm out"
	line "of #mon!"
	prompt

Route9Hiker1AfterBattleText:
	text "You sure had guts"
	line "standing up to me"
	cont "there, eh?"
	done

Route9Hiker2BattleText:
	text "Hahaha!"
	line "Aren't you a"
	cont "little toughie!"
	done

Route9Hiker2EndBattleText:
	text "What's"
	line "that?"
	prompt

Route9Hiker2AfterBattleText:
	text "Hahaha! Kids"
	line "should be tough!"
	done

Route9Youngster1BattleText:
	text "I got up early"
	line "every day to"
	cont "raise my #mon"
	cont "from cocoons!"
	done

Route9Youngster1EndBattleText:
	text "What?"

	para "What a total"
	line "waste of time!"
	prompt

Route9Youngster1AfterBattleText:
	text "I have to collect"
	line "more than bugs to"
	cont "get stronger..."
	done

Route9Hiker3BattleText:
	text "Hahahaha!"
	line "Come on, dude!"
	done

Route9Hiker3EndBattleText:
	text "Hahahaha!"
	line "You beat me fair!"
	prompt

Route9Hiker3AfterBattleText:
	text "Hahahaha!"
	line "Us hearty guys"
	cont "always laugh!"
	done

Route9Youngster2BattleText:
	text "Go, my super bug"
	line "#mon!"
	done

Route9Youngster2EndBattleText:
	text "My"
	line "bugs..."
	prompt

Route9Youngster2AfterBattleText:
	text "If you don't like"
	line "bug #mon, you"
	cont "bug me!"
	done
