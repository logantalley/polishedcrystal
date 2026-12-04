; yellow-import: generated sha1 421c5ba310cccad71872c7e374b5f5be1c4908b5 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 4 item(s); see utils/yellow/README.md
ViridianMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, VIRIDIAN_CITY, 2
	warp_event  4,  7, VIRIDIAN_CITY, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianMartObject1TodoText, -1
	object_event  5,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianMartObject2TodoText, -1
	object_event  3,  3, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianMartObject3TodoText, -1

	object_const_def
	const VIRIDIANMART_CLERK
	const VIRIDIANMART_YOUNGSTER
	const VIRIDIANMART_COOLTRAINER_M

; yellow: ViridianMart_Script also calls: ViridianMartCheckParcelDeliveredScript

ViridianMartObject1TodoText:
	; TODO(yellow): placeholder; no text pointer
	text "…"
	done

ViridianMartObject2TodoText:
	; TODO(yellow): placeholder; no text pointer
	text "…"
	done

ViridianMartObject3TodoText:
	; TODO(yellow): placeholder; no text pointer
	text "…"
	done

ViridianMartClerkSayHiToOakText:
	text "Okay! Say hi to"
	line "Prof.Oak for me!"
	done

ViridianMartClerkYouCameFromPalletTownText:
	text "Hey! You came from"
	line "Pallet Town?"
	done

ViridianMartClerkParcelQuestText:
	text "You know Prof."
	line "Oak, right?"

	para "His order came in."
	line "Will you take it"
	cont "to him?"

	para "<PLAYER> got"
	line "Oak's Parcel!@"
	text_end

ViridianMartYoungsterText:
	text "This shop sells a"
	line "lot of Parlyz"
	cont "HEALs."
	done

ViridianMartCooltrainerMText:
	text "The shop finally"
	line "has some POTIONs"
	cont "in stock."
	done
