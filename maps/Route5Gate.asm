Route5Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route5Gate.asm"

	def_coord_events
	coord_event 3, 3, SCENE_ALWAYS, .GuardStopsScript
	coord_event 4, 3, SCENE_ALWAYS, .GuardStopsScript

	def_bg_events

	def_object_events
	object_event 1, 3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GuardScript, -1

	saffron_guard LEFT, step_up
