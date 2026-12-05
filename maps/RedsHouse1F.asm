RedsHouse1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, PALLET_TOWN, 1
	warp_event  3,  7, PALLET_TOWN, 1
	warp_event  7,  1, REDS_HOUSE_2F, 1

	def_coord_events

	def_bg_events
	bg_event  3,  1, BGEVENT_READ, RedsHouse1FTVScript

	def_object_events
	object_event  5,  4, SPRITE_REDS_MOM, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, RedsHouse1FMomScript, -1

	object_const_def
	const REDSHOUSE1F_MOM

RedsHouse1FMomScript:
	faceplayer
	checkevent EVENT_GOT_STARTER
	iffalse_jumptext RedsHouse1FMomWakeUpText
	showtext RedsHouse1FMomYouShouldRestText
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	playmusic MUSIC_HEAL
	special HealParty
	pause 60
	special Special_FadeInQuickly
	special RestartMapMusic
	jumptext RedsHouse1FMomLookingGreatText

RedsHouse1FTVScript:
	readvar VAR_FACING
	ifequalfwd UP, .Movie
	jumptext RedsHouse1FTVWrongSideText

.Movie:
	jumptext RedsHouse1FTVStandByMeMovieText

RedsHouse1FMomWakeUpText:
	text "Mom: Right."
	line "All boys leave"
	cont "home someday."
	cont "It said so on TV."

	para "Prof.Oak, next"
	line "door, is looking"
	cont "for you."
	done

RedsHouse1FTVStandByMeMovieText:
	text "There's a movie"
	line "on TV. Four boys"
	cont "are walking on"
	cont "railroad tracks."

	para "I better go too."
	done

RedsHouse1FMomYouShouldRestText:
	text "Mom: <PLAYER>, if"
	line "you drive your"
	cont "#mon too hard,"
	cont "they'll dislike"
	cont "you."

	para "You should take a"
	line "rest."
	done

RedsHouse1FMomLookingGreatText:
	text "Mom: Oh good!"
	line "You and your"
	cont "#mon are"
	cont "looking great!"
	cont "Take care now!"
	done

RedsHouse1FTVWrongSideText:
	text "Oops, wrong side."
	done
