; yellow-import: generated sha1 e0db1bbe158aa507ae3bf91c757944dc0f551279 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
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
	object_event  4,  2, SPRITE_CAPTAIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnneCaptainsRoomCaptainTodoText, -1

	object_const_def
	const SSANNECAPTAINSROOM_CAPTAIN

; yellow: SSAnneCaptainsRoom_Script also calls: SSAnneCaptainsRoomEventScript

SSAnneCaptainsRoomCaptainTodoText:
	; TODO(yellow): placeholder; checks EVENT_GOT_HM01; text SSAnneCaptainsRoomRubCaptainsBackText; text SSAnneCaptainsRoomCaptainIFeelMuchBetterText; gives HM_CUT, 1; text SSAnneCaptainsRoomCaptainReceivedHM01Text; sets EVENT_GOT_HM01; text SSAnneCapt…
	text "…"
	done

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
	line "Rub-rub...@"
	text_end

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
	prompt

SSAnneCaptainsRoomCaptainReceivedHM01Text:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> got"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

SSAnneCaptainsRoomCaptainNotSickAnymoreText:
	text "Captain: Whew!"

	para "Now that I'm not"
	line "sick anymore, I"
	cont "guess it's time."
	done

SSAnneCaptainsRoomCaptainHM01NoRoomText:
	text "Oh no! You have"
	line "no room for this!"
	done
