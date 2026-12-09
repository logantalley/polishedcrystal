CeladonHotel_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonHotel.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 1, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GrannyText, -1 ; TEXT_CELADONHOTEL_GRANNY
	object_event 2, 4, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BeautyText, -1 ; TEXT_CELADONHOTEL_BEAUTY
	object_event 8, 4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerdText, -1 ; TEXT_CELADONHOTEL_SUPER_NERD

.GrannyText:
	text "POKéMON? No, this"
	line "is a hotel for"
	cont "people."
	para "We're full up."
	done

.BeautyText:
	text "I'm on vacation"
	line "with my brother"
	cont "and boy friend."
	para "CELADON is such a"
	line "pretty city!"
	done

.SuperNerdText:
	text "Why did she bring"
	line "her brother?"
	done
