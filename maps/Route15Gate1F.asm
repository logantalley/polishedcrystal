Route15Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route15Gate1F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GuardText, -1 ; TEXT_ROUTE15GATE1F_GUARD

.GuardText:
	text "Are you working"
	line "on a POKéDEX?"
	para "PROF.OAK's AIDE"
	line "came by here."
	done
