; yellow-import: generated sha1 1f4b41159d987327096952302c6f374dc19e3d01 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
SaffronCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, SaffronCityFlyPoint

	def_warp_events
	warp_event  7,  5, COPYCATS_HOUSE_1F, 1
	warp_event 26,  3, FIGHTING_DOJO, 1
	warp_event 34,  3, SAFFRON_GYM, 1
	warp_event 13, 11, SAFFRON_PIDGEY_HOUSE, 1
	warp_event 25, 11, SAFFRON_MART, 1
	warp_event 18, 21, SILPH_CO_1F, 1
	warp_event  9, 29, SAFFRON_POKECENTER, 1
	warp_event 29, 29, MR_PSYCHICS_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 17,  5, BGEVENT_JUMPTEXT, SaffronCitySignText
	bg_event 27,  5, BGEVENT_JUMPTEXT, SaffronCityFightingDojoSignText
	bg_event 35,  5, BGEVENT_JUMPTEXT, SaffronCityGymSignText
	bg_event 26, 11, BGEVENT_JUMPSTD, martsign
	bg_event 39, 19, BGEVENT_JUMPTEXT, SaffronCityTrainerTips1Text
	bg_event  5, 21, BGEVENT_JUMPTEXT, SaffronCityTrainerTips2Text
	bg_event 15, 21, BGEVENT_JUMPTEXT, SaffronCitySilphCoSignText
	bg_event 10, 29, BGEVENT_JUMPSTD, pokecentersign
	bg_event 27, 29, BGEVENT_JUMPTEXT, SaffronCityMrPsychicsHouseSignText
	bg_event  1, 19, BGEVENT_JUMPTEXT, SaffronCitySilphCoLatestProductSignText

	def_object_events
	object_event  7,  6, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityRocket1Text, EVENT_TOGGLE_SAFFRON_CITY_1
	object_event 20,  8, SPRITE_ROCKET, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityRocket2Text, EVENT_TOGGLE_SAFFRON_CITY_2
	object_event 34,  4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityRocket3Text, EVENT_TOGGLE_SAFFRON_CITY_3
	object_event 13, 12, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityRocket4Text, EVENT_TOGGLE_SAFFRON_CITY_4
	object_event 11, 25, SPRITE_ROCKET, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityRocket5Text, EVENT_TOGGLE_SAFFRON_CITY_5
	object_event 32, 13, SPRITE_ROCKET, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityRocket6Text, EVENT_TOGGLE_SAFFRON_CITY_6
	object_event 18, 30, SPRITE_ROCKET, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityRocket7Text, EVENT_TOGGLE_SAFFRON_CITY_7
	object_event  8, 14, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityScientistText, EVENT_TOGGLE_SAFFRON_CITY_8
	object_event 23, 23, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCitySilphWorkerMText, EVENT_TOGGLE_SAFFRON_CITY_9
	object_event 17, 30, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCitySilphWorkerFText, EVENT_TOGGLE_SAFFRON_CITY_A
	object_event 30, 12, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityGentlemanText, EVENT_TOGGLE_SAFFRON_CITY_B
	pokemon_event 31, 12, PIDGEOT, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_RED, SaffronCityPidgeotText, EVENT_TOGGLE_SAFFRON_CITY_C
	object_event 18,  8, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityRockerText, EVENT_TOGGLE_SAFFRON_CITY_D
	object_event 18, 22, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronCityRocket8Text, EVENT_TOGGLE_SAFFRON_CITY_E

	object_const_def
	const SAFFRONCITY_ROCKET1
	const SAFFRONCITY_ROCKET2
	const SAFFRONCITY_ROCKET3
	const SAFFRONCITY_ROCKET4
	const SAFFRONCITY_ROCKET5
	const SAFFRONCITY_ROCKET6
	const SAFFRONCITY_ROCKET7
	const SAFFRONCITY_SCIENTIST
	const SAFFRONCITY_SILPH_WORKER_M
	const SAFFRONCITY_SILPH_WORKER_F
	const SAFFRONCITY_GENTLEMAN
	const SAFFRONCITY_PIDGEOT
	const SAFFRONCITY_ROCKER
	const SAFFRONCITY_ROCKET8

SaffronCityFlyPoint:
	setflag ENGINE_FLYPOINT_SAFFRON
	endcallback

SaffronCityRocket1Text:
	text "What do you want?"
	line "Get lost!"
	done

SaffronCityRocket2Text:
	text "Boss said he'll"
	line "take this town!"
	done

SaffronCityRocket3Text:
	text "Get out of the"
	line "way!"
	done

SaffronCityRocket4Text:
	text "Saffron belongs"
	line "to Team Rocket!"
	done

SaffronCityRocket5Text:
	text "Being evil makes"
	line "me feel so alive!"
	done

SaffronCityRocket6Text:
	text "Ow! Watch where"
	line "you're walking!"
	done

SaffronCityRocket7Text:
	text "With Silph under"
	line "control, we can"
	cont "exploit #mon"
	cont "around the world!"
	done

SaffronCityScientistText:
	text "You beat Team"
	line "Rocket all alone?"
	cont "That's amazing!"
	done

SaffronCitySilphWorkerMText:
	text "Yeah! Team Rocket"
	line "is gone!"
	cont "It's safe to go"
	cont "out again!"
	done

SaffronCitySilphWorkerFText:
	text "People should be"
	line "flocking back to"
	cont "Saffron now."
	done

SaffronCityGentlemanText:
	text "I flew here on my"
	line "Pidgeot when I"
	cont "read about Silph."

	para "It's already over?"
	line "I missed the"
	cont "media action."
	done

SaffronCityPidgeotText:
	; yellow: dropped sound_cry_pidgeot
	text "Pidgeot: Bi bibii!@"
	text_end

SaffronCityRockerText:
	text "I saw Rocket"
	line "Boss escaping"
	cont "Silph's building."
	done

SaffronCityRocket8Text:
	text "I'm a security"
	line "guard."

	para "Suspicious kids I"
	line "don't allow in!"
	done

SaffronCitySignText:
	text "Saffron City"
	line "Shining, Golden"
	cont "Land of Commerce"
	done

SaffronCityFightingDojoSignText:
	text "Fighting Dojo"
	done

SaffronCityGymSignText:
	text "Saffron City"
	line "#mon Gym"
	cont "Leader: Sabrina"

	para "The Master of"
	line "Psychic #mon!"
	done

SaffronCityTrainerTips1Text:
	text "Trainer Tips"

	para "Full Heal cures"
	line "all ailments like"
	cont "sleep and burns."

	para "It costs a bit"
	line "more, but it's"
	cont "more convenient."
	done

SaffronCityTrainerTips2Text:
	text "Trainer Tips"

	para "New Great Ball"
	line "offers improved"
	cont "capture rates."

	para "Try it on those"
	line "hard-to-catch"
	cont "#mon."
	done

SaffronCitySilphCoSignText:
	text "Silph Co."
	line "Office Building"
	done

SaffronCityMrPsychicsHouseSignText:
	text "Mr.Psychic's"
	line "House"
	done

SaffronCitySilphCoLatestProductSignText:
	text "Silph's latest"
	line "product!"

	para "Release to be"
	line "determined..."
	done

SaffronCityRocket9Text:
	text "..."
	line "Snore..."

	para "Hah! He's taking"
	line "a snooze!"
	done
