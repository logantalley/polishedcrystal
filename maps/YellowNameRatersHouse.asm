YellowNameRatersHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowNameRatersHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_NAMERATERSHOUSE_NAME_RATER

.Text:
	text "TODO"
	done
