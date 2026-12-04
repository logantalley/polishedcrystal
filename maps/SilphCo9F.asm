SilphCo9F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, SilphCo9FCardKeyDoorsCallback

	def_warp_events
	warp_event 14,  0, SILPH_CO_10F, 1
	warp_event 16,  0, SILPH_CO_8F, 1
	warp_event 18,  0, SILPH_CO_ELEVATOR, 1
	warp_event  9,  3, SILPH_CO_3F, 8
	warp_event 17, 15, SILPH_CO_5F, 5

	def_coord_events

	def_bg_events
	bg_event  3,  8, BGEVENT_IFNOTSET, SilphCo9FDoor1Script
	bg_event  3,  9, BGEVENT_IFNOTSET, SilphCo9FDoor1Script
	bg_event 18,  4, BGEVENT_IFNOTSET, SilphCo9FDoor2Script
	bg_event 19,  4, BGEVENT_IFNOTSET, SilphCo9FDoor2Script
	bg_event 18, 10, BGEVENT_IFNOTSET, SilphCo9FDoor3Script
	bg_event 19, 10, BGEVENT_IFNOTSET, SilphCo9FDoor3Script
	bg_event 11, 12, BGEVENT_IFNOTSET, SilphCo9FDoor4Script
	bg_event 11, 13, BGEVENT_IFNOTSET, SilphCo9FDoor4Script
	bg_event  2, 15, BGEVENT_ITEM + MAX_POTION, EVENT_SILPH_CO_9F_HIDDEN_MAX_POTION

	def_object_events
	object_event  3, 14, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo9FNurseScript, -1
	object_event  2,  4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSilphCo9FRocket1, EVENT_TOGGLE_SILPH_CO_9F_1
	object_event 21, 13, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSilphCo9FScientist, EVENT_TOGGLE_SILPH_CO_9F_2
	object_event 13, 16, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSilphCo9FRocket2, EVENT_TOGGLE_SILPH_CO_9F_3

	object_const_def
	const SILPHCO9F_NURSE
	const SILPHCO9F_ROCKET1
	const SILPHCO9F_SCIENTIST
	const SILPHCO9F_ROCKET2

SilphCo9FNurseScript:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer SilphCo9FNurseThankYouText
	faceplayer
	opentext
	writetext SilphCo9FNurseYouLookTiredText
	closetext
	special FadeOutPalettes
	special HealParty
	playmusic MUSIC_HEAL
	pause 60
	special RestoreMusic
	special FadeInPalettes
	jumptext SilphCo9FNurseDontGiveUpText

SilphCo9FCardKeyDoorsCallback:
	checkevent EVENT_SILPH_CO_9_UNLOCKED_DOOR1
	iftruefwd .door2
	changeblock 2, 8, $5f ; locked door
.door2
	checkevent EVENT_SILPH_CO_9_UNLOCKED_DOOR2
	iftruefwd .door3
	changeblock 18, 4, $54 ; locked door
.door3
	checkevent EVENT_SILPH_CO_9_UNLOCKED_DOOR3
	iftruefwd .door4
	changeblock 18, 10, $54 ; locked door
.door4
	checkevent EVENT_SILPH_CO_9_UNLOCKED_DOOR4
	iftruefwd .done
	changeblock 10, 12, $5f ; locked door
.done
	endcallback

SilphCo9FDoor1Script:
	dw EVENT_SILPH_CO_9_UNLOCKED_DOOR1
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 2, 8, $0e
	setevent EVENT_SILPH_CO_9_UNLOCKED_DOOR1
	refreshmap
	end

SilphCo9FDoor2Script:
	dw EVENT_SILPH_CO_9_UNLOCKED_DOOR2
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 18, 4, $0e
	setevent EVENT_SILPH_CO_9_UNLOCKED_DOOR2
	refreshmap
	end

SilphCo9FDoor3Script:
	dw EVENT_SILPH_CO_9_UNLOCKED_DOOR3
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 18, 10, $0e
	setevent EVENT_SILPH_CO_9_UNLOCKED_DOOR3
	refreshmap
	end

SilphCo9FDoor4Script:
	dw EVENT_SILPH_CO_9_UNLOCKED_DOOR4
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 10, 12, $0e
	setevent EVENT_SILPH_CO_9_UNLOCKED_DOOR4
	refreshmap
	end

GenericTrainerSilphCo9FRocket1:
	generictrainer GRUNTM, ROD, EVENT_BEAT_SILPH_CO_9F_TRAINER_0, .SeenText, .BeatenText

	text "If I had started"
	line "as a trainer at"
	cont "your age..."
	done

.SeenText:
	text "Your #mon seem"
	line "to adore you, kid!"
	done

.BeatenText:
	text "Ghaaah!"
	done

GenericTrainerSilphCo9FScientist:
	generictrainer SCIENTIST, RUDY, EVENT_BEAT_SILPH_CO_9F_TRAINER_1, .SeenText, .BeatenText

	text "Exploiting weak"
	line "spots does work!"
	cont "Think about"
	cont "element types!"
	done

.SeenText:
	text "Your #mon have"
	line "weak points! I"
	cont "can nail them!"
	done

.BeatenText:
	text "You"
	line "hammered me!"
	done

GenericTrainerSilphCo9FRocket2:
	generictrainer GRUNTM, GRUNTM_ROSS, EVENT_BEAT_SILPH_CO_9F_TRAINER_2, .SeenText, .BeatenText

	text "My brothers will"
	line "avenge me!"
	done

.SeenText:
	text "I am one of the 4"
	line "Rocket Brothers!"
	done

.BeatenText:
	text "Warg!"
	line "Brothers, I lost!"
	done

SilphCo9FNurseYouLookTiredText:
	text "You look tired!"
	line "You should take a"
	cont "quick nap!"
	prompt

SilphCo9FNurseDontGiveUpText:
	text "Don't give up!"
	done

SilphCo9FNurseThankYouText:
	text "Thank you so"
	line "much!"
	done
