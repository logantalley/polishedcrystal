; yellow-import: generated sha1 0f910f502e843340611671b24dea62fb55b935e4 (edit freely; any edit keeps --apply from overwriting it)
CeruleanCave1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 24, 17, CERULEAN_CITY, 7
	warp_event 25, 17, CERULEAN_CITY, 7
	warp_event 27,  1, CERULEAN_CAVE_2F, 1
	warp_event 23,  7, CERULEAN_CAVE_2F, 2
	warp_event 18,  9, CERULEAN_CAVE_2F, 3
	warp_event  7,  1, CERULEAN_CAVE_2F, 4
	warp_event  1,  3, CERULEAN_CAVE_2F, 5
	warp_event  3, 11, CERULEAN_CAVE_2F, 6
	warp_event  0,  6, CERULEAN_CAVE_B1F, 1

	def_coord_events

	def_bg_events
	bg_event 18,  7, BGEVENT_ITEM + PP_UP, EVENT_CERULEAN_CAVE_1F_HIDDEN_PP_UP

	def_object_events
	itemball_event 29, 16, RARE_CANDY, 1, EVENT_CERULEAN_CAVE_1F_RARE_CANDY
	itemball_event  7, 11, MAX_ELIXIR, 1, EVENT_CERULEAN_CAVE_1F_MAX_ELIXIR
	itemball_event 29,  9, MAX_REVIVE, 1, EVENT_CERULEAN_CAVE_1F_MAX_REVIVE
	itemball_event 18,  3, ULTRA_BALL, 1, EVENT_CERULEAN_CAVE_1F_ULTRA_BALL

	object_const_def
	const CERULEANCAVE1F_RARE_CANDY
	const CERULEANCAVE1F_MAX_ELIXER
	const CERULEANCAVE1F_MAX_REVIVE
	const CERULEANCAVE1F_ULTRA_BALL
