; yellow-import: generated sha1 358b909801012423b979ebf97995847195ca8e30 (edit freely; any edit keeps --apply from overwriting it)
RockTunnelB1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 33, 25, ROCK_TUNNEL_1F, 5
	warp_event 27,  3, ROCK_TUNNEL_1F, 6
	warp_event 23, 11, ROCK_TUNNEL_1F, 7
	warp_event  3,  3, ROCK_TUNNEL_1F, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event 11, 13, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRockTunnelB1FCooltrainerF1, -1
	object_event  6, 10, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRockTunnelB1FHiker1, -1
	object_event  3,  5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRockTunnelB1FSuperNerd1, -1
	object_event 20, 21, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRockTunnelB1FSuperNerd2, -1
	object_event 30, 10, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRockTunnelB1FHiker2, -1
	object_event 14, 28, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRockTunnelB1FCooltrainerF2, -1
	object_event 33,  5, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRockTunnelB1FHiker3, -1
	object_event 26, 30, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRockTunnelB1FSuperNerd3, -1

	object_const_def
	const ROCKTUNNELB1F_COOLTRAINER_F1
	const ROCKTUNNELB1F_HIKER1
	const ROCKTUNNELB1F_SUPER_NERD1
	const ROCKTUNNELB1F_SUPER_NERD2
	const ROCKTUNNELB1F_HIKER2
	const ROCKTUNNELB1F_COOLTRAINER_F2
	const ROCKTUNNELB1F_HIKER3
	const ROCKTUNNELB1F_SUPER_NERD3

GenericTrainerRockTunnelB1FCooltrainerF1:
	generictrainer JR_TRAINER_F, KAY, EVENT_BEAT_ROCK_TUNNEL_2_TRAINER_0, .SeenText, .BeatenText

	text "I want to go "
	line "home!"
	done

.SeenText:
	text "Hikers leave twigs"
	line "as trail markers."
	done

.BeatenText:
	text "Ohhh!"
	line "I did my best!"
	done

GenericTrainerRockTunnelB1FHiker1:
	generictrainer HIKER, FLOYD, EVENT_BEAT_ROCK_TUNNEL_2_TRAINER_1, .SeenText, .BeatenText

	text "I go for power"
	line "because I hate"
	cont "thinking!"
	done

.SeenText:
	text "Hahaha! Can you"
	line "beat my power?"
	done

.BeatenText:
	text "Oops!"
	line "Out-muscled!"
	done

GenericTrainerRockTunnelB1FSuperNerd1:
	generictrainer POKEMANIAC, POKEMANIAC_FLOYD, EVENT_BEAT_ROCK_TUNNEL_2_TRAINER_2, .SeenText, .BeatenText

	text "When you finish"
	line "your #Dex, can"
	cont "I have it?"
	done

.SeenText:
	text "You have a"
	line "#Dex?"
	cont "I want one too!"
	done

.BeatenText:
	text "Shoot!"
	line "I'm so jealous!"
	done

GenericTrainerRockTunnelB1FSuperNerd2:
	generictrainer POKEMANIAC, POKEMANIAC_GLEN, EVENT_BEAT_ROCK_TUNNEL_2_TRAINER_3, .SeenText, .BeatenText

	text "Costume players"
	line "dress up as"
	cont "#mon for fun."
	done

.SeenText:
	text "Do you know about"
	line "costume players?"
	done

.BeatenText:
	text "Well,"
	line "that's that."
	done

GenericTrainerRockTunnelB1FHiker2:
	generictrainer HIKER, GLEN, EVENT_BEAT_ROCK_TUNNEL_2_TRAINER_4, .SeenText, .BeatenText

	text "In mountains,"
	line "you'll often find"
	cont "rock-type #mon."
	done

.SeenText:
	text "My #mon"
	line "techniques will"
	cont "leave you crying!"
	done

.BeatenText:
	text "I give!"
	line "You're a better"
	cont "technician!"
	done

GenericTrainerRockTunnelB1FCooltrainerF2:
	generictrainer JR_TRAINER_F, LEA, EVENT_BEAT_ROCK_TUNNEL_2_TRAINER_5, .SeenText, .BeatenText

	text "I like tiny"
	line "#mon, big ones"
	cont "are too scary!"
	done

.SeenText:
	text "I don't often"
	line "come here, but I"
	cont "will fight you."
	done

.BeatenText:
	text "Oh!"
	line "I lost!"
	done

GenericTrainerRockTunnelB1FHiker3:
	generictrainer HIKER, EOIN, EVENT_BEAT_ROCK_TUNNEL_2_TRAINER_6, .SeenText, .BeatenText

	text "I'll raise my"
	line "#mon to beat"
	cont "yours, kid!"
	done

.SeenText:
	text "Hit me with your"
	line "best shot!"
	done

.BeatenText:
	text "Fired"
	line "away!"
	done

GenericTrainerRockTunnelB1FSuperNerd3:
	generictrainer POKEMANIAC, POKEMANIAC_HANK, EVENT_BEAT_ROCK_TUNNEL_2_TRAINER_7, .SeenText, .BeatenText

	text "I'm an artist,"
	line "not a fighter."
	done

.SeenText:
	text "I draw #mon"
	line "when I'm home."
	done

.BeatenText:
	text "Whew!"
	line "I'm exhausted!"
	done
