CeruleanCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeruleanCity.asm"

	def_coord_events

	def_bg_events
	bg_event 23, 19, BGEVENT_JUMPTEXT, .SignText ; TEXT_CERULEANCITY_SIGN
	bg_event 17, 29, BGEVENT_JUMPTEXT, .TrainerTipsText ; TEXT_CERULEANCITY_TRAINER_TIPS
	bg_event 26, 25, BGEVENT_JUMPTEXT, .Todo ; TEXT_CERULEANCITY_MART_SIGN
	bg_event 20, 17, BGEVENT_JUMPTEXT, .Todo ; TEXT_CERULEANCITY_POKECENTER_SIGN
	bg_event 11, 25, BGEVENT_JUMPTEXT, .BikeshopSignText ; TEXT_CERULEANCITY_BIKESHOP_SIGN
	bg_event 27, 21, BGEVENT_JUMPTEXT, .GymSignText ; TEXT_CERULEANCITY_GYM_SIGN

	def_object_events
	object_event 20, 2, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CERULEANCITY_RIVAL
	object_event 30, 8, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CERULEANCITY_ROCKET, OPP_ROCKET, 5
	object_event 31, 20, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerMText, -1 ; TEXT_CERULEANCITY_COOLTRAINER_M
	object_event 15, 18, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerd1Text, -1 ; TEXT_CERULEANCITY_SUPER_NERD1
	object_event 9, 21, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerd2Text, -1 ; TEXT_CERULEANCITY_SUPER_NERD2
	object_event 28, 12, SPRITE_OFFICER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Guard1Text, -1 ; TEXT_CERULEANCITY_GUARD1
	object_event 29, 26, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CERULEANCITY_COOLTRAINER_F1
	object_event 28, 26, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CERULEANCITY_ELECTRODE
	object_event 9, 27, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerF2Text, -1 ; TEXT_CERULEANCITY_COOLTRAINER_F2
	object_event 4, 12, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerd3Text, -1 ; TEXT_CERULEANCITY_SUPER_NERD3
	object_event 27, 12, SPRITE_OFFICER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Guard2Text, -1 ; TEXT_CERULEANCITY_GUARD2
	cuttree_event 19, 28, -1

.Todo:
	text "TODO"
	done

.CooltrainerMText:
	text "You're a trainer"
	line "too? Collecting,"
	cont "fighting, it's a"
	cont "tough life."
	done

.SuperNerd1Text:
	text "That bush in"
	line "front of the shop"
	cont "is in the way."
	para "There might be a"
	line "way around."
	done

.SuperNerd2Text:
	text "You're making an"
	line "encyclopedia on"
	cont "POKéMON? That"
	cont "sounds amusing."
	done

.Guard1Text:
	text "These poor people"
	line "here were robbed."
	para "We're positive"
	line "that TEAM ROCKET"
	cont "is behind this"
	cont "terrible deed."
	para "Even our POLICE"
	line "FORCE has trouble"
	cont "with the ROCKETs!"
	done

.CooltrainerF2Text:
	text "I want a bright"
	line "red BICYCLE!"
	para "I'll keep it at"
	line "home, so it won't"
	cont "get dirty!"
	done

.SuperNerd3Text:
	text "This is CERULEAN"
	line "CAVE! Horribly"
	cont "strong POKéMON"
	cont "live in there!"
	para "The POKéMON LEAGUE"
	line "champion is the"
	cont "only person who"
	cont "is allowed in!"
	done

.Guard2Text:
	text "These poor people"
	line "here were robbed."
	para "We're positive"
	line "that TEAM ROCKET"
	cont "is behind this"
	cont "terrible deed."
	para "Even our POLICE"
	line "FORCE has trouble"
	cont "with the ROCKETs!"
	done

.SignText:
	text "CERULEAN CITY"
	line "A Mysterious,"
	cont "Blue Aura"
	cont "Surrounds It"
	done

.TrainerTipsText:
	text "TRAINER TIPS"
	para "Pressing B Button"
	line "during evolution"
	cont "cancels the whole"
	cont "process."
	done

.BikeshopSignText:
	text "Grass and caves"
	line "handled easily!"
	cont "BIKE SHOP"
	done

.GymSignText:
	text "CERULEAN CITY"
	line "POKéMON GYM"
	cont "LEADER: MISTY"
	para "The Tomboyish"
	line "Mermaid!"
	done
