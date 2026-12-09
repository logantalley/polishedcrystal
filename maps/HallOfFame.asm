HallOfFame_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/HallOfFame.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .OakText, -1 ; TEXT_HALLOFFAME_OAK

.OakText:
	text "OAK: Er-hem!"
	line "Congratulations,"
	cont "<PLAYER>!"
	para "This floor is the"
	line "POKéMON HALL OF"
	cont "FAME!"
	para "POKéMON LEAGUE"
	line "champions are"
	cont "honored for their"
	cont "exploits here!"
	para "Their POKéMON are"
	line "also recorded in"
	cont "the HALL OF FAME!"
	para "<PLAYER>! You have"
	line "endeavored hard"
	cont "to become the new"
	cont "LEAGUE champion!"
	para "Congratulations,"
	line "<PLAYER>, you and"
	cont "your POKéMON are"
	cont "HALL OF FAMERs!"
	done
