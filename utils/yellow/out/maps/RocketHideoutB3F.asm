; yellow-import: generated sha1 15d3bea1811044ed1e55e7b01150d2f25f316e23 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
RocketHideoutB3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 25,  6, ROCKET_HIDEOUT_B2F, 2
	warp_event 19, 18, ROCKET_HIDEOUT_B4F, 1

	def_coord_events

	def_bg_events
	bg_event 27, 17, BGEVENT_ITEM + NUGGET, EVENT_ROCKET_HIDEOUT_B3F_HIDDEN_NUGGET

	def_object_events
	object_event 10, 22, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRocketHideoutB3FRocket1, -1
	object_event 26, 12, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRocketHideoutB3FRocket2, -1
	tmhmball_event 26, 17, TM_GIGA_IMPACT, EVENT_ROCKET_HIDEOUT_B3F_TM_GIGA_IMPACT
	itemball_event 20, 14, RARE_CANDY, 1, EVENT_ROCKET_HIDEOUT_B3F_RARE_CANDY

	object_const_def
	const ROCKETHIDEOUTB3F_ROCKET1
	const ROCKETHIDEOUTB3F_ROCKET2
	const ROCKETHIDEOUTB3F_TM_DOUBLE_EDGE
	const ROCKETHIDEOUTB3F_RARE_CANDY

GenericTrainerRocketHideoutB3FRocket1:
	generictrainer GRUNTM, GRUNTM_COREY, EVENT_BEAT_ROCKET_HIDEOUT_3_TRAINER_0, .SeenText, .BeatenText

	text "Silph Scope?"
	line "The machine the"
	cont "Boss stole. It's"
	cont "here somewhere."
	done

.SeenText:
	text "Stop meddling in"
	line "Team Rocket's"
	cont "affairs!"
	done

.BeatenText:
	text "Oof!"
	line "Taken down!"
	done

GenericTrainerRocketHideoutB3FRocket2:
	generictrainer GRUNTM, GRUNTM_DALE, EVENT_BEAT_ROCKET_HIDEOUT_3_TRAINER_1, .SeenText, .BeatenText

	text "Go ahead and go!"
	line "But, you need the"
	cont "Lift Key to run"
	cont "the elevator!"
	done

.SeenText:
	text "We got word from"
	line "upstairs that you"
	cont "were coming!"
	done

.BeatenText:
	text "What?"
	line "I lost? No!"
	done
