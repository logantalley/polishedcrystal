MtMoonB2F_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_MTMOONB2F_DEFAULT ; Super Nerd and Jessie & James both pending
	scene_const SCENE_MTMOONB2F_JESSIE_JAMES ; beat the Super Nerd
	scene_const SCENE_MTMOONB2F_SUPER_NERD ; beat Jessie & James
	scene_const SCENE_MTMOONB2F_NOOP

	def_callbacks

	def_warp_events
	warp_event 25,  9, MT_MOON_B1F, 2
	warp_event 21, 17, MT_MOON_B1F, 5
	warp_event 15, 27, MT_MOON_B1F, 6
	warp_event  5,  7, MT_MOON_B1F, 7

	def_coord_events
	coord_event 13,  8, SCENE_MTMOONB2F_DEFAULT, MtMoonB2FSuperNerdTrigger
	coord_event 13,  8, SCENE_MTMOONB2F_SUPER_NERD, MtMoonB2FSuperNerdTrigger
	coord_event  3,  5, SCENE_MTMOONB2F_DEFAULT, MtMoonB2FJessieJamesTrigger
	coord_event  3,  5, SCENE_MTMOONB2F_JESSIE_JAMES, MtMoonB2FJessieJamesTrigger

	def_bg_events
	bg_event 18, 12, BGEVENT_ITEM + MOON_STONE, EVENT_MT_MOON_B2F_HIDDEN_MOON_STONE
	bg_event 33,  9, BGEVENT_ITEM + ETHER, EVENT_MT_MOON_B2F_HIDDEN_ETHER

	def_object_events
	object_event 12,  8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MtMoonB2FSuperNerdScript, -1 ; trainer SUPER_NERD, MIGUEL
	object_event  9,  3, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, MtMoonB2FJessieJamesText, EVENT_TOGGLE_MT_MOON_B2F_JESSIE
	object_event 15, 22, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerMtMoonB2FRocket1, -1
	object_event 29, 11, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerMtMoonB2FRocket2, -1
	object_event 29, 17, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerMtMoonB2FRocket3, -1
	object_event  9,  4, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, MtMoonB2FJessieJamesText, EVENT_TOGGLE_MT_MOON_B2F_JAMES
	object_event 12,  6, SPRITE_ICE_BOULDER_FOSSILS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MtMoonB2FDomeFossilScript, EVENT_TOGGLE_MT_MOON_B2F_FOSSIL_1
	object_event 13,  6, SPRITE_ICE_BOULDER_FOSSILS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MtMoonB2FHelixFossilScript, EVENT_TOGGLE_MT_MOON_B2F_FOSSIL_2
	itemball_event 25, 21, HP_UP, 1, EVENT_MT_MOON_B2F_HP_UP
	tmhmball_event 29,  5, TM_DYNAMICPUNCH, EVENT_MT_MOON_B2F_TM_DYNAMICPUNCH

	object_const_def
	const MTMOONB2F_SUPER_NERD
	const MTMOONB2F_JESSIE
	const MTMOONB2F_ROCKET1
	const MTMOONB2F_ROCKET2
	const MTMOONB2F_ROCKET3
	const MTMOONB2F_JAMES
	const MTMOONB2F_DOME_FOSSIL
	const MTMOONB2F_HELIX_FOSSIL
	const MTMOONB2F_HP_UP
	const MTMOONB2F_TM_MEGA_PUNCH

; Yellow turns off wild battles inside the fossil area (11-14, 5-8) once
; the Super Nerd is beaten: engine/events/yellow/fixup_maps.asm
; (YellowNoWildBattleZones).

MtMoonB2FSuperNerdTrigger:
	checkevent EVENT_GOT_DOME_FOSSIL
	iftruefwd .end
	checkevent EVENT_GOT_HELIX_FOSSIL
	iftruefwd .end
	sjumpfwd MtMoonB2FSuperNerdBattle

.end
	end

MtMoonB2FSuperNerdScript:
	faceplayer
	checkevent EVENT_BEAT_MT_MOON_EXIT_SUPER_NERD
	iffalsefwd MtMoonB2FSuperNerdBattle
	checkevent EVENT_GOT_DOME_FOSSIL
	iftrue_jumptext MtMoonB2FSuperNerdTheresAPokemonLabText
	checkevent EVENT_GOT_HELIX_FOSSIL
	iftrue_jumptext MtMoonB2FSuperNerdTheresAPokemonLabText
	jumptext MtMoonB2fSuperNerdEachTakeOneText

MtMoonB2FSuperNerdBattle:
	showtext MtMoonB2FSuperNerdTheyreBothMineText
	winlosstext MtMoonB2FSuperNerdOkIllShareText, 0
	loadtrainer SUPER_NERD, MIGUEL
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_MT_MOON_EXIT_SUPER_NERD
	checkscene
	ifequalfwd SCENE_MTMOONB2F_SUPER_NERD, .noop
	setscene SCENE_MTMOONB2F_JESSIE_JAMES
	end

.noop
	setscene SCENE_MTMOONB2F_NOOP
	end

MtMoonB2FDomeFossilScript:
	opentext
	writetext MtMoonB2FDomeFossilYouWantText
	yesorno
	iffalse_endtext
	giveitem DOME_FOSSIL, iffalse_jumpopenedtext MtMoonB2FYouHaveNoRoomText
	getitemname DOME_FOSSIL, STRING_BUFFER_3
	writetext MtMoonB2FReceivedFossilText
	playsound SFX_KEY_ITEM
	waitsfx
	waitbutton
	closetext
	disappear MTMOONB2F_DOME_FOSSIL
	setevent EVENT_GOT_DOME_FOSSIL
	; Yellow: Pikachu steps aside when it stands below the Dome Fossil
	special PikachuFollowerHide
	applymovement MTMOONB2F_SUPER_NERD, MtMoonB2FSuperNerdToHelixMovement
	sjumpfwd MtMoonB2FSuperNerdTakesOtherFossil

MtMoonB2FHelixFossilScript:
	opentext
	writetext MtMoonB2FHelixFossilYouWantText
	yesorno
	iffalse_endtext
	giveitem HELIX_FOSSIL, iffalse_jumpopenedtext MtMoonB2FYouHaveNoRoomText
	getitemname HELIX_FOSSIL, STRING_BUFFER_3
	writetext MtMoonB2FReceivedFossilText
	playsound SFX_KEY_ITEM
	waitsfx
	waitbutton
	closetext
	disappear MTMOONB2F_HELIX_FOSSIL
	setevent EVENT_GOT_HELIX_FOSSIL
	; Yellow: Pikachu steps aside when it stands below the Helix Fossil
	special PikachuFollowerHide
	applyonemovement MTMOONB2F_SUPER_NERD, step_up
MtMoonB2FSuperNerdTakesOtherFossil:
	opentext
	writetext MtMoonB2FSuperNerdThenThisIsMineText
	playsound SFX_KEY_ITEM
	waitsfx
	waitbutton
	closetext
	checkevent EVENT_GOT_HELIX_FOSSIL
	iftruefwd .took_dome
	disappear MTMOONB2F_HELIX_FOSSIL
	end

.took_dome
	disappear MTMOONB2F_DOME_FOSSIL
	end

MtMoonB2FSuperNerdToHelixMovement:
	step_right
	step_up
	step_end

MtMoonB2FJessieJamesTrigger:
	playmusic MUSIC_JESSIE_JAMES_ENCOUNTER
	appear MTMOONB2F_JESSIE
	appear MTMOONB2F_JAMES
	; hidden again on a loss, as in Yellow
	setevent EVENT_TOGGLE_MT_MOON_B2F_JESSIE
	setevent EVENT_TOGGLE_MT_MOON_B2F_JAMES
	showtext MtMoonJessieJamesText1
	turnobject PLAYER, UP
	showemote EMOTE_SHOCK, PLAYER, 20
	applyonemovement PLAYER, step_up
	applymovement MTMOONB2F_JESSIE, MtMoonB2FJessieMovement
	turnobject MTMOONB2F_JESSIE, DOWN
	applymovement MTMOONB2F_JAMES, MtMoonB2FJamesMovement
	turnobject MTMOONB2F_JAMES, LEFT
	showtext MtMoonJessieJamesText2
	winlosstext MtMoonJessieJamesText3, 0
	loadtrainer JESSIE_JAMES, JESSIE_JAMES_MT_MOON
	startbattle
	reloadmapafterbattle
	turnobject MTMOONB2F_JESSIE, DOWN
	turnobject MTMOONB2F_JAMES, DOWN
	showtext MtMoonJessieJamesText4
	playmusic MUSIC_JESSIE_JAMES_ENCOUNTER
	special FadeOutPalettes
	disappear MTMOONB2F_JESSIE
	disappear MTMOONB2F_JAMES
	pause 3
	special FadeInPalettes
	setevent EVENT_BEAT_MT_MOON_3_JESSIE_JAMES
	checkscene
	ifequalfwd SCENE_MTMOONB2F_JESSIE_JAMES, .noop
	setscene SCENE_MTMOONB2F_SUPER_NERD
	sjumpfwd .done

.noop
	setscene SCENE_MTMOONB2F_NOOP
.done
	special RestartMapMusic
	end

MtMoonB2FJessieMovement:
	fast_step_left
MtMoonB2FJamesMovement:
	fast_step_left
	fast_step_left
	fast_step_left
	fast_step_left
	fast_step_left
	step_end

GenericTrainerMtMoonB2FRocket1:
	generictrainer GRUNTM, GRUNTM_GREG, EVENT_BEAT_MT_MOON_3_TRAINER_0, .SeenText, .BeatenText

	text "Darn it all! My"
	line "associates won't"
	cont "stand for this!"
	done

.SeenText:
	text "We, Team Rocket,"
	line "are #mon"
	cont "gangsters!"
	done

.BeatenText:
	text "I blew"
	line "it!"
	done

GenericTrainerMtMoonB2FRocket2:
	generictrainer GRUNTM, GRUNTM_JOSH, EVENT_BEAT_MT_MOON_3_TRAINER_1, .SeenText, .BeatenText

	text "If you find a"
	line "fossil, give it"
	cont "to me and scram!"
	done

.SeenText:
	text "We're pulling a"
	line "big job here!"
	cont "Get lost, kid!"
	done

.BeatenText:
	text "So, you"
	line "are good."
	done

GenericTrainerMtMoonB2FRocket3:
	generictrainer GRUNTM, GRUNTM_EDDIE, EVENT_BEAT_MT_MOON_3_TRAINER_2, .SeenText, .BeatenText

	text "#mon lived"
	line "here long before"
	cont "people came."
	done

.SeenText:
	text "Little kids"
	line "should leave"
	cont "grown-ups alone!"
	done

.BeatenText:
	text "I'm"
	line "steamed!"
	done

MtMoonB2FJessieJamesText:
	text_end

MtMoonB2FDomeFossilYouWantText:
	text "You want the"
	line "Dome Fossil?"
	done

MtMoonB2FHelixFossilYouWantText:
	text "You want the"
	line "Helix Fossil?"
	done

MtMoonJessieJamesText1:
	text "Stop right there!@"
	text_end

MtMoonJessieJamesText2:
	text "That fossil is"
	line "Team Rocket's!"

	para "Surrender now, or "
	line "prepare to fight!"
	done

MtMoonJessieJamesText3:
	text "A"
	line "brat beat us?"
	done

MtMoonJessieJamesText4:
	text "Team Rocket, blast"
	line "off at the speed"
	cont "of light!@"
	text_end

MtMoonB2FReceivedFossilText:
	text "<PLAYER> got the"
	line "@"
	text_ram wStringBuffer3
	text "!@"
	text_end

MtMoonB2FYouHaveNoRoomText:
	text "Look, you've got"
	line "no room for this."
	done

MtMoonB2FSuperNerdTheyreBothMineText:
	text "Hey, stop!"

	para "I found these"
	line "fossils! They're"
	cont "both mine!"
	done

MtMoonB2FSuperNerdOkIllShareText:
	text "OK!"
	line "I'll share!"
	done

MtMoonB2fSuperNerdEachTakeOneText:
	text "We'll each take"
	line "one!"
	cont "No being greedy!"
	done

MtMoonB2FSuperNerdTheresAPokemonLabText:
	text "Far away, on"
	line "Cinnabar Island,"
	cont "there's a #mon"
	cont "Lab."

	para "They do research"
	line "on regenerating"
	cont "fossils."
	done

MtMoonB2FSuperNerdThenThisIsMineText:
	text "All right. Then"
	line "this is mine!@"
	text_end
