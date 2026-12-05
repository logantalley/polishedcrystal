; yellow-import: generated sha1 7f015ff602698778627bb5b266dfc28d485eca89 (edit freely; any edit keeps --apply from overwriting it)
SaffronMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, SAFFRON_CITY, 5
	warp_event  4,  7, SAFFRON_CITY, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, MART_SAFFRON_MART, -1
	object_event  4,  2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronMartSuperNerdText, -1
	object_event  6,  5, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronMartCooltrainerFText, -1

	object_const_def
	const SAFFRONMART_CLERK
	const SAFFRONMART_SUPER_NERD
	const SAFFRONMART_COOLTRAINER_F

SaffronMartSuperNerdText:
	text "Max Repel lasts"
	line "longer than Super"
	cont "Repel for keeping"
	cont "weaker #mon"
	cont "away!"
	done

SaffronMartCooltrainerFText:
	text "Revive is costly,"
	line "but it revives"
	cont "fainted #mon!"
	done
