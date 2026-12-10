SilphCo9F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, .CardKeyDoors

INCLUDE "data/maps/yellow_warps/SilphCo9F.asm"

	def_coord_events

	def_bg_events
	bg_event  2, 15, BGEVENT_ITEM + MAX_POTION, EVENT_SILPH_CO_9F_HIDDEN_MAX_POTION ; HiddenItems
	bg_event  3,  8, BGEVENT_IFNOTSET, .CardKeyDoor1
	bg_event  3,  9, BGEVENT_IFNOTSET, .CardKeyDoor1
	bg_event 18,  4, BGEVENT_IFNOTSET, .CardKeyDoor2
	bg_event 19,  4, BGEVENT_IFNOTSET, .CardKeyDoor2
	bg_event 18, 10, BGEVENT_IFNOTSET, .CardKeyDoor3
	bg_event 19, 10, BGEVENT_IFNOTSET, .CardKeyDoor3
	bg_event 11, 12, BGEVENT_IFNOTSET, .CardKeyDoor4
	bg_event 11, 13, BGEVENT_IFNOTSET, .CardKeyDoor4

	def_object_events
	object_event 3, 14, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .NurseScript, -1 ; TEXT_SILPHCO9F_NURSE
	object_event 2, 4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .Rocket1Trainer, EVENT_HIDE_SILPH_CO_9F_1 ; TEXT_SILPHCO9F_ROCKET1, OPP_ROCKET, 37
	object_event 21, 13, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .ScientistTrainer, EVENT_HIDE_SILPH_CO_9F_2 ; TEXT_SILPHCO9F_SCIENTIST, OPP_SCIENTIST, 10
	object_event 13, 16, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .Rocket2Trainer, EVENT_HIDE_SILPH_CO_9F_3 ; TEXT_SILPHCO9F_ROCKET2, OPP_ROCKET, 38

.CardKeyDoor1:
	card_key_door EVENT_SILPH_CO_9_UNLOCKED_DOOR1, 2, 8, $0e

.CardKeyDoor2:
	card_key_door EVENT_SILPH_CO_9_UNLOCKED_DOOR2, 18, 4, $0e

.CardKeyDoor3:
	card_key_door EVENT_SILPH_CO_9_UNLOCKED_DOOR3, 18, 10, $0e

.CardKeyDoor4:
	card_key_door EVENT_SILPH_CO_9_UNLOCKED_DOOR4, 10, 12, $0e

.CardKeyDoors:
	card_key_lock EVENT_SILPH_CO_9_UNLOCKED_DOOR1, 2, 8, $5f
	card_key_lock EVENT_SILPH_CO_9_UNLOCKED_DOOR2, 18, 4, $54
	card_key_lock EVENT_SILPH_CO_9_UNLOCKED_DOOR3, 18, 10, $54
	card_key_lock EVENT_SILPH_CO_9_UNLOCKED_DOOR4, 10, 12, $5f
	endcallback

.NurseScript:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer .ThankYouText
	showtextfaceplayer .TiredText
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	special HealParty
	callasm RefreshFollowingPikachu
	pause 60
	special Special_FadeInQuickly
	jumpthistext

	text "Don't give up!"
	done

.TiredText:
	text "You look tired!"
	line "You should take a"
	cont "quick nap!"
	done

.ThankYouText:
	text "Thank you so"
	line "much!"
	done

.Rocket1SeenText:
	text "Your POKéMON seem"
	line "to adore you, kid!"
	done

.Rocket1BeatenText:
	text "Ghaaah!"
	done

.Rocket1Trainer:
	generictrainer GRUNTM, 37, EVENT_BEAT_SILPH_CO_9F_TRAINER_0, .Rocket1SeenText, .Rocket1BeatenText
	text "If I had started"
	line "as a trainer at"
	cont "your age..."
	done

.ScientistSeenText:
	text "Your POKéMON have"
	line "weak points! I"
	cont "can nail them!"
	done

.ScientistBeatenText:
	text "You"
	line "hammered me!"
	done

.ScientistTrainer:
	generictrainer SCIENTIST, 10, EVENT_BEAT_SILPH_CO_9F_TRAINER_1, .ScientistSeenText, .ScientistBeatenText
	text "Exploiting weak"
	line "spots does work!"
	cont "Think about"
	cont "element types!"
	done

.Rocket2SeenText:
	text "I am one of the 4"
	line "ROCKET BROTHERS!"
	done

.Rocket2BeatenText:
	text "Warg!"
	line "Brothers, I lost!"
	done

.Rocket2Trainer:
	generictrainer GRUNTM, 38, EVENT_BEAT_SILPH_CO_9F_TRAINER_2, .Rocket2SeenText, .Rocket2BeatenText
	text "My brothers will"
	line "avenge me!"
	done
