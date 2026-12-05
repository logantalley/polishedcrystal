; yellow-import: generated sha1 32a4a80fa97faefc2d5cc6c566f33dfc0ca8c2a2 (edit freely; any edit keeps --apply from overwriting it)
CeruleanCave2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 29,  1, CERULEAN_CAVE_1F, 3
	warp_event 22,  6, CERULEAN_CAVE_1F, 4
	warp_event 19,  7, CERULEAN_CAVE_1F, 5
	warp_event  9,  1, CERULEAN_CAVE_1F, 6
	warp_event  1,  3, CERULEAN_CAVE_1F, 7
	warp_event  3, 11, CERULEAN_CAVE_1F, 8

	def_coord_events

	def_bg_events
	bg_event 16, 13, BGEVENT_ITEM + PP_UP, EVENT_CERULEAN_CAVE_2F_HIDDEN_PP_UP

	def_object_events
	itemball_event  0, 11, RARE_CANDY, 1, EVENT_CERULEAN_CAVE_2F_RARE_CANDY
	itemball_event 16,  7, ULTRA_BALL, 1, EVENT_CERULEAN_CAVE_2F_ULTRA_BALL
	itemball_event 19, 11, MAX_REVIVE, 1, EVENT_CERULEAN_CAVE_2F_MAX_REVIVE
	itemball_event 27,  9, FULL_RESTORE, 1, EVENT_CERULEAN_CAVE_2F_FULL_RESTORE

	object_const_def
	const CERULEANCAVE2F_RARE_CANDY
	const CERULEANCAVE2F_ULTRA_BALL
	const CERULEANCAVE2F_MAX_REVIVE
	const CERULEANCAVE2F_FULL_RESTORE
