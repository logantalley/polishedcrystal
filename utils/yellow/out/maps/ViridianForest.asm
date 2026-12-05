; yellow-import: generated sha1 d35a573e59b87bb43ccdefc55b5010e5b1c73790 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 6 item(s); see utils/yellow/README.md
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
	object_event 30, 33, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerViridianForestYoungster2, -1
	object_event 30, 19, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerViridianForestYoungster3, -1
	object_event  2, 18, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerViridianForestYoungster4, -1
	object_event  2, 41, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerViridianForestCooltrainerF, -1
	object_event 13, 17, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerViridianForestYoungster5, -1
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

GenericTrainerViridianForestYoungster2:
	generictrainer BUG_CATCHER, BUG_CATCHER_TROY, EVENT_BEAT_VIRIDIAN_FOREST_TRAINER_0, .SeenText, .BeatenText

	text "Ssh! You'll scare"
	line "the bugs away!"
	done

.SeenText:
	text "Hey! You have"
	line "#mon! Come on!"
	cont "Let's battle 'em!"
	done

.BeatenText:
	text "No!"
	line "Caterpie can't"
	cont "cut it!"
	done

GenericTrainerViridianForestYoungster3:
	generictrainer BUG_CATCHER, VERN, EVENT_BEAT_VIRIDIAN_FOREST_TRAINER_1, .SeenText, .BeatenText

	text "Darn! I'm going"
	line "to catch some"
	cont "stronger ones!"
	done

.SeenText:
	text "Yo! You can't jam"
	line "out if you're a"
	cont "#mon trainer!"
	done

.BeatenText:
	text "Huh?"
	line "I ran out of"
	cont "#mon!"
	done

GenericTrainerViridianForestYoungster4:
	generictrainer BUG_CATCHER, WYATT, EVENT_BEAT_VIRIDIAN_FOREST_TRAINER_2, .SeenText, .BeatenText

	text "Sometimes, you"
	line "can find stuff on"
	cont "the ground!"

	para "I'm looking for"
	line "the stuff I"
	cont "dropped!"
	done

.SeenText:
	text "Hey, wait up!"
	line "What's the hurry?"
	done

.BeatenText:
	text "I"
	line "give! You're good"
	cont "at this!"
	done

GenericTrainerViridianForestCooltrainerF:
	generictrainer LASS, ROSE, EVENT_BEAT_VIRIDIAN_FOREST_TRAINER_3, .SeenText, .BeatenText

	text "I looked forever,"
	line "but I never found"
	cont "a Pikachu here!"
	done

.SeenText:
	text "Hi, do you have a"
	line "Pikachu?"
	done

.BeatenText:
	text "Oh no,"
	line "really?"
	done

GenericTrainerViridianForestYoungster5:
	generictrainer BUG_CATCHER, SAMMY, EVENT_BEAT_VIRIDIAN_FOREST_TRAINER_4, .SeenText, .BeatenText

	text "A Metapod is cool"
	line "because its"
	cont "attack is its"
	cont "defense!"
	done

.SeenText:
	text "I'm gonna be the"
	line "best. You just"
	cont "can't beat me!"
	done

.BeatenText:
	text "After"
	line "all I did..."
	done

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
