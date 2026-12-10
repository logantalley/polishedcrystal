Route6Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route6Gate.asm"

	def_coord_events
	coord_event 3, 2, SCENE_ALWAYS, .GuardStopsScript
	coord_event 4, 2, SCENE_ALWAYS, .GuardStopsScript

	def_bg_events

	def_object_events
	object_event 6, 2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GuardScript, -1

	saffron_guard RIGHT, step_down
