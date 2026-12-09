SilphCo1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SilphCo1F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .LinkReceptionistText, -1 ; TEXT_SILPHCO1F_LINK_RECEPTIONIST

.LinkReceptionistText:
	text "Welcome!"
	para "The PRESIDENT is"
	line "in the boardroom"
	cont "on 11F!"
	done
