; yellow-import: generated sha1 72ca25c4d98fa9e89851799ea76d25345d0fd66c (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 6 item(s); see utils/yellow/README.md
PewterCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PewterCityFlyPoint

	def_warp_events
	warp_event 14,  7, MUSEUM_1F, 1
	warp_event 19,  5, MUSEUM_1F, 3
	warp_event 16, 17, PEWTER_GYM, 1
	warp_event 29, 13, PEWTER_NIDORAN_HOUSE, 1
	warp_event 23, 17, PEWTER_MART, 1
	warp_event  7, 29, PEWTER_SPEECH_HOUSE, 1
	warp_event 13, 25, PEWTER_POKECENTER, 1

	def_coord_events

	def_bg_events
	bg_event 19, 29, BGEVENT_JUMPTEXT, PewterCityTrainerTipsText
	bg_event 33, 19, BGEVENT_JUMPTEXT, PewterCityPoliceNoticeSignText
	bg_event 24, 17, BGEVENT_JUMPSTD, martsign
	bg_event 14, 25, BGEVENT_JUMPSTD, pokecentersign
	bg_event 15,  9, BGEVENT_JUMPTEXT, PewterCityMuseumSignText
	bg_event 11, 17, BGEVENT_JUMPTEXT, PewterCityGymSignText
	bg_event 25, 23, BGEVENT_JUMPTEXT, PewterCitySignText

	def_object_events
	object_event  8, 15, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterCityCooltrainerFText, -1
	object_event 17, 25, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterCityCooltrainerMText, -1
	object_event 27, 17, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterCitySuperNerd1DidYouCheckOutMuseumText, EVENT_TOGGLE_MUSEUM_GUY
	object_event 26, 25, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterCitySuperNerd2DoYouKnowWhatImDoingText, -1
	object_event 35, 16, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterCityYoungsterYoureATrainerFollowMeText, EVENT_TOGGLE_GYM_GUY

	object_const_def
	const PEWTERCITY_COOLTRAINER_F
	const PEWTERCITY_COOLTRAINER_M
	const PEWTERCITY_SUPER_NERD1
	const PEWTERCITY_SUPER_NERD2
	const PEWTERCITY_YOUNGSTER

PewterCityFlyPoint:
	setflag ENGINE_FLYPOINT_PEWTER
	endcallback

PewterCityCooltrainerFText:
	text "It's rumored that"
	line "CLEFAIRYs came"
	cont "from the moon!"

	para "They appeared "
	line "after Moon Stone"
	cont "fell on Mt.Moon."
	done

PewterCityCooltrainerMText:
	text "There aren't many"
	line "serious #mon"
	cont "trainers here!"

	para "They're all like"
	line "Bug CATCHERs,"
	cont "but Pewter Gym's"
	cont "Brock is totally"
	cont "into it!"
	done

PewterCitySuperNerd1DidYouCheckOutMuseumText:
	text "Did you check out"
	line "the Museum?"
	done

PewterCitySuperNerd2DoYouKnowWhatImDoingText:
	text "Psssst!"
	line "Do you know what"
	cont "I'm doing?"
	done

PewterCityYoungsterYoureATrainerFollowMeText:
	text "You're a trainer"
	line "right? Brock's"
	cont "looking for new"
	cont "challengers!"
	cont "Follow me!"
	done

PewterCityTrainerTipsText:
	text "Trainer Tips"

	para "Any #mon that"
	line "takes part in"
	cont "battle, however"
	cont "short, earns EXP!"
	done

PewterCityPoliceNoticeSignText:
	text "Notice!"

	para "Thieves have been"
	line "stealing #mon"
	cont "fossils at Mt."
	cont "Moon! Please call"
	cont "Pewter Police"
	cont "with any info!"
	done

PewterCityMuseumSignText:
	text "Pewter Museum"
	line "Of Science"
	done

PewterCityGymSignText:
	text "Pewter City"
	line "#mon Gym"
	cont "Leader: Brock"

	para "The Rock Solid"
	line "#mon Trainer!"
	done

PewterCitySignText:
	text "Pewter City"
	line "A Stone Gray"
	cont "City"
	done

PewterCitySuperNerd1WerentThoseFossilsAmazingText:
	text "Weren't those"
	line "fossils from Mt."
	cont "Moon amazing?"
	done

PewterCitySuperNerd1YouHaveToGoText:
	text "Really?"
	line "You absolutely"
	cont "have to go!"
	done

PewterCitySuperNerd1ItsRightHereText:
	text "It's right here!"
	line "You have to pay"
	cont "to get in, but"
	cont "it's worth it!"
	cont "See you around!"
	done

PewterCitySuperNerd2ThatsRightText:
	text "That's right!"
	line "It's hard work!"
	done

PewterCitySuperNerd2ImSprayingRepelText:
	text "I'm spraying Repel"
	line "to keep #mon"
	cont "out of my garden!"
	done

PewterCityYoungsterGoTakeOnBrockText:
	text "If you have the"
	line "right stuff, go"
	cont "take on Brock!"
	done
