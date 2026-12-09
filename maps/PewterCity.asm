PewterCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/PewterCity.asm"

	def_coord_events

	def_bg_events
	bg_event 19, 29, BGEVENT_JUMPTEXT, .TrainerTipsText ; TEXT_PEWTERCITY_TRAINER_TIPS
	bg_event 33, 19, BGEVENT_JUMPTEXT, .PoliceNoticeSignText ; TEXT_PEWTERCITY_POLICE_NOTICE_SIGN
	bg_event 24, 17, BGEVENT_JUMPTEXT, .Todo ; TEXT_PEWTERCITY_MART_SIGN
	bg_event 14, 25, BGEVENT_JUMPTEXT, .Todo ; TEXT_PEWTERCITY_POKECENTER_SIGN
	bg_event 15,  9, BGEVENT_JUMPTEXT, .MuseumSignText ; TEXT_PEWTERCITY_MUSEUM_SIGN
	bg_event 11, 17, BGEVENT_JUMPTEXT, .GymSignText ; TEXT_PEWTERCITY_GYM_SIGN
	bg_event 25, 23, BGEVENT_JUMPTEXT, .SignText ; TEXT_PEWTERCITY_SIGN

	def_object_events
	object_event 8, 15, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerFText, -1 ; TEXT_PEWTERCITY_COOLTRAINER_F
	object_event 17, 25, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerMText, -1 ; TEXT_PEWTERCITY_COOLTRAINER_M
	object_event 27, 17, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_PEWTERCITY_SUPER_NERD1
	object_event 26, 25, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_PEWTERCITY_SUPER_NERD2
	object_event 35, 16, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_PEWTERCITY_YOUNGSTER
	cuttree_event 26, 4, -1

.CooltrainerFText:
	text "It's rumored that"
	line "CLEFAIRYs came"
	cont "from the moon!"
	para "They appeared "
	line "after MOON STONE"
	cont "fell on MT.MOON."
	done

.CooltrainerMText:
	text "There aren't many"
	line "serious POKéMON"
	cont "trainers here!"
	para "They're all like"
	line "BUG CATCHERs,"
	cont "but PEWTER GYM's"
	cont "BROCK is totally"
	cont "into it!"
	done

.Todo:
	text "TODO"
	done

.TrainerTipsText:
	text "TRAINER TIPS"
	para "Any POKéMON that"
	line "takes part in"
	cont "battle, however"
	cont "short, earns EXP!"
	done

.PoliceNoticeSignText:
	text "NOTICE!"
	para "Thieves have been"
	line "stealing POKéMON"
	cont "fossils at MT."
	cont "MOON! Please call"
	cont "PEWTER POLICE"
	cont "with any info!"
	done

.MuseumSignText:
	text "PEWTER MUSEUM"
	line "OF SCIENCE"
	done

.GymSignText:
	text "PEWTER CITY"
	line "POKéMON GYM"
	cont "LEADER: BROCK"
	para "The Rock Solid"
	line "POKéMON Trainer!"
	done

.SignText:
	text "PEWTER CITY"
	line "A Stone Gray"
	cont "City"
	done
