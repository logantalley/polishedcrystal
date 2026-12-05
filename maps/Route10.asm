; yellow-import: generated sha1 ab9a8092a5294548bef18bc22b3979b717c94d2a (edit freely; any edit keeps --apply from overwriting it)
Route10_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, Route10CutTreeCallback
	callback MAPCALLBACK_NEWMAP, Route10FlyPoint

	def_warp_events
	warp_event 11, 19, ROCK_TUNNEL_POKECENTER, 1
	warp_event  8, 17, ROCK_TUNNEL_1F, 1
	warp_event  8, 53, ROCK_TUNNEL_1F, 3
	warp_event  6, 39, POWER_PLANT, 1

	def_coord_events

	def_bg_events
	bg_event  7, 19, BGEVENT_JUMPTEXT, Route10RockTunnelSignText
	bg_event 12, 19, BGEVENT_JUMPSTD, pokecentersign
	bg_event  9, 55, BGEVENT_JUMPTEXT, Route10RockTunnelSignText
	bg_event  5, 41, BGEVENT_JUMPTEXT, Route10PowerPlantSignText
	bg_event  9, 17, BGEVENT_ITEM + SUPER_POTION, EVENT_ROUTE_10_HIDDEN_SUPER_POTION
	bg_event 16, 53, BGEVENT_ITEM + MAX_ETHER, EVENT_ROUTE_10_HIDDEN_MAX_ETHER

	def_object_events
	object_event 10, 44, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute10SuperNerd1, -1
	object_event  3, 57, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute10Hiker1, -1
	object_event 14, 64, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute10SuperNerd2, -1
	object_event  7, 25, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute10CooltrainerF1, -1
	object_event  3, 61, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute10Hiker2, -1
	object_event  7, 54, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute10CooltrainerF2, -1
	cuttree_event  9, 18, -1
	cuttree_event  9, 20, -1
	cuttree_event  9, 22, -1
	cuttree_event  9, 24, -1

	object_const_def
	const ROUTE10_SUPER_NERD1
	const ROUTE10_HIKER1
	const ROUTE10_SUPER_NERD2
	const ROUTE10_COOLTRAINER_F1
	const ROUTE10_HIKER2
	const ROUTE10_COOLTRAINER_F2
	const ROUTE10_CUT_TREE1
	const ROUTE10_CUT_TREE2
	const ROUTE10_CUT_TREE3
	const ROUTE10_CUT_TREE4

Route10FlyPoint:
	setflag ENGINE_FLYPOINT_ROCK_TUNNEL
	endcallback

GenericTrainerRoute10SuperNerd1:
	generictrainer POKEMANIAC, POKEMANIAC_DREW, EVENT_BEAT_ROUTE_10_TRAINER_0, .SeenText, .BeatenText

	text "I have more rare"
	line "#mon at home!"
	done

.SeenText:
	text "Wow, are you a"
	line "#Maniac too?"
	cont "Want to see my"
	cont "collection?"
	done

.BeatenText:
	text "Humph."
	line "I'm not angry!"
	done

GenericTrainerRoute10Hiker1:
	generictrainer HIKER, JIM, EVENT_BEAT_ROUTE_10_TRAINER_1, .SeenText, .BeatenText

	text "Haha-ha-choo!"
	line "Ha-choo!"
	cont "Snort! Snivel!"
	done

.SeenText:
	text "Ha-hahah-ah-ha!"
	done

.BeatenText:
	text "Ha-haha!"
	line "Not laughing!"
	cont "Ha-hay fever!"
	cont "Haha-ha-choo!"
	done

GenericTrainerRoute10SuperNerd2:
	generictrainer POKEMANIAC, POKEMANIAC_EARL, EVENT_BEAT_ROUTE_10_TRAINER_2, .SeenText, .BeatenText

	text "I don't like you"
	line "for beating me!"
	done

.SeenText:
	text "Hi, kid, want to"
	line "see my #mon?"
	done

.BeatenText:
	text "Oh no!"
	line "My #mon!"
	done

GenericTrainerRoute10CooltrainerF1:
	generictrainer JR_TRAINER_F, ALI, EVENT_BEAT_ROUTE_10_TRAINER_3, .SeenText, .BeatenText

	text "I noticed some"
	line "#MANIACs"
	cont "prowling around."
	done

.SeenText:
	text "I've been to a"
	line "#mon Gym a few"
	cont "times. But, I"
	cont "lost each time."
	done

.BeatenText:
	text "Ohh!"
	line "Blew it again!"
	done

GenericTrainerRoute10Hiker2:
	generictrainer HIKER, EARL, EVENT_BEAT_ROUTE_10_TRAINER_4, .SeenText, .BeatenText

	text "I feel bloated on"
	line "mountain air!"
	done

.SeenText:
	text "Ah! This mountain"
	line "air is delicious!"
	done

.BeatenText:
	text "That"
	line "cleared my head!"
	done

GenericTrainerRoute10CooltrainerF2:
	generictrainer JR_TRAINER_F, JR_TRAINER_F_ELLEN, EVENT_BEAT_ROUTE_10_TRAINER_5, .SeenText, .BeatenText

	text "The #mon here"
	line "are so chunky!"
	cont "There should be a"
	cont "pink one with a"
	cont "floral pattern!"
	done

.SeenText:
	text "I'm feeling a bit"
	line "faint from this"
	cont "tough hike."
	done

.BeatenText:
	text "I'm"
	line "not up to it!"
	done

Route10RockTunnelSignText:
	text "Rock Tunnel"
	done

Route10PowerPlantSignText:
	text "Power Plant"
	done

Route10CutTreeCallback:
	; Yellow swaps the cut tree's block; PC puts a cut tree object on the cut block
	changeblock  8, 18, $4c
	changeblock  8, 20, $4c
	changeblock  8, 22, $4c
	changeblock  8, 24, $4c
	endcallback
