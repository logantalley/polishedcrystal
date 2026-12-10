Route8Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route8Gate.asm"

	def_coord_events
	coord_event 2, 3, SCENE_ALWAYS, .GuardStopsScript
	coord_event 2, 4, SCENE_ALWAYS, .GuardStopsScript

	def_bg_events

	def_object_events
	object_event 2, 1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GuardScript, -1

	saffron_guard UP, step_right
