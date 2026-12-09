ViridianForestNorthGate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/ViridianForestNorthGate.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerdText, -1 ; TEXT_VIRIDIANFORESTNORTHGATE_SUPER_NERD
	object_event 2, 5, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GrampsText, -1 ; TEXT_VIRIDIANFORESTNORTHGATE_GRAMPS

.SuperNerdText:
	text "Many POKéMON live"
	line "only in forests "
	cont "and caves."
	para "You need to look"
	line "everywhere to get"
	cont "different kinds!"
	done

.GrampsText:
	text "Have you noticed"
	line "the bushes on the"
	cont "roadside?"
	para "They can be cut"
	line "down by a special"
	cont "POKéMON move."
	done
