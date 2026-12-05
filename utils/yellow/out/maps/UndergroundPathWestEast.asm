; yellow-import: generated sha1 59befeaacc09a53fc886c371be963e5f716c9169 (edit freely; any edit keeps --apply from overwriting it)
UndergroundPathWestEast_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  5, UNDERGROUND_PATH_ROUTE_7, 3
	warp_event 47,  2, UNDERGROUND_PATH_ROUTE_8, 3

	def_coord_events

	def_bg_events
	bg_event 12,  2, BGEVENT_ITEM + NUGGET, EVENT_UNDERGROUND_PATH_WEST_EAST_HIDDEN_NUGGET
	bg_event 21,  5, BGEVENT_ITEM + ELIXIR, EVENT_UNDERGROUND_PATH_WEST_EAST_HIDDEN_ELIXIR

	def_object_events
