; yellow-import: generated sha1 073cc4a79de433a7112b27a5c62f0494275935d0 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 8 item(s); see utils/yellow/README.md
FightingDojo_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, SAFFRON_CITY, 2
	warp_event  5, 11, SAFFRON_CITY, 2

	def_coord_events

	def_bg_events
	bg_event  3,  9, BGEVENT_READ, FightingDojoHiddenPrintFightingDojoTextScript
	bg_event  6,  9, BGEVENT_READ, FightingDojoHiddenPrintFightingDojoText_2Script
	bg_event  4,  0, BGEVENT_READ, FightingDojoHiddenPrintFightingDojoText2Script
	bg_event  5,  0, BGEVENT_READ, FightingDojoHiddenPrintFightingDojoText3Script

	def_object_events
	object_event  5,  3, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, FightingDojoKarateMasterScript, -1 ; trainer BLACKBELT_T, BLACKBELT_T_TROY
	object_event  3,  4, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerFightingDojoBlackbelt1, -1
	object_event  3,  6, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerFightingDojoBlackbelt2, -1
	object_event  5,  5, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerFightingDojoBlackbelt3, -1
	object_event  5,  7, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerFightingDojoBlackbelt4, -1
	object_event  4,  1, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_COMMAND, jumptext, FightingDojoHitmonleePokeBallText, EVENT_TOGGLE_FIGHTING_DOJO_GIFT_1
	object_event  5,  1, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_COMMAND, jumptext, FightingDojoHitmonchanPokeBallText, EVENT_TOGGLE_FIGHTING_DOJO_GIFT_2

	object_const_def
	const FIGHTINGDOJO_KARATE_MASTER
	const FIGHTINGDOJO_BLACKBELT1
	const FIGHTINGDOJO_BLACKBELT2
	const FIGHTINGDOJO_BLACKBELT3
	const FIGHTINGDOJO_BLACKBELT4
	const FIGHTINGDOJO_HITMONLEE_POKE_BALL
	const FIGHTINGDOJO_HITMONCHAN_POKE_BALL

FightingDojoKarateMasterScript:
; TODO(yellow): scripted in Yellow (FightingDojoKarateMasterText): checks EVENT_DEFEATED_FIGHTING_DOJO; jp .defeated_dojo; checks EVENT_BEAT_KARATE_MASTER; jp .defeated_master; text .Text; text .DefeatedText; call SaveEndBattleTextPointers; call EngageMapTrainer; call InitBattleEnemyPa…
	jumptext FightingDojoKarateMasterText

GenericTrainerFightingDojoBlackbelt1:
	generictrainer BLACKBELT_T, BLACKBELT_T_VERN, EVENT_BEAT_FIGHTING_DOJO_TRAINER_0, .SeenText, .BeatenText

	text "You wait 'til you"
	line "see our Master!"

	para "I'm a small fry"
	line "compared to him!"
	done

.SeenText:
	text "Hoargh! Take your"
	line "shoes off!"
	done

.BeatenText:
	text "I give"
	line "up!"
	done

GenericTrainerFightingDojoBlackbelt2:
	generictrainer BLACKBELT_T, BLACKBELT_T_WYATT, EVENT_BEAT_FIGHTING_DOJO_TRAINER_1, .SeenText, .BeatenText

	text "Our Master is a"
	line "pro fighter!"
	done

.SeenText:
	text "I hear you're"
	line "good! Show me!"
	done

.BeatenText:
	text "Judge!"
	line "1 point!"
	done

GenericTrainerFightingDojoBlackbelt3:
	generictrainer BLACKBELT_T, BLACKBELT_T_BEN, EVENT_BEAT_FIGHTING_DOJO_TRAINER_2, .SeenText, .BeatenText

	text "The only thing"
	line "that frightens us"
	cont "is psychic power!"
	done

.SeenText:
	text "Nothing tough"
	line "frightens me!"

	para "I break boulders"
	line "for training!"
	done

.BeatenText:
	text "Yow!"
	line "Stubbed fingers!"
	done

GenericTrainerFightingDojoBlackbelt4:
	generictrainer BLACKBELT_T, BLACKBELT_T_CALVIN, EVENT_BEAT_FIGHTING_DOJO_TRAINER_3, .SeenText, .BeatenText

	text "The prime fighters"
	line "across the land"
	cont "train here."
	done

.SeenText:
	text "Hoohah!"

	para "You're trespassing"
	line "in our Fighting"
	cont "Dojo!"
	done

.BeatenText:
	text "Oof!"
	line "I give up!"
	done

FightingDojoHiddenPrintFightingDojoTextScript:
; TODO(yellow): hidden event PrintFightingDojoText, SPRITE_FACING_UP
	end

FightingDojoHiddenPrintFightingDojoText_2Script:
; TODO(yellow): hidden event PrintFightingDojoText, SPRITE_FACING_UP
	end

FightingDojoHiddenPrintFightingDojoText2Script:
; TODO(yellow): hidden event PrintFightingDojoText2, SPRITE_FACING_UP
	end

FightingDojoHiddenPrintFightingDojoText3Script:
; TODO(yellow): hidden event PrintFightingDojoText3, SPRITE_FACING_UP
	end

FightingDojoKarateMasterText:
	text "Grunt!"

	para "I am the Karate"
	line "Master! I am the"
	cont "Leader here!"

	para "You wish to"
	line "challenge us?"
	cont "Expect no mercy!"

	para "Fwaaa!"
	done

FightingDojoHitmonleePokeBallText:
	text "You want the"
	line "hard-kicking"
	cont "Hitmonlee?"
	done

FightingDojoHitmonchanPokeBallText:
	text "You want the"
	line "piston-punching"
	cont "Hitmonchan?"
	done

FightingDojoKarateMasterDefeatedText:
	text "Hwa!"
	line "Arrgh! Beaten!"
	prompt

FightingDojoKarateMasterIWillGiveYouAPokemonText:
	text "Indeed, I have"
	line "lost!"

	para "But, I beseech"
	line "you, do not take"
	cont "our emblem as"
	cont "your trophy!"

	para "In return, I will"
	line "give you a prized"
	cont "fighting #mon!"

	para "Choose whichever"
	line "one you like!"
	done

FightingDojoKarateMasterStayAndTrainWithUsText:
	text "Ho!"

	para "Stay and train at"
	line "Karate with us!"
	done

FightingDojoBetterNotGetGreedyText:
	text "Better not get"
	line "greedy..."
	done
