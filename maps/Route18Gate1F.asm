Route18Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route18Gate1F.asm"

	def_coord_events
	coord_event 4, 3, SCENE_ALWAYS, .GuardStops
	coord_event 4, 4, SCENE_ALWAYS, .GuardStops
	coord_event 4, 5, SCENE_ALWAYS, .GuardStops
	coord_event 4, 6, SCENE_ALWAYS, .GuardStops

	def_bg_events

	def_object_events
	object_event 4, 1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GuardScript, -1 ; TEXT_ROUTE18GATE1F_GUARD

	bike_guard 3

.NoBikeText:
	text "You need a BICYCLE"
	line "for CYCLING ROAD!"
	done

.BikeText:
	text "CYCLING ROAD is"
	line "all uphill from"
	cont "here."
	done

.WaitText:
	text "Excuse me!"
	done
