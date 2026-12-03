UndergroundPathNorthSouth_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  4, UNDERGROUND_PATH_ROUTE_5, 3
	warp_event  2, 41, UNDERGROUND_PATH_ROUTE_6, 3

	def_coord_events

	def_bg_events
	bg_event  3,  4, BGEVENT_ITEM + FULL_RESTORE, EVENT_UNDERGROUND_PATH_NORTH_SOUTH_HIDDEN_FULL_RESTORE
	bg_event  4, 34, BGEVENT_ITEM + X_SP_ATK, EVENT_UNDERGROUND_PATH_NORTH_SOUTH_HIDDEN_X_SP_ATK

	def_object_events
