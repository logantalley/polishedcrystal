; TODO(yellow): scripted — 7 item(s); see utils/yellow/README.md
MtMoon1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 14, 35, ROUTE_4, 2
	warp_event 15, 35, ROUTE_4, 2
	warp_event  5,  5, MT_MOON_B1F, 1
	warp_event 17, 11, MT_MOON_B1F, 3
	warp_event 25, 15, MT_MOON_B1F, 4

	def_coord_events

	def_bg_events
	bg_event 15, 23, BGEVENT_JUMPTEXT, MtMoon1FBewareZubatSign

	def_object_events
	object_event  5,  6, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MtMoon1FHikerScript, -1 ; trainer HIKER, MARCOS
	object_event 12, 16, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MtMoon1FYoungster1Script, -1 ; trainer YOUNGSTER, YOUNGSTER_ROBBY
	object_event 30,  4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MtMoon1FCooltrainerF1Script, -1 ; trainer LASS, MIRIAM
	object_event 24, 31, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MtMoon1FSuperNerdScript, -1 ; trainer SUPER_NERD, JOVAN
	object_event 16, 23, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MtMoon1FCooltrainerF2Script, -1 ; trainer LASS, IRIS
	object_event  7, 22, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MtMoon1FYoungster2Script, -1 ; trainer BUG_CATCHER, JOEY
	object_event 30, 27, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MtMoon1FYoungster3Script, -1 ; trainer BUG_CATCHER, DILLON
	itemball_event  2, 20, POTION, 1, EVENT_MT_MOON_1F_POTION
	itemball_event  2,  2, MOON_STONE, 1, EVENT_MT_MOON_1F_MOON_STONE
	itemball_event 35, 31, RARE_CANDY, 1, EVENT_MT_MOON_1F_RARE_CANDY
	itemball_event 36, 23, ESCAPE_ROPE, 1, EVENT_MT_MOON_1F_ESCAPE_ROPE
	itemball_event 20, 33, POTION, 1, EVENT_MT_MOON_1F_POTION_2
	tmhmball_event  5, 32, TM_SCALD, EVENT_MT_MOON_1F_TM_SCALD

	object_const_def
	const MTMOON1F_HIKER
	const MTMOON1F_YOUNGSTER1
	const MTMOON1F_COOLTRAINER_F1
	const MTMOON1F_SUPER_NERD
	const MTMOON1F_COOLTRAINER_F2
	const MTMOON1F_YOUNGSTER2
	const MTMOON1F_YOUNGSTER3
	const MTMOON1F_POTION1
	const MTMOON1F_MOON_STONE
	const MTMOON1F_RARE_CANDY
	const MTMOON1F_ESCAPE_ROPE
	const MTMOON1F_POTION2
	const MTMOON1F_TM_WATER_GUN

MtMoon1FHikerScript:
; TODO(yellow): scripted in Yellow (MtMoon1FHikerText): code (no recognisable calls)
	end

MtMoon1FYoungster1Script:
; TODO(yellow): scripted in Yellow (MtMoon1FYoungster1Text): code (no recognisable calls)
	end

MtMoon1FCooltrainerF1Script:
; TODO(yellow): scripted in Yellow (MtMoon1FCooltrainerF1Text): code (no recognisable calls)
	end

MtMoon1FSuperNerdScript:
; TODO(yellow): scripted in Yellow (MtMoon1FSuperNerdText): code (no recognisable calls)
	end

MtMoon1FCooltrainerF2Script:
; TODO(yellow): scripted in Yellow (MtMoon1FCooltrainerF2Text): code (no recognisable calls)
	end

MtMoon1FYoungster2Script:
; TODO(yellow): scripted in Yellow (MtMoon1FYoungster2Text): code (no recognisable calls)
	end

MtMoon1FYoungster3Script:
; TODO(yellow): scripted in Yellow (MtMoon1FYoungster3Text): code (no recognisable calls)
	end

MtMoon1FBewareZubatSign:
	text "Beware! Zubat is"
	line "a bloodsucker!"
	done

MtMoon1FHikerBattleText:
	text "Whoa! You shocked"
	line "me! Oh, you're"
	cont "just a kid!"
	done

MtMoon1FHikerEndBattleText:
	text "Wow!"
	line "Shocked again!"
	prompt

MtMoon1FHikerAfterBattleText:
	text "Kids like you"
	line "shouldn't be"
	cont "here!"
	done

MtMoon1FYoungster1BattleText:
	text "Did you come to"
	line "explore too?"
	done

MtMoon1FYoungster1EndBattleText:
	text "Losing"
	line "stinks!"
	prompt

MtMoon1FYoungster1AfterBattleText:
	text "I came down here"
	line "to show off to"
	cont "girls."
	done

MtMoon1FCooltrainerF1BattleText:
	text "Wow! It's way"
	line "bigger in here"
	cont "than I thought!"
	done

MtMoon1FCooltrainerF1EndBattleText:
	text "Oh!"
	line "I lost it!"
	prompt

MtMoon1FCooltrainerF1AfterBattleText:
	text "How do you get"
	line "out of here?"
	done

MtMoon1FSuperNerdBattleText:
	text "What! Don't sneak"
	line "up on me!"
	done

MtMoon1FSuperNerdEndBattleText:
	text "My"
	line "#mon won't do!"
	prompt

MtMoon1FSuperNerdAfterBattleText:
	text "I have to find"
	line "stronger #mon."
	done

MtMoon1FCooltrainerF2BattleText:
	text "What? I'm waiting"
	line "for my friends to"
	cont "find me here."
	done

MtMoon1FCooltrainerF2EndBattleText:
	text "I lost?"
	prompt

MtMoon1FCooltrainerF2AfterBattleText:
	text "I heard there are"
	line "some very rare"
	cont "fossils here."
	done

MtMoon1FYoungster2BattleText:
	text "Suspicious men"
	line "are in the cave."
	cont "What about you?"
	done

MtMoon1FYoungster2EndBattleText:
	text "You"
	line "got me!"
	prompt

MtMoon1FYoungster2AfterBattleText:
	text "I saw them! I'm"
	line "sure they're from"
	cont "Team Rocket!"
	done

MtMoon1FYoungster3BattleText:
	text "Go through this"
	line "cave to get to"
	cont "Cerulean City!"
	done

MtMoon1FYoungster3EndBattleText:
	text "I"
	line "lost."
	prompt

MtMoon1FYoungster3AfterBattleText:
	text "Zubat is tough!"
	line "But, it can be"
	cont "useful if you"
	cont "catch one."
	done
