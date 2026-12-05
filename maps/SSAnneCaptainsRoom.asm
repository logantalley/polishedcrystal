SSAnneCaptainsRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  7, SS_ANNE_2F, 9

	def_coord_events

	def_bg_events
	bg_event  4,  1, BGEVENT_JUMPTEXT, SSAnneCaptainsRoomTrashText
	bg_event  1,  2, BGEVENT_JUMPTEXT, SSAnneCaptainsRoomSeasickBookText

	def_object_events
	object_event  4,  2, SPRITE_CAPTAIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SSAnneCaptainsRoomCaptainScript, -1

	object_const_def
	const SSANNECAPTAINSROOM_CAPTAIN

SSAnneCaptainsRoomCaptainScript:
	checkevent EVENT_GOT_HM01
	iftrue_jumptextfaceplayer SSAnneCaptainsRoomCaptainNotSickAnymoreText
	; Yellow: the Captain keeps facing away until his back is rubbed
	opentext
	writetext SSAnneCaptainsRoomRubCaptainsBackText
	playmusic MUSIC_HEAL
	pause 60
	special RestartMapMusic
	setevent EVENT_RUBBED_CAPTAINS_BACK
	faceplayer
	writetext SSAnneCaptainsRoomCaptainIFeelMuchBetterText
	promptbutton
	verbosegivetmhm HM_CUT
	setevent EVENT_GOT_HM01
	endtext

SSAnneCaptainsRoomTrashText:
	text "Yuck! Shouldn't"
	line "have looked!"
	done

SSAnneCaptainsRoomSeasickBookText:
	text "How to Conquer"
	line "Seasickness..."
	cont "The Captain's"
	cont "reading this!"
	done

SSAnneCaptainsRoomRubCaptainsBackText:
	text "Captain: Ooargh..."
	line "I feel hideous..."
	cont "Urrp! Seasick..."

	para "<PLAYER> rubbed"
	line "the Captain's"
	cont "back!"

	para "Rub-rub..."
	line "Rub-rub..."
	done

SSAnneCaptainsRoomCaptainIFeelMuchBetterText:
	text "Captain: Whew!"
	line "Thank you! I"
	cont "feel much better!"

	para "You want to see"
	line "my Cut technique?"

	para "I could show you"
	line "if I wasn't ill..."

	para "I know! You can"
	line "have this!"

	para "Teach it to your"
	line "#mon and you"
	cont "can see it Cut"
	cont "anytime!"
	done

SSAnneCaptainsRoomCaptainNotSickAnymoreText:
	text "Captain: Whew!"

	para "Now that I'm not"
	line "sick anymore, I"
	cont "guess it's time."
	done
