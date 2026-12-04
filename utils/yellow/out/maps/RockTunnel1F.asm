; yellow-import: generated sha1 b2b69841f955548fdcbb7cb498527fb2502590c1 (edit freely; any edit keeps --apply from overwriting it)
RockTunnel1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 15,  3, ROUTE_10, 2
	warp_event 15,  0, ROUTE_10, 2
	warp_event 15, 33, ROUTE_10, 3
	warp_event 15, 35, ROUTE_10, 3
	warp_event 37,  3, ROCK_TUNNEL_B1F, 1
	warp_event  5,  3, ROCK_TUNNEL_B1F, 2
	warp_event 17, 11, ROCK_TUNNEL_B1F, 3
	warp_event 37, 17, ROCK_TUNNEL_B1F, 4

	def_coord_events

	def_bg_events
	bg_event 11, 29, BGEVENT_JUMPTEXT, RockTunnel1FSignText

	def_object_events
	object_event  7,  5, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRockTunnel1FHiker1, -1
	object_event  5, 16, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRockTunnel1FHiker2, -1
	object_event 17, 15, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRockTunnel1FHiker3, -1
	object_event 23,  8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRockTunnel1FSuperNerd, -1
	object_event 37, 21, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRockTunnel1FCooltrainerF1, -1
	object_event 22, 24, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRockTunnel1FCooltrainerF2, -1
	object_event 32, 24, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRockTunnel1FCooltrainerF3, -1

	object_const_def
	const ROCKTUNNEL1F_HIKER1
	const ROCKTUNNEL1F_HIKER2
	const ROCKTUNNEL1F_HIKER3
	const ROCKTUNNEL1F_SUPER_NERD
	const ROCKTUNNEL1F_COOLTRAINER_F1
	const ROCKTUNNEL1F_COOLTRAINER_F2
	const ROCKTUNNEL1F_COOLTRAINER_F3

GenericTrainerRockTunnel1FHiker1:
	generictrainer HIKER, SEAMUS, EVENT_BEAT_ROCK_TUNNEL_1_TRAINER_0, .SeenText, .BeatenText

	text "Watch for Onix!"
	line "It can put the"
	cont "squeeze on you!"
	done

.SeenText:
	text "This tunnel goes"
	line "a long way, kid!"
	done

.BeatenText:
	text "Doh!"
	line "You win!"
	done

GenericTrainerRockTunnel1FHiker2:
	generictrainer HIKER, HANK, EVENT_BEAT_ROCK_TUNNEL_1_TRAINER_1, .SeenText, .BeatenText

	text "That sleeping"
	line "#mon on Route"
	cont "12 forced me to"
	cont "take this detour."
	done

.SeenText:
	text "Hmm. Maybe I'm"
	line "lost in here..."
	done

.BeatenText:
	text "Ease up!"
	line "What am I doing?"
	cont "Which way is out?"
	done

GenericTrainerRockTunnel1FHiker3:
	generictrainer HIKER, IRA, EVENT_BEAT_ROCK_TUNNEL_1_TRAINER_2, .SeenText, .BeatenText

	text "You're talented"
	line "enough to hike!"
	done

.SeenText:
	text "Outsiders like"
	line "you need to show"
	cont "me some respect!"
	done

.BeatenText:
	text "I give!"
	done

GenericTrainerRockTunnel1FSuperNerd:
	generictrainer POKEMANIAC, POKEMANIAC_JACK, EVENT_BEAT_ROCK_TUNNEL_1_TRAINER_3, .SeenText, .BeatenText

	text "Oh well, I'll get"
	line "a Zubat as I go!"
	done

.SeenText:
	text "#mon fight!"
	line "Ready, go!"
	done

.BeatenText:
	text "Game"
	line "over!"
	done

GenericTrainerRockTunnel1FCooltrainerF1:
	generictrainer JR_TRAINER_F, TINA, EVENT_BEAT_ROCK_TUNNEL_1_TRAINER_4, .SeenText, .BeatenText

	text "I saw a Machop"
	line "in this tunnel!"
	done

.SeenText:
	text "Eek! Don't try"
	line "anything funny in"
	cont "the dark!"
	done

.BeatenText:
	text "It"
	line "was too dark!"
	done

GenericTrainerRockTunnel1FCooltrainerF2:
	generictrainer JR_TRAINER_F, UNA, EVENT_BEAT_ROCK_TUNNEL_1_TRAINER_5, .SeenText, .BeatenText

	text "You looked cute"
	line "and harmless!"
	done

.SeenText:
	text "I came this far"
	line "for #mon!"
	done

.BeatenText:
	text "I'm"
	line "out of #mon!"
	done

GenericTrainerRockTunnel1FCooltrainerF3:
	generictrainer JR_TRAINER_F, VERA, EVENT_BEAT_ROCK_TUNNEL_1_TRAINER_6, .SeenText, .BeatenText

	text "Whew! I'm all"
	line "sweaty now!"
	done

.SeenText:
	text "You have #mon!"
	line "Let's start!"
	done

.BeatenText:
	text "You"
	line "play hard!"
	done

RockTunnel1FSignText:
	text "Rock Tunnel"
	line "Cerulean City -"
	cont "Lavender Town"
	done
