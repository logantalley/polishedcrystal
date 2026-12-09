DiglettsCaveRoute2_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/DiglettsCaveRoute2.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .FishingGuruText, -1 ; TEXT_DIGLETTSCAVEROUTE2_FISHING_GURU

.FishingGuruText:
	text "I went to ROCK"
	line "TUNNEL, but it's"
	cont "dark and scary."
	para "If a POKéMON's"
	line "FLASH could light"
	cont "it up..."
	done
