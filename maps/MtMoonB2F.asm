; yellow-import: generated sha1 4a8ab8a9aaedef07deaea7245b82e76faf7b01af (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 5 item(s); see utils/yellow/README.md
MtMoonB2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 25,  9, MT_MOON_B1F, 2
	warp_event 21, 17, MT_MOON_B1F, 5
	warp_event 15, 27, MT_MOON_B1F, 6
	warp_event  5,  7, MT_MOON_B1F, 7

	def_coord_events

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
	object_event 12,  6, SPRITE_ICE_BOULDER_FOSSILS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, MtMoonB2FDomeFossilYouWantText, EVENT_TOGGLE_MT_MOON_B2F_FOSSIL_1
	object_event 13,  6, SPRITE_ICE_BOULDER_FOSSILS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, MtMoonB2FHelixFossilYouWantText, EVENT_TOGGLE_MT_MOON_B2F_FOSSIL_2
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

; yellow: MtMoonB2F_Script also calls: ArePlayerCoordsInArray

MtMoonB2FSuperNerdScript:
; TODO(yellow): scripted in Yellow (MtMoonB2FSuperNerdText): checks EVENT_BEAT_MT_MOON_EXIT_SUPER_NERD; checks EVENT_GOT_DOME_FOSSIL; text MtMoonB2fSuperNerdEachTakeOneText; text MtMoonB2FSuperNerdTheyreBothMineText; text MtMoonB2FSuperNerdOkIllShareText; call SaveEndBattleTextPo…
	end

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
	prompt

MtMoonJessieJamesText4:
	text "Team Rocket, blast"
	line "off at the speed"
	cont "of light!@"
	text_end

MtMoonB2FReceivedFossilText:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> got the"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

MtMoonB2FYouHaveNoRoomText:
	text "Look, you've got"
	line "no room for this.@"
	text_end

MtMoonB2FSuperNerdTheyreBothMineText:
	text "Hey, stop!"

	para "I found these"
	line "fossils! They're"
	cont "both mine!"
	done

MtMoonB2FSuperNerdOkIllShareText:
	text "OK!"
	line "I'll share!"
	prompt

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
