ViridianForestSouthGate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/ViridianForestSouthGate.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 8, 4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GirlText, -1 ; TEXT_VIRIDIANFORESTSOUTHGATE_GIRL
	object_event 2, 4, SPRITE_TWIN, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .LittleGirlText, -1 ; TEXT_VIRIDIANFORESTSOUTHGATE_LITTLE_GIRL

.GirlText:
	text "Are you going to"
	line "VIRIDIAN FOREST?"
	cont "Be careful, it's"
	cont "a natural maze!"
	done

.LittleGirlText:
	text "You have to roam"
	line "far to get new"
	cont "kinds of POKéMON."
	para "Look for other"
	line "types outside of"
	cont "VIRIDIAN FOREST."
	done
