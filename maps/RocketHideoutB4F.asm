RocketHideoutB4F_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_ROCKETHIDEOUTB4F_JESSIE_JAMES
	scene_const SCENE_ROCKETHIDEOUTB4F_NOOP

	def_callbacks
	callback MAPCALLBACK_OBJECTS, RocketHideoutB4FObjectsCallback

	def_warp_events
	warp_event 19, 10, ROCKET_HIDEOUT_B3F, 2
	warp_event 24, 15, ROCKET_HIDEOUT_ELEVATOR, 1
	warp_event 25, 15, ROCKET_HIDEOUT_ELEVATOR, 2

	def_coord_events
	coord_event 24, 14, SCENE_ROCKETHIDEOUTB4F_JESSIE_JAMES, RocketHideoutB4FJessieJamesRightScript
	coord_event 25, 14, SCENE_ROCKETHIDEOUTB4F_JESSIE_JAMES, RocketHideoutB4FJessieJamesLeftScript

	def_bg_events
	bg_event 25,  1, BGEVENT_ITEM + SUPER_POTION, EVENT_ROCKET_HIDEOUT_B4F_HIDDEN_SUPER_POTION

	def_object_events
	object_event 25,  3, SPRITE_GIOVANNI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, RocketHideoutB4FGiovanniScript, EVENT_TOGGLE_ROCKET_HIDEOUT_B4F_GIOVANNI
	object_event 25, 10, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RocketHideoutB4FJessieJamesText, EVENT_TOGGLE_ROCKET_HIDEOUT_B4F_JAMES
	object_event 24, 10, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RocketHideoutB4FJessieJamesText, EVENT_TOGGLE_ROCKET_HIDEOUT_B4F_JESSIE
	object_event 11,  2, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerRocketHideoutB4FRocket, -1
	itemball_event 10, 12, HP_UP, 1, EVENT_ROCKET_HIDEOUT_B4F_HP_UP
	tmhmball_event  9,  4, TM_AERIAL_ACE, EVENT_ROCKET_HIDEOUT_B4F_TM_AERIAL_ACE
	itemball_event 12, 20, IRON, 1, EVENT_ROCKET_HIDEOUT_B4F_IRON
	keyitemball_event 25,  2, SILPHSCOPE2, EVENT_ROCKET_HIDEOUT_B4F_SILPHSCOPE2
	keyitemball_event 10,  2, LIFT_KEY, EVENT_ROCKET_HIDEOUT_B4F_LIFT_KEY

	object_const_def
	const ROCKETHIDEOUTB4F_GIOVANNI
	const ROCKETHIDEOUTB4F_JAMES
	const ROCKETHIDEOUTB4F_JESSIE
	const ROCKETHIDEOUTB4F_ROCKET
	const ROCKETHIDEOUTB4F_HP_UP
	const ROCKETHIDEOUTB4F_TM_RAZOR_WIND
	const ROCKETHIDEOUTB4F_IRON
	const ROCKETHIDEOUTB4F_SILPH_SCOPE
	const ROCKETHIDEOUTB4F_LIFT_KEY

RocketHideoutB4FObjectsCallback:
	checkevent EVENT_BEAT_ROCKET_HIDEOUT_4_JESSIE_JAMES
	iffalsefwd .jessie_james
	setscene SCENE_ROCKETHIDEOUTB4F_NOOP
.jessie_james
	; the Silph Scope and Lift Key balls appear after Giovanni / the Rocket drop them
	checkevent EVENT_BEAT_ROCKET_HIDEOUT_GIOVANNI
	iftruefwd .scope
	disappear ROCKETHIDEOUTB4F_SILPH_SCOPE
.scope
	checkevent EVENT_BEAT_ROCKET_HIDEOUT_4_TRAINER_2
	iftruefwd .dropped_lift_key
	disappear ROCKETHIDEOUTB4F_LIFT_KEY
	endcallback

.dropped_lift_key
	checkevent EVENT_ROCKET_DROPPED_LIFT_KEY
	iftruefwd .lift_key
	setevent EVENT_ROCKET_DROPPED_LIFT_KEY
	appear ROCKETHIDEOUTB4F_LIFT_KEY
.lift_key
	endcallback

RocketHideoutB4FGiovanniScript:
	faceplayer
	checkevent EVENT_BEAT_ROCKET_HIDEOUT_GIOVANNI
	iftrue_jumptext RocketHideoutB4FGiovanniHopeWeMeetAgainText
	showtext RocketHideoutB4FGiovanniImpressedYouGotHereText
	winlosstext RocketHideoutB4FGiovanniWhatCannotBeText, 0
	loadtrainer GIOVANNI, GIOVANNI_HIDEOUT
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_ROCKET_HIDEOUT_GIOVANNI
	showtext RocketHideoutB4FGiovanniHopeWeMeetAgainText
	special FadeOutPalettes
	disappear ROCKETHIDEOUTB4F_GIOVANNI
	appear ROCKETHIDEOUTB4F_SILPH_SCOPE
	pause 3
	special FadeInPalettes
	end

; player at x=24: James stops to the right, Jessie above
RocketHideoutB4FJessieJamesRightScript:
	clearevent EVENT_ROCKET_HIDEOUT_4_JESSIE_JAMES_ON_LEFT
	sjumpfwd RocketHideoutB4FJessieJamesScript

; player at x=25: James stops above, Jessie to the left
RocketHideoutB4FJessieJamesLeftScript:
	setevent EVENT_ROCKET_HIDEOUT_4_JESSIE_JAMES_ON_LEFT
RocketHideoutB4FJessieJamesScript:
	playmusic MUSIC_JESSIE_JAMES_ENCOUNTER
	opentext
	writetext RocketHideoutJessieJamesText1
	pause 10
	closetext
	appear ROCKETHIDEOUTB4F_JAMES
	appear ROCKETHIDEOUTB4F_JESSIE
	checkevent EVENT_ROCKET_HIDEOUT_4_JESSIE_JAMES_ON_LEFT
	iftruefwd .on_left
	applymovement ROCKETHIDEOUTB4F_JAMES, RocketHideoutB4FFourStepsMovement
	turnobject ROCKETHIDEOUTB4F_JAMES, LEFT
	applymovement ROCKETHIDEOUTB4F_JESSIE, RocketHideoutB4FThreeStepsMovement
	turnobject ROCKETHIDEOUTB4F_JESSIE, DOWN
	sjumpfwd .battle
.on_left
	applymovement ROCKETHIDEOUTB4F_JAMES, RocketHideoutB4FThreeStepsMovement
	turnobject ROCKETHIDEOUTB4F_JAMES, DOWN
	applymovement ROCKETHIDEOUTB4F_JESSIE, RocketHideoutB4FFourStepsMovement
	turnobject ROCKETHIDEOUTB4F_JESSIE, RIGHT
.battle
	showtext RocketHideoutJessieJamesText2
	winlosstext RocketHideoutJessieJamesText3, 0
	loadtrainer JESSIE_JAMES, JESSIE_JAMES_HIDEOUT
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	turnobject ROCKETHIDEOUTB4F_JAMES, DOWN
	turnobject ROCKETHIDEOUTB4F_JESSIE, DOWN
	playmusic MUSIC_JESSIE_JAMES_ENCOUNTER
	opentext
	writetext RocketHideoutJessieJamesText4
	pause 64
	closetext
	special FadeOutPalettes
	disappear ROCKETHIDEOUTB4F_JAMES
	disappear ROCKETHIDEOUTB4F_JESSIE
	pause 3
	special FadeInPalettes
	setevent EVENT_BEAT_ROCKET_HIDEOUT_4_JESSIE_JAMES
	setscene SCENE_ROCKETHIDEOUTB4F_NOOP
	playmapmusic
	end

RocketHideoutB4FFourStepsMovement:
	fast_step_down
RocketHideoutB4FThreeStepsMovement:
	fast_step_down
	fast_step_down
	fast_step_down
	step_end

GenericTrainerRocketHideoutB4FRocket:
	generictrainer GRUNTM, GRUNTM_EARL, EVENT_BEAT_ROCKET_HIDEOUT_4_TRAINER_2, .SeenText, .BeatenText

	text "Oh no! I dropped"
	line "the Lift Key!"
	done

.SeenText:
	text "The elevator"
	line "doesn't work? Who"
	cont "has the Lift Key?"
	done

.BeatenText:
	text "No!"
	done

RocketHideoutB4FGiovanniImpressedYouGotHereText:
	text "So! I must say, I"
	line "am impressed you"
	cont "got here!"
	done

RocketHideoutB4FJessieJamesText:
	text_end

RocketHideoutJessieJamesText1:
	text "Not another step,"
	line "brat!"
	done

RocketHideoutJessieJamesText2:
	text "How dare you"
	line "humiliate us at"
	cont "Mt.Moon!"

	para "It's payback time,"
	line "you brat!"
	done

RocketHideoutJessieJamesText3:
	text "Such"
	line "a dreadful twerp!"
	done

RocketHideoutJessieJamesText4:
	text "Looks like Team"
	line "Rocket's blasting"
	cont "off again!"
	done

RocketHideoutB4FGiovanniWhatCannotBeText:
	text "What!"
	line "This cannot be!"
	done

RocketHideoutB4FGiovanniHopeWeMeetAgainText:
	text "I see that you"
	line "raise #mon"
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

