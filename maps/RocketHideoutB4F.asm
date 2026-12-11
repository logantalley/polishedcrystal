RocketHideoutB4F_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_ROCKETHIDEOUTB4F_JESSIE_JAMES
	scene_script DoNothingScript, SCENE_ROCKETHIDEOUTB4F_NOOP

	def_callbacks
	callback MAPCALLBACK_OBJECTS, .HideJessieJames

INCLUDE "data/maps/yellow_warps/RocketHideoutB4F.asm"

	def_coord_events
	coord_event 24, 14, SCENE_ROCKETHIDEOUTB4F_JESSIE_JAMES, .JessieJamesLeftScript
	coord_event 25, 14, SCENE_ROCKETHIDEOUTB4F_JESSIE_JAMES, .JessieJamesRightScript

	def_bg_events
	bg_event 25,  1, BGEVENT_ITEM + SUPER_POTION, EVENT_ROCKET_HIDEOUT_B4F_HIDDEN_SUPER_POTION ; HiddenItems

	def_object_events
	object_event 25, 3, SPRITE_GIOVANNI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GiovanniScript, EVENT_HIDE_ROCKET_HIDEOUT_B4F_GIOVANNI ; TEXT_ROCKETHIDEOUTB4F_GIOVANNI, OPP_GIOVANNI, 1
	object_event 25, 10, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, DoNothingScript, EVENT_HIDE_ROCKET_HIDEOUT_B4F_JAMES ; TEXT_ROCKETHIDEOUTB4F_JAMES
	object_event 24, 10, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, DoNothingScript, EVENT_HIDE_ROCKET_HIDEOUT_B4F_JESSIE ; TEXT_ROCKETHIDEOUTB4F_JESSIE
	object_event 11, 2, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 1, .RocketTrainer, -1 ; TEXT_ROCKETHIDEOUTB4F_ROCKET, OPP_ROCKET, 18
	itemball_event 10, 12, HP_UP, 1, EVENT_HIDE_ROCKET_HIDEOUT_B4F_ITEM_1 ; TEXT_ROCKETHIDEOUTB4F_HP_UP
	tmhmball_event 9, 4, TM_AERIAL_ACE, EVENT_HIDE_ROCKET_HIDEOUT_B4F_ITEM_2 ; TEXT_ROCKETHIDEOUTB4F_TM_RAZOR_WIND
	itemball_event 12, 20, IRON, 1, EVENT_HIDE_ROCKET_HIDEOUT_B4F_ITEM_3 ; TEXT_ROCKETHIDEOUTB4F_IRON
	keyitemball_event 25, 2, SILPH_SCOPE, EVENT_HIDE_ROCKET_HIDEOUT_B4F_ITEM_4 ; TEXT_ROCKETHIDEOUTB4F_SILPH_SCOPE
	keyitemball_event 10, 2, LIFT_KEY, EVENT_HIDE_ROCKET_HIDEOUT_B4F_ITEM_5 ; TEXT_ROCKETHIDEOUTB4F_LIFT_KEY

	object_const_def
	const ROCKETHIDEOUTB4F_GIOVANNI
	const ROCKETHIDEOUTB4F_JAMES
	const ROCKETHIDEOUTB4F_JESSIE
	const ROCKETHIDEOUTB4F_ROCKET
	const ROCKETHIDEOUTB4F_HP_UP
	const ROCKETHIDEOUTB4F_TM
	const ROCKETHIDEOUTB4F_IRON
	const ROCKETHIDEOUTB4F_SILPH_SCOPE
	const ROCKETHIDEOUTB4F_LIFT_KEY

.HideJessieJames:
	hide_jessie_james ROCKETHIDEOUTB4F_JESSIE, ROCKETHIDEOUTB4F_JAMES

.JessieJamesLeftScript: ; player at (24,14): Jessie above, James to the right
	jessie_james ROCKETHIDEOUTB4F_JESSIE, ROCKETHIDEOUTB4F_JAMES, EVENT_BEAT_ROCKET_HIDEOUT_4_JESSIE_JAMES, 43, down, 3, 4, DOWN, LEFT, .JessieJames, SCENE_ROCKETHIDEOUTB4F_NOOP

.JessieJamesRightScript: ; player at (25,14): Jessie to the left, James above
	jessie_james ROCKETHIDEOUTB4F_JESSIE, ROCKETHIDEOUTB4F_JAMES, EVENT_BEAT_ROCKET_HIDEOUT_4_JESSIE_JAMES, 43, down, 4, 3, RIGHT, DOWN, .JessieJames, SCENE_ROCKETHIDEOUTB4F_NOOP

.GiovanniScript:
	faceplayer
	checkevent EVENT_BEAT_ROCKET_HIDEOUT_GIOVANNI
	iftrue_jumptext .GiovanniHopeWeMeetAgainText
	showtext .GiovanniImpressedText
	playmusic MUSIC_ROCKET_ENCOUNTER ; Yellow's sighting theme
	winlosstext .GiovanniCannotBeText, 0
	loadtrainer GIOVANNI, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_ROCKET_HIDEOUT_GIOVANNI
	showtext .GiovanniHopeWeMeetAgainText
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	disappear ROCKETHIDEOUTB4F_GIOVANNI
	appear ROCKETHIDEOUTB4F_SILPH_SCOPE
	pause 15
	special Special_FadeInQuickly
	end

.RocketTrainer: ; drops the Lift Key once beaten
	trainer GRUNTM, 18, EVENT_BEAT_ROCKET_HIDEOUT_4_TRAINER_2, .RocketSeenText, .RocketBeatenText, 0, .RocketAfterScript

.RocketAfterScript:
	checkjustbattled
	iffalse_jumptextfaceplayer .RocketAfterText
	setevent EVENT_ROCKET_DROPPED_LIFT_KEY
	appear ROCKETHIDEOUTB4F_LIFT_KEY
	end

.JessieJamesText1:
	text "Not another step,"
	line "brat!"
	done

.JessieJamesText2:
	text "How dare you"
	line "humiliate us at"
	cont "MT.MOON!"

	para "It's payback time,"
	line "you brat!"
	done

.JessieJamesText3:
	text "Such"
	line "a dreadful twerp!"
	done

.JessieJamesText4:
	text "Looks like TEAM"
	line "ROCKET's blasting"
	cont "off again!"
	done

.GiovanniImpressedText:
	text "So! I must say, I"
	line "am impressed you"
	cont "got here!"
	done

.GiovanniCannotBeText:
	text "WHAT!"
	line "This cannot be!"
	done

.GiovanniHopeWeMeetAgainText:
	text "I see that you"
	line "raise POKéMON"
	cont "with utmost care."

	para "A child like you"
	line "would never"
	cont "understand what I"
	cont "hope to achieve."

	para "I shall step"
	line "aside this time!"

	para "I hope we meet"
	line "again..."
	done

.RocketSeenText:
	text "The elevator"
	line "doesn't work? Who"
	cont "has the LIFT KEY?"
	done

.RocketBeatenText:
	text "No!"
	done

.RocketAfterText:
	text "Oh no! I dropped"
	line "the LIFT KEY!"
	done
