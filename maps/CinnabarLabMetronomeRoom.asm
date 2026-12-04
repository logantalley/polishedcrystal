CinnabarLabMetronomeRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CINNABAR_LAB, 4
	warp_event  3,  7, CINNABAR_LAB, 4

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_JUMPTEXT, CinnabarLabMetronomeRoomPCText
	bg_event  1,  4, BGEVENT_JUMPTEXT, CinnabarLabMetronomeRoomPCText
	bg_event  2,  1, BGEVENT_JUMPTEXT, CinnabarLabMetronomeRoomAmberPipeText

	def_object_events
	object_event  7,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarLabMetronomeRoomScientist1Script, -1
	object_event  2,  3, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarLabMetronomeRoomScientist2Text, -1

	object_const_def
	const CINNABARLABMETRONOMEROOM_SCIENTIST1
	const CINNABARLABMETRONOMEROOM_SCIENTIST2

CinnabarLabMetronomeRoomScientist1Script:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM35
	iftruefwd .GotTM
	writetext CinnabarLabMetronomeRoomScientist1Text
	promptbutton
	verbosegivetmhm TM_SAFEGUARD ; Yellow: TM35 Metronome
	setevent EVENT_GOT_TM35
.GotTM:
	jumpopenedtext CinnabarLabMetronomeRoomScientist1TM35ExplanationText

CinnabarLabMetronomeRoomScientist1Text:
	text "Tch-tch-tch!"
	line "I made a cool TM!"

	para "It can cause all"
	line "kinds of fun!"
	done

CinnabarLabMetronomeRoomScientist2Text:
	text "Eevee can evolve"
	line "into 1 of 3 kinds"
	cont "of #mon."
	done

CinnabarLabMetronomeRoomPCText:
	text "There's an e-mail"
	line "message!"

	para "..."

	para "The 3 legendary"
	line "bird #mon are"
	cont "Articuno, Zapdos"
	cont "and Moltres."

	para "Their whereabouts"
	line "are unknown."

	para "We plan to explore"
	line "the cavern close"
	cont "to Cerulean."

	para "From: #mon"
	line "Research Team"

	para "..."
	done

CinnabarLabMetronomeRoomAmberPipeText:
	text "An amber pipe!"
	done

CinnabarLabMetronomeRoomScientist1TM35ExplanationText:
	text "Tch-tch-tch!"
	line "That TM is"
	cont "Safeguard!"

	para "It keeps your"
	line "#mon safe from"
	cont "status problems!"
	done
