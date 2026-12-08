YellowSafariZoneGate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowSafariZoneGate.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 6, 2, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFARIZONEGATE_SAFARI_ZONE_WORKER1
	object_event 1, 4, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFARIZONEGATE_SAFARI_ZONE_WORKER2

.Text:
	text "TODO"
	done
