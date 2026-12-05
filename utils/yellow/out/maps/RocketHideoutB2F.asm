; yellow-import: generated sha1 c737dc3b397df083e8055bad31f33588b4192f6c (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
RocketHideoutB2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 27,  8, ROCKET_HIDEOUT_B1F, 1
	warp_event 21,  8, ROCKET_HIDEOUT_B3F, 1
	warp_event 24, 19, ROCKET_HIDEOUT_ELEVATOR, 1
	warp_event 21, 22, ROCKET_HIDEOUT_B1F, 4
	warp_event 25, 19, ROCKET_HIDEOUT_ELEVATOR, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 20, 12, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRocketHideoutB2FRocket, -1
	itemball_event  1, 11, MOON_STONE, 1, EVENT_ROCKET_HIDEOUT_B2F_MOON_STONE
	itemball_event 16,  8, NUGGET, 1, EVENT_ROCKET_HIDEOUT_B2F_NUGGET
	tmhmball_event  6, 12, TM_IRON_TAIL, EVENT_ROCKET_HIDEOUT_B2F_TM_IRON_TAIL
	itemball_event  3, 21, SUPER_POTION, 1, EVENT_ROCKET_HIDEOUT_B2F_SUPER_POTION

	object_const_def
	const ROCKETHIDEOUTB2F_ROCKET
	const ROCKETHIDEOUTB2F_MOON_STONE
	const ROCKETHIDEOUTB2F_NUGGET
	const ROCKETHIDEOUTB2F_TM_HORN_DRILL
	const ROCKETHIDEOUTB2F_SUPER_POTION

GenericTrainerRocketHideoutB2FRocket:
	generictrainer GRUNTM, GRUNTM_CHAD, EVENT_BEAT_ROCKET_HIDEOUT_2_TRAINER_0, .SeenText, .BeatenText

	text "The Team Rocket"
	line "HQ has 4 basement"
	cont "floors. Can you"
	cont "reach the Boss?"
	done

.SeenText:
	text "Boss said you can"
	line "see GHOSTs with"
	cont "the Silph Scope!"
	done

.BeatenText:
	text "I"
	line "surrender!"
	done
