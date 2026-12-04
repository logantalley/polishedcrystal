; yellow-import: generated sha1 299efd26440cfc77db3d45e66d3129526b765602 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
Route4_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, Route4FlyPoint

	def_warp_events
	warp_event 11,  5, MT_MOON_POKECENTER, 1
	warp_event 18,  5, MT_MOON_1F, 1
	warp_event 24,  5, MT_MOON_B1F, 8

	def_coord_events

	def_bg_events
	bg_event 12,  5, BGEVENT_JUMPSTD, pokecentersign
	bg_event 17,  7, BGEVENT_JUMPTEXT, Route4MtMoonSignText
	bg_event 27,  7, BGEVENT_JUMPTEXT, Route4SignText
	bg_event 40,  3, BGEVENT_ITEM + GREAT_BALL, EVENT_ROUTE_4_HIDDEN_GREAT_BALL

	def_object_events
	object_event  9,  8, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route4CooltrainerF1Text, -1
	object_event 63,  3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute4CooltrainerF2, -1
	tmhmball_event 57,  3, TM_ROAR, EVENT_ROUTE_4_TM_ROAR

	object_const_def
	const ROUTE4_COOLTRAINER_F1
	const ROUTE4_COOLTRAINER_F2
	const ROUTE4_TM_WHIRLWIND

Route4FlyPoint:
	setflag ENGINE_FLYPOINT_MT_MOON
	endcallback

GenericTrainerRoute4CooltrainerF2:
	generictrainer LASS, JENNIFER, EVENT_BEAT_ROUTE_4_TRAINER_0, .SeenText, .BeatenText

	text "There might not"
	line "be any more"
	cont "mushrooms here."

	para "I think I got"
	line "them all."
	done

.SeenText:
	text "I came to get my"
	line "mushroom #mon!"
	done

.BeatenText:
	text "Oh! My cute"
	line "mushroom #mon!"
	done

Route4CooltrainerF1Text:
	text "Ouch! I tripped"
	line "over a rocky"
	cont "#mon, Geodude!"
	done

Route4MtMoonSignText:
	text "Mt.Moon"
	line "Tunnel Entrance"
	done

Route4SignText:
	text "Route 4"
	line "Mt.Moon -"
	cont "Cerulean City"
	done
