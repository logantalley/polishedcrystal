Route16Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route16Gate1F.asm"

	def_coord_events
	coord_event 4, 7, SCENE_ALWAYS, .GuardStops
	coord_event 4, 8, SCENE_ALWAYS, .GuardStops
	coord_event 4, 9, SCENE_ALWAYS, .GuardStops
	coord_event 4, 10, SCENE_ALWAYS, .GuardStops

	def_bg_events

	def_object_events
	object_event 4, 5, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GuardScript, -1 ; TEXT_ROUTE16GATE1F_GUARD
	object_event 4, 3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GamblerText, -1 ; TEXT_ROUTE16GATE1F_GAMBLER

	bike_guard 7

.NoBikeText:
	text "No pedestrians"
	line "are allowed on"
	cont "CYCLING ROAD!"
	done

.BikeText:
	text "CYCLING ROAD is a"
	line "downhill course"
	cont "by the sea. It's"
	cont "a great ride."
	done

.WaitText:
	text "Excuse me! Wait"
	line "up please!"
	done

.GamblerText:
	text "How'd you get in?"
	line "Good effort!"
	done
