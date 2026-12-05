Route13_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, Route13CutTreeCallback

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event 15, 13, BGEVENT_JUMPTEXT, Route13TrainerTips1Text
	bg_event 33,  5, BGEVENT_JUMPTEXT, Route13TrainerTips2Text
	bg_event 31, 11, BGEVENT_JUMPTEXT, Route13SignText
	bg_event  1, 14, BGEVENT_ITEM + PP_UP, EVENT_ROUTE_13_HIDDEN_PP_UP
	bg_event 16, 13, BGEVENT_ITEM + CALCIUM, EVENT_ROUTE_13_HIDDEN_CALCIUM

	def_object_events
	object_event 49, 10, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute13CooltrainerM1, -1
	object_event 48, 10, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute13CooltrainerF1, -1
	object_event 27,  9, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute13CooltrainerF2, -1
	object_event 23, 10, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute13CooltrainerF3, -1
	object_event 50,  5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute13CooltrainerF4, -1
	object_event 12,  4, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute13CooltrainerM2, -1
	object_event 33,  6, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute13Beauty1, -1
	object_event 32,  6, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute13Beauty2, -1
	object_event 10,  7, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute13Biker, -1
	object_event  7, 13, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute13CooltrainerM3, -1
	cuttree_event 34,  4, -1

	object_const_def
	const ROUTE13_COOLTRAINER_M1
	const ROUTE13_COOLTRAINER_F1
	const ROUTE13_COOLTRAINER_F2
	const ROUTE13_COOLTRAINER_F3
	const ROUTE13_COOLTRAINER_F4
	const ROUTE13_COOLTRAINER_M2
	const ROUTE13_BEAUTY1
	const ROUTE13_BEAUTY2
	const ROUTE13_BIKER
	const ROUTE13_COOLTRAINER_M3
	const ROUTE13_CUT_TREE1

GenericTrainerRoute13CooltrainerM1:
	generictrainer BIRD_KEEPER, PERRY, EVENT_BEAT_ROUTE_13_TRAINER_0, .SeenText, .BeatenText

	text "My #mon look"
	line "happy even though"
	cont "they lost."
	done

.SeenText:
	text "My bird #mon"
	line "want to scrap!"
	done

.BeatenText:
	text "My"
	line "bird combo lost?"
	done

GenericTrainerRoute13CooltrainerF1:
	generictrainer JR_TRAINER_F, NINA, EVENT_BEAT_ROUTE_13_TRAINER_1, .SeenText, .BeatenText

	text "I want to become"
	line "a good trainer."
	cont "I'll train hard."
	done

.SeenText:
	text "I'm told I'm good"
	line "for a kid!"
	done

.BeatenText:
	text "Ohh!"
	line "I lost!"
	done

GenericTrainerRoute13CooltrainerF2:
	generictrainer JR_TRAINER_F, OLIVE, EVENT_BEAT_ROUTE_13_TRAINER_2, .SeenText, .BeatenText

	text "You got those"
	line "BADGEs from Gym"
	cont "LEADERs. I know!"
	done

.SeenText:
	text "Wow! Your BADGEs"
	line "are too cool!"
	done

.BeatenText:
	text "Not"
	line "enough!"
	done

GenericTrainerRoute13CooltrainerF3:
	generictrainer JR_TRAINER_F, PAM, EVENT_BEAT_ROUTE_13_TRAINER_3, .SeenText, .BeatenText

	text "You have to make"
	line "#mon fight to"
	cont "toughen them up!"
	done

.SeenText:
	text "My cute #mon"
	line "wish to make your"
	cont "acquaintance."
	done

.BeatenText:
	text "Wow!"
	line "You totally won!"
	done

GenericTrainerRoute13CooltrainerF4:
	generictrainer JR_TRAINER_F, RITA, EVENT_BEAT_ROUTE_13_TRAINER_4, .SeenText, .BeatenText

	text "Carbos boosted"
	line "the Speed of my"
	cont "#mon."
	done

.SeenText:
	text "I found Carbos in"
	line "a cave once."
	done

.BeatenText:
	text "Just"
	line "messed up!"
	done

GenericTrainerRoute13CooltrainerM2:
	generictrainer BIRD_KEEPER, BRET, EVENT_BEAT_ROUTE_13_TRAINER_5, .SeenText, .BeatenText

	text "I'm beat. I guess"
	line "I'll Fly home."
	done

.SeenText:
	text "The wind's blowing"
	line "my way!"
	done

.BeatenText:
	text "The"
	line "wind turned!"
	done

GenericTrainerRoute13Beauty1:
	generictrainer BEAUTY, FAYE, EVENT_BEAT_ROUTE_13_TRAINER_6, .SeenText, .BeatenText

	text "I wonder which is"
	line "stronger, male or"
	cont "female #mon?"
	done

.SeenText:
	text "Sure, I'll play"
	line "with you!"
	done

.BeatenText:
	text "Oh!"
	line "You little brute!"
	done

GenericTrainerRoute13Beauty2:
	generictrainer BEAUTY, GAIL, EVENT_BEAT_ROUTE_13_TRAINER_7, .SeenText, .BeatenText

	text "I don't know"
	line "anything about"
	cont "#mon. I just"
	cont "like cool ones!"
	done

.SeenText:
	text "Do you want to"
	line "#mon with me?"
	done

.BeatenText:
	text "It's over"
	line "already?"
	done

GenericTrainerRoute13Biker:
	generictrainer BIKER, BIKER_SAMMY, EVENT_BEAT_ROUTE_13_TRAINER_8, .SeenText, .BeatenText

	text "Get lost!"
	done

.SeenText:
	text "What're you"
	line "lookin' at?"
	done

.BeatenText:
	text "Dang!"
	line "Stripped gears!"
	done

GenericTrainerRoute13CooltrainerM3:
	generictrainer BIRD_KEEPER, BIRD_KEEPER_DAN, EVENT_BEAT_ROUTE_13_TRAINER_9, .SeenText, .BeatenText

	text "I wish I could"
	line "fly like Pidgey"
	cont "and Pidgeotto..."
	done

.SeenText:
	text "I always go with"
	line "bird #mon!"
	done

.BeatenText:
	text "Out"
	line "of power!"
	done

Route13TrainerTips1Text:
	text "Trainer Tips"

	para "Look to the left"
	line "of that post!"
	done

Route13TrainerTips2Text:
	text "Trainer Tips"

	para "Use Select to"
	line "switch items in"
	cont "the Item window!"
	done

Route13SignText:
	text "Route 13"
	line "North to Silence"
	cont "Bridge"
	done

Route13CutTreeCallback:
	; Yellow swaps the cut tree's block; PC puts a cut tree object on the cut block
	changeblock 34,  4, $6f
	endcallback
