SaffronCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SaffronCity.asm"

	def_coord_events

	def_bg_events
	bg_event 17,  5, BGEVENT_JUMPTEXT, .SignText ; TEXT_SAFFRONCITY_SIGN
	bg_event 27,  5, BGEVENT_JUMPTEXT, .FightingDojoSignText ; TEXT_SAFFRONCITY_FIGHTING_DOJO_SIGN
	bg_event 35,  5, BGEVENT_JUMPTEXT, .GymSignText ; TEXT_SAFFRONCITY_GYM_SIGN
	bg_event 26, 11, BGEVENT_JUMPTEXT, .Todo ; TEXT_SAFFRONCITY_MART_SIGN
	bg_event 39, 19, BGEVENT_JUMPTEXT, .TrainerTips1Text ; TEXT_SAFFRONCITY_TRAINER_TIPS1
	bg_event  5, 21, BGEVENT_JUMPTEXT, .TrainerTips2Text ; TEXT_SAFFRONCITY_TRAINER_TIPS2
	bg_event 15, 21, BGEVENT_JUMPTEXT, .SilphCoSignText ; TEXT_SAFFRONCITY_SILPH_CO_SIGN
	bg_event 10, 29, BGEVENT_JUMPTEXT, .Todo ; TEXT_SAFFRONCITY_POKECENTER_SIGN
	bg_event 27, 29, BGEVENT_JUMPTEXT, .MrPsychicsHouseSignText ; TEXT_SAFFRONCITY_MR_PSYCHICS_HOUSE_SIGN
	bg_event  1, 19, BGEVENT_JUMPTEXT, .SilphCoLatestProductSignText ; TEXT_SAFFRONCITY_SILPH_CO_LATEST_PRODUCT_SIGN

	def_object_events
	object_event 7, 6, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Rocket1Text, -1 ; TEXT_SAFFRONCITY_ROCKET1
	object_event 20, 8, SPRITE_ROCKET, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Rocket2Text, -1 ; TEXT_SAFFRONCITY_ROCKET2
	object_event 34, 4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Rocket3Text, -1 ; TEXT_SAFFRONCITY_ROCKET3
	object_event 13, 12, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Rocket4Text, -1 ; TEXT_SAFFRONCITY_ROCKET4
	object_event 11, 25, SPRITE_ROCKET, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Rocket5Text, -1 ; TEXT_SAFFRONCITY_ROCKET5
	object_event 32, 13, SPRITE_ROCKET, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Rocket6Text, -1 ; TEXT_SAFFRONCITY_ROCKET6
	object_event 18, 30, SPRITE_ROCKET, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Rocket7Text, -1 ; TEXT_SAFFRONCITY_ROCKET7
	object_event 8, 14, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ScientistText, -1 ; TEXT_SAFFRONCITY_SCIENTIST
	object_event 23, 23, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SilphWorkerMText, -1 ; TEXT_SAFFRONCITY_SILPH_WORKER_M
	object_event 17, 30, SPRITE_LADY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SilphWorkerFText, -1 ; TEXT_SAFFRONCITY_SILPH_WORKER_F
	object_event 30, 12, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GentlemanText, -1 ; TEXT_SAFFRONCITY_GENTLEMAN
	pokemon_event 31, 12, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .Todo, -1 ; TEXT_SAFFRONCITY_PIDGEOT
	object_event 18, 8, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .RockerText, -1 ; TEXT_SAFFRONCITY_ROCKER
	object_event 18, 22, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Rocket8Text, -1 ; TEXT_SAFFRONCITY_ROCKET8

.Rocket1Text:
	text "What do you want?"
	line "Get lost!"
	done

.Rocket2Text:
	text "BOSS said he'll"
	line "take this town!"
	done

.Rocket3Text:
	text "Get out of the"
	line "way!"
	done

.Rocket4Text:
	text "SAFFRON belongs"
	line "to TEAM ROCKET!"
	done

.Rocket5Text:
	text "Being evil makes"
	line "me feel so alive!"
	done

.Rocket6Text:
	text "Ow! Watch where"
	line "you're walking!"
	done

.Rocket7Text:
	text "With SILPH under"
	line "control, we can"
	cont "exploit POKéMON"
	cont "around the world!"
	done

.ScientistText:
	text "You beat TEAM"
	line "ROCKET all alone?"
	cont "That's amazing!"
	done

.SilphWorkerMText:
	text "Yeah! TEAM ROCKET"
	line "is gone!"
	cont "It's safe to go"
	cont "out again!"
	done

.SilphWorkerFText:
	text "People should be"
	line "flocking back to"
	cont "SAFFRON now."
	done

.GentlemanText:
	text "I flew here on my"
	line "PIDGEOT when I"
	cont "read about SILPH."
	para "It's already over?"
	line "I missed the"
	cont "media action."
	done

.Todo:
	text "TODO"
	done

.RockerText:
	text "I saw ROCKET"
	line "BOSS escaping"
	cont "SILPH's building."
	done

.Rocket8Text:
	text "I'm a security"
	line "guard."
	para "Suspicious kids I"
	line "don't allow in!"
	done

.SignText:
	text "SAFFRON CITY"
	line "Shining, Golden"
	cont "Land of Commerce"
	done

.FightingDojoSignText:
	text "FIGHTING DOJO"
	done

.GymSignText:
	text "SAFFRON CITY"
	line "POKéMON GYM"
	cont "LEADER: SABRINA"
	para "The Master of"
	line "Psychic POKéMON!"
	done

.TrainerTips1Text:
	text "TRAINER TIPS"
	para "FULL HEAL cures"
	line "all ailments like"
	cont "sleep and burns."
	para "It costs a bit"
	line "more, but it's"
	cont "more convenient."
	done

.TrainerTips2Text:
	text "TRAINER TIPS"
	para "New GREAT BALL"
	line "offers improved"
	cont "capture rates."
	para "Try it on those"
	line "hard-to-catch"
	cont "POKéMON."
	done

.SilphCoSignText:
	text "SILPH CO."
	line "OFFICE BUILDING"
	done

.MrPsychicsHouseSignText:
	text "MR.PSYCHIC's"
	line "HOUSE"
	done

.SilphCoLatestProductSignText:
	text "SILPH's latest"
	line "product!"
	para "Release to be"
	line "determined..."
	done
