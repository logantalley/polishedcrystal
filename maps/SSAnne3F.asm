SSAnne3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SSAnne3F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 9, 3, SPRITE_SAILOR, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SailorText, -1 ; TEXT_SSANNE3F_SAILOR

.SailorText:
	text "Our CAPTAIN is a"
	line "sword master!"
	para "He even teaches"
	line "CUT to POKéMON!"
	done
