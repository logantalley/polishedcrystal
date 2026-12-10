SSAnneCaptainsRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SSAnneCaptainsRoom.asm"

	def_coord_events

	def_bg_events
	bg_event  4,  1, BGEVENT_JUMPTEXT, .TrashText ; TEXT_SSANNECAPTAINSROOM_TRASH
	bg_event  1,  2, BGEVENT_JUMPTEXT, .SeasickBookText ; TEXT_SSANNECAPTAINSROOM_SEASICK_BOOK

	def_object_events
	object_event 4, 2, SPRITE_CAPTAIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .CaptainScript, -1 ; TEXT_SSANNECAPTAINSROOM_CAPTAIN

.CaptainScript: ; seasick: he faces away until you rub his back
	checkevent EVENT_GOT_HM01
	iftrue_jumptextfaceplayer .CaptainNotSickAnymoreText
	opentext
	writetext .RubCaptainsBackText
	playmusic MUSIC_HEAL
	pause 60
	playmapmusic
	setevent EVENT_RUBBED_CAPTAINS_BACK
	faceplayer
	writetext .CaptainIFeelMuchBetterText
	promptbutton
	verbosegivetmhm HM_CUT
	setevent EVENT_GOT_HM01
	endtext

.RubCaptainsBackText:
	text "CAPTAIN: Ooargh..."
	line "I feel hideous..."
	cont "Urrp! Seasick..."

	para "<PLAYER> rubbed"
	line "the CAPTAIN's"
	cont "back!"

	para "Rub-rub..."
	line "Rub-rub..."
	done

.CaptainIFeelMuchBetterText:
	text "CAPTAIN: Whew!"
	line "Thank you! I"
	cont "feel much better!"

	para "You want to see"
	line "my CUT technique?"

	para "I could show you"
	line "if I wasn't ill..."

	para "I know! You can"
	line "have this!"

	para "Teach it to your"
	line "POKéMON and you"
	cont "can see it CUT"
	cont "anytime!"
	done

.CaptainNotSickAnymoreText:
	text "CAPTAIN: Whew!"

	para "Now that I'm not"
	line "sick anymore, I"
	cont "guess it's time."
	done

.TrashText:
	text "Yuck! Shouldn't"
	line "have looked!"
	done

.SeasickBookText:
	text "How to Conquer"
	line "Seasickness..."
	cont "The CAPTAIN's"
	cont "reading this!"
	done
