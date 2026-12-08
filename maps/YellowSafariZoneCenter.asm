YellowSafariZoneCenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowSafariZoneCenter.asm"

	def_coord_events

	def_bg_events
	bg_event 18, 20, BGEVENT_JUMPTEXT, .Text ; TEXT_SAFARIZONECENTER_REST_HOUSE_SIGN
	bg_event 14, 22, BGEVENT_JUMPTEXT, .Text ; TEXT_SAFARIZONECENTER_TRAINER_TIPS_SIGN

	def_object_events
	object_event 14, 10, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFARIZONECENTER_NUGGET, NUGGET

.Text:
	text "TODO"
	done
