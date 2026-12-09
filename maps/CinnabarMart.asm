CinnabarMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CinnabarMart.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CINNABARMART_CLERK
	object_event 6, 2, SPRITE_LADY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SilphWorkerFText, -1 ; TEXT_CINNABARMART_SILPH_WORKER_F
	object_event 3, 4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ScientistText, -1 ; TEXT_CINNABARMART_SCIENTIST

.Todo:
	text "TODO"
	done

.SilphWorkerFText:
	text "Don't they have X"
	line "ATTACK? It's good"
	cont "for battles!"
	done

.ScientistText:
	text "It never hurts to"
	line "have extra items!"
	done
