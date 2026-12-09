Route11Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route11Gate1F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GuardText, -1 ; TEXT_ROUTE11GATE1F_GUARD

.GuardText:
	text "When you catch"
	line "lots of POKéMON,"
	cont "isn't it hard to"
	cont "think up names?"
	para "In LAVENDER TOWN,"
	line "there's a man who"
	cont "rates POKéMON"
	cont "nicknames."
	para "He'll help you"
	line "rename them too!"
	done
