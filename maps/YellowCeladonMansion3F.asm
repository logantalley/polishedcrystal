YellowCeladonMansion3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowCeladonMansion3F.asm"

	def_coord_events

	def_bg_events
	bg_event  1,  3, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMANSION3F_GAME_PROGRAM_PC
	bg_event  4,  3, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMANSION3F_PLAYING_GAME_PC
	bg_event  1,  6, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMANSION3F_GAME_SCRIPT_PC
	bg_event  4,  9, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMANSION3F_DEV_ROOM_SIGN

	def_object_events
	object_event 0, 4, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMANSION3F_PROGRAMMER
	object_event 3, 4, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMANSION3F_GRAPHIC_ARTIST
	object_event 0, 7, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMANSION3F_WRITER
	object_event 2, 3, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMANSION3F_GAME_DESIGNER

.Text:
	text "TODO"
	done
