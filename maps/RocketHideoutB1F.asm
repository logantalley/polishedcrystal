RocketHideoutB1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, .Door

INCLUDE "data/maps/yellow_warps/RocketHideoutB1F.asm"

	def_coord_events

	def_bg_events
	bg_event 21, 15, BGEVENT_ITEM + PP_UP, EVENT_ROCKET_HIDEOUT_B1F_HIDDEN_PP_UP ; HiddenItems

	def_object_events
	object_event 26, 8, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .Rocket1Trainer, -1 ; TEXT_ROCKETHIDEOUTB1F_ROCKET1, OPP_ROCKET, 8
	object_event 12, 6, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .Rocket2Trainer, -1 ; TEXT_ROCKETHIDEOUTB1F_ROCKET2, OPP_ROCKET, 9
	object_event 18, 17, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .Rocket3Trainer, -1 ; TEXT_ROCKETHIDEOUTB1F_ROCKET3, OPP_ROCKET, 10
	object_event 15, 25, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .Rocket4Trainer, -1 ; TEXT_ROCKETHIDEOUTB1F_ROCKET4, OPP_ROCKET, 11
	object_event 28, 18, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 3, .Rocket5Trainer, -1 ; TEXT_ROCKETHIDEOUTB1F_ROCKET5, OPP_ROCKET, 12
	itemball_event 11, 14, ESCAPE_ROPE, 1, EVENT_HIDE_ROCKET_HIDEOUT_B1F_ITEM_1 ; TEXT_ROCKETHIDEOUTB1F_ESCAPE_ROPE
	itemball_event 9, 17, HYPER_POTION, 1, EVENT_HIDE_ROCKET_HIDEOUT_B1F_ITEM_2 ; TEXT_ROCKETHIDEOUTB1F_HYPER_POTION

.Rocket1SeenText:
	text "Who are you? How"
	line "did you get here?"
	done

.Rocket1BeatenText:
	text "Oww!"
	line "Beaten!"
	done

.Rocket1Trainer:
	generictrainer GRUNTM, 8, EVENT_BEAT_ROCKET_HIDEOUT_1_TRAINER_0, .Rocket1SeenText, .Rocket1BeatenText
	text "Are you dissing"
	line "TEAM ROCKET?"
	done

.Rocket2SeenText:
	text "You broke into"
	line "our operation?"
	done

.Rocket2BeatenText:
	text "Burnt!"
	done

.Rocket2Trainer:
	generictrainer GRUNTM, 9, EVENT_BEAT_ROCKET_HIDEOUT_1_TRAINER_1, .Rocket2SeenText, .Rocket2BeatenText
	text "You're not going"
	line "to get away with"
	cont "this, brat!"
	done

.Rocket3SeenText:
	text "Intruder alert!"
	done

.Rocket3BeatenText:
	text "I"
	line "can't do it!"
	done

.Rocket3Trainer:
	generictrainer GRUNTM, 10, EVENT_BEAT_ROCKET_HIDEOUT_1_TRAINER_2, .Rocket3SeenText, .Rocket3BeatenText
	text "SILPH SCOPE?"
	line "I don't know"
	cont "where it is!"
	done

.Rocket4SeenText:
	text "Why did you come"
	line "here?"
	done

.Rocket4BeatenText:
	text "This"
	line "won't do!"
	done

.Rocket4Trainer:
	generictrainer GRUNTM, 11, EVENT_BEAT_ROCKET_HIDEOUT_1_TRAINER_3, .Rocket4SeenText, .Rocket4BeatenText
	text "OK, I'll talk!"
	line "Take the elevator"
	cont "to see my BOSS!"
	done

.Door: ; beating the last grunt opens it
	checkevent EVENT_BEAT_ROCKET_HIDEOUT_1_TRAINER_4
	iftruefwd .Open
	changeblock 24, 16, $54
.Open:
	endcallback

.Rocket5SeenText:
	text "Are you lost, you"
	line "little rat?"
	done

.Rocket5BeatenText:
	text "Why...?"
	done

.Rocket5Trainer:
	trainer GRUNTM, 12, EVENT_BEAT_ROCKET_HIDEOUT_1_TRAINER_4, .Rocket5SeenText, .Rocket5BeatenText, 0, .Rocket5AfterScript

.Rocket5AfterScript: ; the flag is set after the post-battle reload, so open here
	checkjustbattled
	iffalsefwd .Rocket5After
	changeblock 24, 16, $0e
	refreshmap
	end
.Rocket5After:
	jumpthistextfaceplayer

	text "Uh-oh, that fight"
	line "opened the door!"
	done
