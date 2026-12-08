YellowTradeCenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowTradeCenter.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 2, SPRITE_RED, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_TRADECENTER_OPPONENT

.Text:
	text "TODO"
	done
