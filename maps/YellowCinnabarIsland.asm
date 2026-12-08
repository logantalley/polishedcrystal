YellowCinnabarIsland_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowCinnabarIsland.asm"

	def_coord_events

	def_bg_events
	bg_event  9,  5, BGEVENT_JUMPTEXT, .Text ; TEXT_CINNABARISLAND_SIGN
	bg_event 16, 11, BGEVENT_JUMPTEXT, .Text ; TEXT_CINNABARISLAND_MART_SIGN
	bg_event 12, 11, BGEVENT_JUMPTEXT, .Text ; TEXT_CINNABARISLAND_POKECENTER_SIGN
	bg_event  9, 11, BGEVENT_JUMPTEXT, .Text ; TEXT_CINNABARISLAND_POKEMONLAB_SIGN
	bg_event 13,  3, BGEVENT_JUMPTEXT, .Text ; TEXT_CINNABARISLAND_GYM_SIGN

	def_object_events
	object_event 12, 5, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CINNABARISLAND_GIRL
	object_event 14, 6, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CINNABARISLAND_GAMBLER

.Text:
	text "TODO"
	done
