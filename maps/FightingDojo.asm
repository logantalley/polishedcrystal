FightingDojo_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, SAFFRON_CITY, 2
	warp_event  5, 11, SAFFRON_CITY, 2

	def_coord_events
	coord_event  4,  3, SCENE_ALWAYS, FightingDojoMasterSpotsPlayerScript

	def_bg_events
	bg_event  3,  9, BGEVENT_UP, FightingDojoSignScript
	bg_event  6,  9, BGEVENT_UP, FightingDojoSignScript
	bg_event  4,  0, BGEVENT_UP, FightingDojoEnemiesScript
	bg_event  5,  0, BGEVENT_UP, FightingDojoWhatGoesAroundScript

	def_object_events
	object_event  5,  3, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, FightingDojoKarateMasterScript, -1 ; trainer BLACKBELT_T, BLACKBELT_T_TROY
	object_event  3,  4, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerFightingDojoBlackbelt1, -1
	object_event  3,  6, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerFightingDojoBlackbelt2, -1
	object_event  5,  5, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerFightingDojoBlackbelt3, -1
	object_event  5,  7, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerFightingDojoBlackbelt4, -1
	object_event  4,  1, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, FightingDojoHitmonleePokeBallScript, EVENT_TOGGLE_FIGHTING_DOJO_GIFT_1
	object_event  5,  1, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, FightingDojoHitmonchanPokeBallScript, EVENT_TOGGLE_FIGHTING_DOJO_GIFT_2

	object_const_def
	const FIGHTINGDOJO_KARATE_MASTER
	const FIGHTINGDOJO_BLACKBELT1
	const FIGHTINGDOJO_BLACKBELT2
	const FIGHTINGDOJO_BLACKBELT3
	const FIGHTINGDOJO_BLACKBELT4
	const FIGHTINGDOJO_HITMONLEE_POKE_BALL
	const FIGHTINGDOJO_HITMONCHAN_POKE_BALL

FightingDojoMasterSpotsPlayerScript:
	checkevent EVENT_BEAT_KARATE_MASTER
	iftrue DoNothingScript
	turnobject PLAYER, RIGHT
	turnobject FIGHTINGDOJO_KARATE_MASTER, LEFT
FightingDojoKarateMasterScript:
	checkevent EVENT_DEFEATED_FIGHTING_DOJO
	iftrue_jumptextfaceplayer FightingDojoKarateMasterStayAndTrainWithUsText
	checkevent EVENT_BEAT_KARATE_MASTER
	iftrue_jumptextfaceplayer FightingDojoKarateMasterIWillGiveYouAPokemonText
	showtextfaceplayer FightingDojoKarateMasterText
	winlosstext FightingDojoKarateMasterDefeatedText, 0
	loadtrainer BLACKBELT_T, BLACKBELT_T_TROY
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_KARATE_MASTER
	setevent EVENT_BEAT_FIGHTING_DOJO_TRAINER_0
	setevent EVENT_BEAT_FIGHTING_DOJO_TRAINER_1
	setevent EVENT_BEAT_FIGHTING_DOJO_TRAINER_2
	setevent EVENT_BEAT_FIGHTING_DOJO_TRAINER_3
	jumptextfaceplayer FightingDojoKarateMasterIWillGiveYouAPokemonText

FightingDojoHitmonleePokeBallScript:
	checkevent EVENT_GOT_HITMONLEE
	iftrue_jumptext FightingDojoBetterNotGetGreedyText
	checkevent EVENT_GOT_HITMONCHAN
	iftrue_jumptext FightingDojoBetterNotGetGreedyText
	setmonval HITMONLEE
	special Special_YellowShowDexEntry
	opentext
	writetext FightingDojoHitmonleePokeBallText
	yesorno
	iffalse_endtext
	givepoke HITMONLEE, 30
	iffalse_endtext
	closetext
	disappear FIGHTINGDOJO_HITMONLEE_POKE_BALL
	setevent EVENT_GOT_HITMONLEE
	setevent EVENT_DEFEATED_FIGHTING_DOJO
	end

FightingDojoHitmonchanPokeBallScript:
	checkevent EVENT_GOT_HITMONLEE
	iftrue_jumptext FightingDojoBetterNotGetGreedyText
	checkevent EVENT_GOT_HITMONCHAN
	iftrue_jumptext FightingDojoBetterNotGetGreedyText
	setmonval HITMONCHAN
	special Special_YellowShowDexEntry
	opentext
	writetext FightingDojoHitmonchanPokeBallText
	yesorno
	iffalse_endtext
	givepoke HITMONCHAN, 30
	iffalse_endtext
	closetext
	disappear FIGHTINGDOJO_HITMONCHAN_POKE_BALL
	setevent EVENT_GOT_HITMONCHAN
	setevent EVENT_DEFEATED_FIGHTING_DOJO
	end

FightingDojoSignScript:
	jumpthistext

	text "Fighting Dojo"
	done

FightingDojoEnemiesScript:
	jumpthistext

	text "Enemies on every"
	line "side!"
	done

FightingDojoWhatGoesAroundScript:
	jumpthistext

	text "What goes around"
	line "comes around!"
	done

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
	done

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
