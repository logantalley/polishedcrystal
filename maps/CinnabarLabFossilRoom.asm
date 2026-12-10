CinnabarLabFossilRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CinnabarLabFossilRoom.asm"

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_UP, .PCScript ; OpenPokemonCenterPC
	bg_event  2,  4, BGEVENT_UP, .PCScript ; OpenPokemonCenterPC

	def_object_events
	object_event 5, 2, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, .FossilScientistScript, -1 ; TEXT_CINNABARLABFOSSILROOM_SCIENTIST1
	object_event 7, 6, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, trade, NPC_TRADE_STICKY, -1 ; TEXT_CINNABARLABFOSSILROOM_SCIENTIST2

.PCScript:
	jumpstd pcscript

.FossilScientistScript: ; PC's instant revival (engine/events/fossils.asm) at Yellow's level 30
	faceplayer
	opentext
	writetext .FossilScientistText
	waitbutton
	farsjump AskResurrectFossilScript

.FossilScientistText:
	text "Hiya!"

	para "I am important"
	line "doctor!"

	para "I study here rare"
	line "POKéMON fossils!"

	para "You! Have you a"
	line "fossil for me?"
	done
