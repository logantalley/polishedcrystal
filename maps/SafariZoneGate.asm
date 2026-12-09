SafariZoneGate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SafariZoneGate.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 6, 2, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SafariZoneWorker1Text, -1 ; TEXT_SAFARIZONEGATE_SAFARI_ZONE_WORKER1
	object_event 1, 4, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFARIZONEGATE_SAFARI_ZONE_WORKER2

.SafariZoneWorker1Text:
	text "Welcome to the"
	line "SAFARI ZONE!"
	done

.Todo:
	text "TODO"
	done
