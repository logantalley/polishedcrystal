; yellow-import: generated sha1 794111219a58ee50c8b5260f0da630fcd461066b (edit freely; any edit keeps --apply from overwriting it)
VermilionMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, VERMILION_CITY, 3
	warp_event  4,  7, VERMILION_CITY, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, MART_VERMILION_MART, -1
	object_event  5,  6, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionMartCooltrainerMText, -1
	object_event  3,  3, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionMartCooltrainerFText, -1

	object_const_def
	const VERMILIONMART_CLERK
	const VERMILIONMART_COOLTRAINER_M
	const VERMILIONMART_COOLTRAINER_F

VermilionMartCooltrainerMText:
	text "There are evil"
	line "people who will"
	cont "use #mon for"
	cont "criminal acts."

	para "Team Rocket"
	line "traffics in rare"
	cont "#mon."

	para "They also abandon"
	line "#mon that they"
	cont "consider not to"
	cont "be popular or"
	cont "useful."
	done

VermilionMartCooltrainerFText:
	text "I think #mon"
	line "can be good or"
	cont "evil. It depends"
	cont "on the trainer."
	done
