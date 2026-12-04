; yellow-import: generated sha1 940717d148c034a1eec8efa42370df47d472fd56 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
RocketHideoutB4F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 19, 10, ROCKET_HIDEOUT_B3F, 2
	warp_event 24, 15, ROCKET_HIDEOUT_ELEVATOR, 1
	warp_event 25, 15, ROCKET_HIDEOUT_ELEVATOR, 2

	def_coord_events

	def_bg_events
	bg_event 25,  1, BGEVENT_ITEM + SUPER_POTION, EVENT_ROCKET_HIDEOUT_B4F_HIDDEN_SUPER_POTION

	def_object_events
	object_event 25,  3, SPRITE_GIOVANNI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, RocketHideoutB4FGiovanniScript, EVENT_TOGGLE_ROCKET_HIDEOUT_B4F_GIOVANNI ; trainer GIOVANNI, GIOVANNI_HIDEOUT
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

RocketHideoutB4FGiovanniScript:
; TODO(yellow): scripted in Yellow (RocketHideoutB4FGiovanniText): checks EVENT_BEAT_ROCKET_HIDEOUT_GIOVANNI; jp .beat_giovanni; text .ImpressedYouGotHereText; text .WhatCannotBeText; call SaveEndBattleTextPointers; call EngageMapTrainer; call InitBattleEnemyParameters; text RocketHide…
	jumptext RocketHideoutB4FGiovanniImpressedYouGotHereText

GenericTrainerRocketHideoutB4FRocket:
	generictrainer GRUNTM, GRUNTM_EARL, EVENT_BEAT_ROCKET_HIDEOUT_4_TRAINER_2, .SeenText, .BeatenText

	; TODO(yellow): RocketHideoutB4FRocketAfterBattleText is not plain text (text_asm)
	text "…"
	done

.SeenText:
	text "The elevator"
	line "doesn't work? Who"
	cont "has the Lift Key?"
	done

.BeatenText:
	; TODO(yellow): RocketHideoutB4FRocketEndBattleText is not plain text (text_asm)
	text "…"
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
	line "brat!@"
	text_end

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
	prompt

RocketHideoutJessieJamesText4:
	text "Looks like Team"
	line "Rocket's blasting"
	cont "off again!@"
	text_end

RocketHideoutB4FGiovanniWhatCannotBeText:
	text "What!"
	line "This cannot be!"
	prompt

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

RocketHideoutB4FRocketEndBattleText:
	text "No!"
	prompt

RocketHideoutB4FRocketAfterBattleText:
	text "Oh no! I dropped"
	line "the Lift Key!"
	done
