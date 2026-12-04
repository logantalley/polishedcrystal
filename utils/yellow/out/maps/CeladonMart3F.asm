; yellow-import: generated sha1 669b03395e984ab664203d0330ff18ba7e78db1a (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
CeladonMart3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 12,  1, CELADON_MART_4F, 1
	warp_event 16,  1, CELADON_MART_2F, 2
	warp_event  1,  1, CELADON_MART_ELEVATOR, 1

	def_coord_events

	def_bg_events
	bg_event  2,  4, BGEVENT_JUMPTEXT, CeladonMart3FSNESText
	bg_event  3,  4, BGEVENT_JUMPTEXT, CeladonMart3FRPGText
	bg_event  5,  4, BGEVENT_JUMPTEXT, CeladonMart3FSNESText
	bg_event  6,  4, BGEVENT_JUMPTEXT, CeladonMart3FSportsGameText
	bg_event  2,  6, BGEVENT_JUMPTEXT, CeladonMart3FSNESText
	bg_event  3,  6, BGEVENT_JUMPTEXT, CeladonMart3FPuzzleGameText
	bg_event  5,  6, BGEVENT_JUMPTEXT, CeladonMart3FSNESText
	bg_event  6,  6, BGEVENT_JUMPTEXT, CeladonMart3FFightingGameText
	bg_event 14,  1, BGEVENT_JUMPTEXT, CeladonMart3FCurrentFloorSignText
	bg_event  4,  1, BGEVENT_JUMPTEXT, CeladonMart3FPokemonPosterText
	bg_event  6,  1, BGEVENT_JUMPTEXT, CeladonMart3FPokemonPosterText
	bg_event 10,  1, BGEVENT_JUMPTEXT, CeladonMart3FPokemonPosterText

	def_object_events
	object_event 16,  5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMart3FClerkTM18PreReceiveText, -1
	object_event 11,  6, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMart3FGameBoyKid1Text, -1
	object_event  7,  2, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMart3FGameBoyKid2Text, -1
	object_event  8,  2, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMart3FGameBoyKid3Text, -1
	object_event  2,  5, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMart3FLittleBoyText, -1

	object_const_def
	const CELADONMART3F_CLERK
	const CELADONMART3F_GAMEBOY_KID1
	const CELADONMART3F_GAMEBOY_KID2
	const CELADONMART3F_GAMEBOY_KID3
	const CELADONMART3F_LITTLE_BOY

CeladonMart3FClerkTM18PreReceiveText:
	text "Oh, hi! I finally"
	line "finished #mon!"

	para "Not done yet?"
	line "This might be"
	cont "useful!"
	prompt

CeladonMart3FGameBoyKid1Text:
	text "Captured #mon"
	line "are registered"
	cont "with an ID No."
	cont "and OT, the name"
	cont "of the Original"
	cont "Trainer that"
	cont "caught it!"
	done

CeladonMart3FGameBoyKid2Text:
	text "All right!"

	para "My buddy's going"
	line "to trade me his"
	cont "Kangaskhan for my"
	cont "Graveler!"
	done

CeladonMart3FGameBoyKid3Text:
	text "Come on Graveler!"

	para "I love Graveler!"
	line "I collect them!"

	para "Huh?"

	para "Graveler turned"
	line "into a different"
	cont "#mon!"
	done

CeladonMart3FLittleBoyText:
	text "You can identify"
	line "#mon you got"
	cont "in trades by"
	cont "their ID Numbers!"
	done

CeladonMart3FSNESText:
	text "It's an SNES!"
	done

CeladonMart3FRPGText:
	text "An Rpg! There's"
	line "no time for that!"
	done

CeladonMart3FSportsGameText:
	text "A sports game!"
	line "Dad'll like that!"
	done

CeladonMart3FPuzzleGameText:
	text "A puzzle game!"
	line "Looks addictive!"
	done

CeladonMart3FFightingGameText:
	text "A fighting game!"
	line "Looks tough!"
	done

CeladonMart3FCurrentFloorSignText:
	text "3F: TV Game Shop"
	done

CeladonMart3FPokemonPosterText:
	text "Red and Blue!"
	line "Both are #mon!"
	done

CeladonMart3FClerkReceivedTM18Text:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

CeladonMart3FClerkTM18ExplanationText:
	text "TM18 is Counter!"
	line "Not like the one"
	cont "I'm leaning on,"
	cont "mind you!"
	done

CeladonMart3FClerkTM18NoRoomText:
	text "Your pack is full"
	line "of items!"
	done
