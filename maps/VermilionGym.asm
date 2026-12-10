VermilionGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, .SampleCansCallback
	callback MAPCALLBACK_TILES, .DoorCallback

INCLUDE "data/maps/yellow_warps/VermilionGym.asm"

	def_coord_events

	def_bg_events
	bg_event 1, 7, BGEVENT_READ, .TrashCanScript
	bg_event 3, 7, BGEVENT_READ, .TrashCanScript
	bg_event 5, 7, BGEVENT_READ, .TrashCanScript
	bg_event 7, 7, BGEVENT_READ, .TrashCanScript
	bg_event 9, 7, BGEVENT_READ, .TrashCanScript
	bg_event 1, 9, BGEVENT_READ, .TrashCanScript
	bg_event 3, 9, BGEVENT_READ, .TrashCanScript
	bg_event 5, 9, BGEVENT_READ, .TrashCanScript
	bg_event 7, 9, BGEVENT_READ, .TrashCanScript
	bg_event 9, 9, BGEVENT_READ, .TrashCanScript
	bg_event 1, 11, BGEVENT_READ, .TrashCanScript
	bg_event 3, 11, BGEVENT_READ, .TrashCanScript
	bg_event 5, 11, BGEVENT_READ, .TrashCanScript
	bg_event 7, 11, BGEVENT_READ, .TrashCanScript
	bg_event 9, 11, BGEVENT_READ, .TrashCanScript
	bg_event  3, 14, BGEVENT_UP, .StatueScript ; GymStatues
	bg_event  6, 14, BGEVENT_UP, .StatueScript ; GymStatues
	bg_event  6,  1, BGEVENT_DOWN, .SurgesTrashScript ; PrintTrashText

	def_object_events
	object_event 5, 1, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .LtSurgeScript, -1 ; TEXT_VERMILIONGYM_LT_SURGE, OPP_LT_SURGE, 1
	object_event 9, 6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .GentlemanTrainer, -1 ; TEXT_VERMILIONGYM_GENTLEMAN, OPP_GENTLEMAN, 3
	object_event 3, 8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .SuperNerdTrainer, -1 ; TEXT_VERMILIONGYM_SUPER_NERD, OPP_ROCKER, 1
	object_event 0, 10, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .SailorTrainer, -1 ; TEXT_VERMILIONGYM_SAILOR, OPP_SAILOR, 8
	object_event 4, 14, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GuideScript, -1 ; TEXT_VERMILIONGYM_GYM_GUIDE

.SampleCansCallback:
	checkevent EVENT_1ST_LOCK_OPENED
	iftruefwd .keep
	callasm SampleVermilionGymTrashCans
.keep
	endcallback

.DoorCallback:
	checkevent EVENT_2ND_LOCK_OPENED
	iftruefwd .open
	changeblock 4, 4, $24
.open
	endcallback

.TrashCanScript:
	checkevent EVENT_2ND_LOCK_OPENED
	iftrue_jumptext .TrashText
	callasm CheckVermilionGymTrashCan
	iftruefwd .switch
	checkevent EVENT_1ST_LOCK_OPENED
	iffalse_jumptext .TrashText
	clearevent EVENT_1ST_LOCK_OPENED
	callasm SampleVermilionGymTrashCans
	opentext
	writetext .ResetText
	playsound SFX_WRONG
	waitbutton
	closetext
	end

.switch
	opentext
	checkevent EVENT_1ST_LOCK_OPENED
	iftruefwd .second
	setevent EVENT_1ST_LOCK_OPENED
	writetext .FirstLockText
	playsound SFX_PUSH_BUTTON
	waitbutton
	closetext
	end

.second
	setevent EVENT_2ND_LOCK_OPENED
	writetext .SecondLockText
	playsound SFX_ENTER_DOOR
	waitbutton
	closetext
	changeblock 4, 4, $05
	refreshmap
	end

.SurgesTrashScript: ; the can behind Surge, outside the switch puzzle
	jumptext .TrashText

.TrashText:
	text "Nope, there's"
	line "only trash here."
	done

.FirstLockText:
	text "Hey! There's a"
	line "switch under the"
	cont "trash!"
	cont "Turn it on!"

	para "The 1st electric"
	line "lock opened!"
	done

.SecondLockText:
	text "The 2nd electric"
	line "lock opened!"

	para "The motorized door"
	line "opened!"
	done

.ResetText:
	text "Nope! There's"
	line "only trash here."
	cont "Hey! The electric"
	cont "locks were reset!"
	done

.LtSurgeScript:
	gym_leader LT_SURGE, 1, EVENT_BEAT_LT_SURGE, THUNDERBADGE, TM_THUNDERBOLT, .LtSurge, 1

.LtSurgeWon:
	setevent EVENT_BEAT_VERMILION_GYM_TRAINER_0
	setevent EVENT_BEAT_VERMILION_GYM_TRAINER_1
	setevent EVENT_BEAT_VERMILION_GYM_TRAINER_2
	end

.LtSurgePreText:
	text "Ten-hut! Welcome"
	line "to VERMILION GYM!"
	para "Will you look at"
	line "that, a pint-size"
	cont "challenger!"
	para "Hahaha! You've got"
	line "big and brassy"
	cont "nerves to take me"
	cont "on with your puny"
	cont "power!"
	para "A POKéMON battle"
	line "is war! I'll show"
	cont "you, civilian!"
	para "I'll shock you"
	line "into surrender!"
	done

.LtSurgeWinText:
	text "Whoa!"
	para "You're the real"
	line "deal, kid!"
	para "Fine then, take"
	line "the THUNDERBADGE!"
	done

.LtSurgeBadgeText:
	text "The THUNDERBADGE"
	line "cranks up your"
	cont "POKéMON's SPEED!"
	para "It also lets your"
	line "POKéMON FLY any-"
	cont "time, kid!"
	para "You're special,"
	line "kid! Take this!"
	done

.LtSurgePostText:
	text "A little word of"
	line "advice, kid!"
	para "Electricity is"
	line "sure powerful!"
	para "But, it's useless"
	line "against ground-"
	cont "type POKéMON!"
	done

.LtSurgeTMText:
	text "TM24 contains"
	line "THUNDERBOLT!"
	para "Teach it to an"
	line "electric POKéMON!"
	done

.GentlemanSeenText:
	text "When I was in the"
	line "Army, LT.SURGE"
	cont "was my strict CO!"
	done

.GentlemanBeatenText:
	text "Stop!"
	line "You're very good!"
	done

.GentlemanTrainer:
	generictrainer GENTLEMAN, 3, EVENT_BEAT_VERMILION_GYM_TRAINER_0, .GentlemanSeenText, .GentlemanBeatenText
	text "The door won't"
	line "open?"
	para "LT.SURGE always"
	line "was cautious!"
	done

.SuperNerdSeenText:
	text "I'm a lightweight,"
	line "but I'm good with"
	cont "electricity!"
	done

.SuperNerdBeatenText:
	text "Fried!"
	done

.SuperNerdTrainer:
	generictrainer GUITARISTM, 1, EVENT_BEAT_VERMILION_GYM_TRAINER_1, .SuperNerdSeenText, .SuperNerdBeatenText
	text "OK, I'll talk!"
	para "LT.SURGE said he"
	line "hid door switches"
	cont "inside something!"
	done

.SailorSeenText:
	text "This is no place"
	line "for kids!"
	done

.SailorBeatenText:
	text "Wow!"
	line "Surprised me!"
	done

.SailorTrainer:
	generictrainer SAILOR, 8, EVENT_BEAT_VERMILION_GYM_TRAINER_2, .SailorSeenText, .SailorBeatenText
	text "LT.SURGE set up"
	line "double locks!"
	cont "Here's a hint!"
	para "When you open the"
	line "1st lock, the 2nd"
	cont "lock is right"
	cont "next to it!"
	done

.GuideScript:
	checkevent EVENT_BEAT_LT_SURGE
	iftrue_jumptextfaceplayer .GuidePostText
	jumptextfaceplayer .GuidePreText

.GuidePreText:
	text "Yo! Champ in"
	line "making!"
	para "LT.SURGE has a"
	line "nickname. People"
	cont "refer to him as"
	cont "the Lightning"
	cont "American!"
	para "He's an expert on"
	line "electric POKéMON!"
	para "Birds and water"
	line "POKéMON are at"
	cont "risk! Beware of"
	cont "paralysis too!"
	para "LT.SURGE is very"
	line "cautious!"
	para "You'll have to"
	line "break a code to"
	cont "get to him!"
	done

.GuidePostText:
	text "Whew! That match"
	line "was electric!"
	done

.StatueScript:
	gym_statue LT_SURGE, 1, EVENT_BEAT_LT_SURGE
