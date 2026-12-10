RedsHouse1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/RedsHouse1F.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  1, BGEVENT_READ, RedsHouse1FTVScript

	def_object_events
	object_event 5, 4, SPRITE_MOM, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, RedsHouse1FMomScript, -1

RedsHouse1FMomScript:
	checkevent EVENT_GOT_STARTER
	iffalse_jumptextfaceplayer RedsHouse1FMomWakeUpText
	showtextfaceplayer RedsHouse1FMomYouShouldRestText
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	playmusic MUSIC_HEAL
	special HealParty
	callasm RefreshFollowingPikachu
	pause 60
	special Special_FadeInQuickly
	special RestartMapMusic
	jumptext RedsHouse1FMomLookingGreatText

RedsHouse1FTVScript:
	readvar VAR_FACING
	ifequalfwd UP, .movie
	jumptext RedsHouse1FTVWrongSideText

.movie
	jumptext RedsHouse1FTVStandByMeMovieText

RedsHouse1FMomWakeUpText:
	text "MOM: Right."
	line "All kids leave"
	cont "home someday."
	cont "It said so on TV."
	para "PROF.OAK, next"
	line "door, is looking"
	cont "for you."
	done

RedsHouse1FMomYouShouldRestText:
	text "MOM: <PLAYER>, if"
	line "you drive your"
	cont "POKéMON too hard,"
	cont "they'll dislike"
	cont "you."
	para "You should take a"
	line "rest."
	done

RedsHouse1FMomLookingGreatText:
	text "MOM: Oh good!"
	line "You and your"
	cont "POKéMON are"
	cont "looking great!"
	cont "Take care now!"
	done

RedsHouse1FTVStandByMeMovieText:
	text "There's a movie"
	line "on TV. Four boys"
	cont "are walking on"
	cont "railroad tracks."
	para "I better go too."
	done

RedsHouse1FTVWrongSideText:
	text "Oops, wrong side."
	done
