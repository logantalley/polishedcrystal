YellowRoute15Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowRoute15Gate1F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE15GATE1F_GUARD

.Text:
	text "TODO"
	done
