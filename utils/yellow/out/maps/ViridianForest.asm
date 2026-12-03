; TODO(yellow): scripted — 11 item(s); see utils/yellow/README.md
ViridianForest_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  1,  0, VIRIDIAN_FOREST_NORTH_GATE, 3
	warp_event  2,  0, VIRIDIAN_FOREST_NORTH_GATE, 3
	warp_event 15, 47, VIRIDIAN_FOREST_SOUTH_GATE, 2
	warp_event 16, 47, VIRIDIAN_FOREST_SOUTH_GATE, 2
	warp_event 17, 47, VIRIDIAN_FOREST_SOUTH_GATE, 2
	warp_event 18, 47, VIRIDIAN_FOREST_SOUTH_GATE, 2

	def_coord_events

	def_bg_events
	bg_event 24, 40, BGEVENT_READ, ViridianForestTrainerTips1Script
	bg_event 16, 32, BGEVENT_READ, ViridianForestUseAntidoteSignScript
	bg_event 26, 17, BGEVENT_READ, ViridianForestTrainerTips2Script
	bg_event  4, 24, BGEVENT_READ, ViridianForestTrainerTips3Script
	bg_event 18, 45, BGEVENT_READ, ViridianForestTrainerTips4Script
	bg_event  2,  1, BGEVENT_READ, ViridianForestLeavingSignScript
	bg_event  1, 18, BGEVENT_ITEM + POTION, EVENT_VIRIDIAN_FOREST_HIDDEN_POTION
	bg_event 16, 42, BGEVENT_ITEM + ANTIDOTE, EVENT_VIRIDIAN_FOREST_HIDDEN_ANTIDOTE

	def_object_events
	object_event 16, 43, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianForestYoungster1Text, -1
	object_event 30, 33, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianForestYoungster2Script, -1 ; trainer BUG_CATCHER, BUG_CATCHER_TROY
	object_event 30, 19, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianForestYoungster3Script, -1 ; trainer BUG_CATCHER, VERN
	object_event  2, 18, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianForestYoungster4Script, -1 ; trainer BUG_CATCHER, WYATT
	object_event  2, 41, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianForestCooltrainerFScript, -1 ; trainer LASS, ROSE
	object_event 13, 17, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianForestYoungster5Script, -1 ; trainer BUG_CATCHER, SAMMY
	itemball_event 25, 11, POTION, 1, EVENT_VIRIDIAN_FOREST_POTION
	itemball_event 12, 29, POTION, 1, EVENT_VIRIDIAN_FOREST_POTION_2
	itemball_event  1, 31, POKE_BALL, 1, EVENT_VIRIDIAN_FOREST_POKE_BALL
	object_event 27, 40, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianForestYoungster6Text, -1

	object_const_def
	const VIRIDIANFOREST_YOUNGSTER1
	const VIRIDIANFOREST_YOUNGSTER2
	const VIRIDIANFOREST_YOUNGSTER3
	const VIRIDIANFOREST_YOUNGSTER4
	const VIRIDIANFOREST_COOLTRAINER_F
	const VIRIDIANFOREST_YOUNGSTER5
	const VIRIDIANFOREST_POTION1
	const VIRIDIANFOREST_POTION2
	const VIRIDIANFOREST_POKE_BALL
	const VIRIDIANFOREST_YOUNGSTER6

ViridianForestYoungster2Script:
; TODO(yellow): scripted in Yellow (ViridianForestYoungster2Text): code (no recognisable calls)
	end

ViridianForestYoungster3Script:
; TODO(yellow): scripted in Yellow (ViridianForestYoungster3Text): code (no recognisable calls)
	end

ViridianForestYoungster4Script:
; TODO(yellow): scripted in Yellow (ViridianForestYoungster4Text): code (no recognisable calls)
	end

ViridianForestCooltrainerFScript:
; TODO(yellow): scripted in Yellow (ViridianForestCooltrainerFText): code (no recognisable calls)
	end

ViridianForestYoungster5Script:
; TODO(yellow): scripted in Yellow (ViridianForestYoungster5Text): code (no recognisable calls)
	end

ViridianForestTrainerTips1Script:
; TODO(yellow): scripted in Yellow (ViridianForestTrainerTips1Text): text ViridianForestPrintTrainerTips1Text; jp ViridianForestSign_Common
	end

ViridianForestUseAntidoteSignScript:
; TODO(yellow): scripted in Yellow (ViridianForestUseAntidoteSignText): text ViridianForestPrintUseAntidoteSignText; jp ViridianForestSign_Common
	end

ViridianForestTrainerTips2Script:
; TODO(yellow): scripted in Yellow (ViridianForestTrainerTips2Text): text ViridianForestPrintTrainerTips2Text; jp ViridianForestSign_Common
	end

ViridianForestTrainerTips3Script:
; TODO(yellow): scripted in Yellow (ViridianForestTrainerTips3Text): text ViridianForestPrintTrainerTips3Text; jp ViridianForestSign_Common
	end

ViridianForestTrainerTips4Script:
; TODO(yellow): scripted in Yellow (ViridianForestTrainerTips4Text): text ViridianForestPrintTrainerTips4Text; jp ViridianForestSign_Common
	end

ViridianForestLeavingSignScript:
; TODO(yellow): scripted in Yellow (ViridianForestLeavingSignText): text ViridianForestPrintTrainerTips1Text
	end

ViridianForestYoungster1Text:
	text "I came here with"
	line "some friends!"

	para "They're out for"
	line "#mon fights!"
	done

ViridianForestYoungster6Text:
	text "I ran out of #"
	line "BALLs to catch"
	cont "#mon with!"

	para "You should carry"
	line "extras!"
	done

ViridianForestYoungster2BattleText:
	text "Hey! You have"
	line "#mon! Come on!"
	cont "Let's battle 'em!"
	done

ViridianForestYoungster2EndBattleText:
	text "No!"
	line "Caterpie can't"
	cont "cut it!"
	prompt

ViridianForestYoungster2AfterBattleText:
	text "Ssh! You'll scare"
	line "the bugs away!"
	done

ViridianForestYoungster3BattleText:
	text "Yo! You can't jam"
	line "out if you're a"
	cont "#mon trainer!"
	done

ViridianForestYoungster3EndBattleText:
	text "Huh?"
	line "I ran out of"
	cont "#mon!"
	prompt

ViridianForestYoungster3AfterBattleText:
	text "Darn! I'm going"
	line "to catch some"
	cont "stronger ones!"
	done

ViridianForestYoungster4BattleText:
	text "Hey, wait up!"
	line "What's the hurry?"
	done

ViridianForestYoungster4EndBattleText:
	text "I"
	line "give! You're good"
	cont "at this!"
	prompt

ViridianForestYoungster4AfterBattleText:
	text "Sometimes, you"
	line "can find stuff on"
	cont "the ground!"

	para "I'm looking for"
	line "the stuff I"
	cont "dropped!"
	done

ViridianForestCooltrainerFBattleText:
	text "Hi, do you have a"
	line "Pikachu?"
	done

ViridianForestCooltrainerFEndBattleText:
	text "Oh no,"
	line "really?"
	prompt

ViridianForestCooltrainerFAfterBattleText:
	text "I looked forever,"
	line "but I never found"
	cont "a Pikachu here!"
	done

ViridianForestYoungster5BattleText:
	text "I'm gonna be the"
	line "best. You just"
	cont "can't beat me!"
	done

ViridianForestYoungster5EndBattleText:
	text "After"
	line "all I did..."
	prompt

ViridianForestYoungster5AfterBattleText:
	text "A Metapod is cool"
	line "because its"
	cont "attack is its"
	cont "defense!"
	done

ViridianForestTrainerTips1Text:
	text "Trainer Tips"

	para "If you want to"
	line "avoid battles,"
	cont "stay away from"
	cont "grassy areas!"
	done

ViridianForestUseAntidoteSignText:
	text "For poison, use"
	line "Antidote! Get it"
	cont "at #mon MARTs!"
	done

ViridianForestTrainerTips2Text:
	text "Trainer Tips"

	para "Contact Prof.Oak"
	line "via PC to get"
	cont "your #Dex"
	cont "evaluated!"
	done

ViridianForestTrainerTips3Text:
	text "Trainer Tips"

	para "No stealing of"
	line "#mon from"
	cont "other trainers!"
	cont "Catch only wild"
	cont "#mon!"
	done

ViridianForestTrainerTips4Text:
	text "Trainer Tips"

	para "Weaken #mon"
	line "before attempting"
	cont "capture!"

	para "When healthy,"
	line "they may escape!"
	done

ViridianForestLeavingSignText:
	text "Leaving"
	line "Viridian Forest"
	cont "Pewter City Ahead"
	done
