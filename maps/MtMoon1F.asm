; yellow-import: generated sha1 380de5aaf642a2590aa3a5608be22fa2cd167008 (edit freely; any edit keeps --apply from overwriting it)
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
	object_event  5,  6, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerMtMoon1FHiker, -1
	object_event 12, 16, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerMtMoon1FYoungster1, -1
	object_event 30,  4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerMtMoon1FCooltrainerF1, -1
	object_event 24, 31, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerMtMoon1FSuperNerd, -1
	object_event 16, 23, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerMtMoon1FCooltrainerF2, -1
	object_event  7, 22, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerMtMoon1FYoungster2, -1
	object_event 30, 27, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerMtMoon1FYoungster3, -1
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

GenericTrainerMtMoon1FHiker:
	generictrainer HIKER, MARCOS, EVENT_BEAT_MT_MOON_1_TRAINER_0, .SeenText, .BeatenText

	text "Kids like you"
	line "shouldn't be"
	cont "here!"
	done

.SeenText:
	text "Whoa! You shocked"
	line "me! Oh, you're"
	cont "just a kid!"
	done

.BeatenText:
	text "Wow!"
	line "Shocked again!"
	done

GenericTrainerMtMoon1FYoungster1:
	generictrainer YOUNGSTER, YOUNGSTER_ROBBY, EVENT_BEAT_MT_MOON_1_TRAINER_1, .SeenText, .BeatenText

	text "I came down here"
	line "to show off to"
	cont "girls."
	done

.SeenText:
	text "Did you come to"
	line "explore too?"
	done

.BeatenText:
	text "Losing"
	line "stinks!"
	done

GenericTrainerMtMoon1FCooltrainerF1:
	generictrainer LASS, MIRIAM, EVENT_BEAT_MT_MOON_1_TRAINER_2, .SeenText, .BeatenText

	text "How do you get"
	line "out of here?"
	done

.SeenText:
	text "Wow! It's way"
	line "bigger in here"
	cont "than I thought!"
	done

.BeatenText:
	text "Oh!"
	line "I lost it!"
	done

GenericTrainerMtMoon1FSuperNerd:
	generictrainer SUPER_NERD, JOVAN, EVENT_BEAT_MT_MOON_1_TRAINER_3, .SeenText, .BeatenText

	text "I have to find"
	line "stronger #mon."
	done

.SeenText:
	text "What! Don't sneak"
	line "up on me!"
	done

.BeatenText:
	text "My"
	line "#mon won't do!"
	done

GenericTrainerMtMoon1FCooltrainerF2:
	generictrainer LASS, IRIS, EVENT_BEAT_MT_MOON_1_TRAINER_4, .SeenText, .BeatenText

	text "I heard there are"
	line "some very rare"
	cont "fossils here."
	done

.SeenText:
	text "What? I'm waiting"
	line "for my friends to"
	cont "find me here."
	done

.BeatenText:
	text "I lost?"
	done

GenericTrainerMtMoon1FYoungster2:
	generictrainer BUG_CATCHER, JOEY, EVENT_BEAT_MT_MOON_1_TRAINER_5, .SeenText, .BeatenText

	text "I saw them! I'm"
	line "sure they're from"
	cont "Team Rocket!"
	done

.SeenText:
	text "Suspicious men"
	line "are in the cave."
	cont "What about you?"
	done

.BeatenText:
	text "You"
	line "got me!"
	done

GenericTrainerMtMoon1FYoungster3:
	generictrainer BUG_CATCHER, DILLON, EVENT_BEAT_MT_MOON_1_TRAINER_6, .SeenText, .BeatenText

	text "Zubat is tough!"
	line "But, it can be"
	cont "useful if you"
	cont "catch one."
	done

.SeenText:
	text "Go through this"
	line "cave to get to"
	cont "Cerulean City!"
	done

.BeatenText:
	text "I"
	line "lost."
	done

MtMoon1FBewareZubatSign:
	text "Beware! Zubat is"
	line "a bloodsucker!"
	done
