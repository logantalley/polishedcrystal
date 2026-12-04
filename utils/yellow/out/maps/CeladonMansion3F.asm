; yellow-import: generated sha1 f1ce5747df5c04287261c863cb2b3887e976c247 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 4 item(s); see utils/yellow/README.md
CeladonMansion3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  6,  1, CELADON_MANSION_2F, 1
	warp_event  7,  1, CELADON_MANSION_ROOF, 1
	warp_event  2,  1, CELADON_MANSION_ROOF, 2
	warp_event  4,  1, CELADON_MANSION_2F, 4

	def_coord_events

	def_bg_events
	bg_event  1,  3, BGEVENT_JUMPTEXT, CeladonMansion3FGameProgramPCText
	bg_event  4,  3, BGEVENT_JUMPTEXT, CeladonMansion3FPlayingGamePCText
	bg_event  1,  6, BGEVENT_JUMPTEXT, CeladonMansion3FGameScriptPCText
	bg_event  4,  9, BGEVENT_JUMPTEXT, CeladonMansion3FDevRoomSignText

	def_object_events
	object_event  0,  4, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMansion3FProgrammerTodoText, -1
	object_event  3,  4, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMansion3FGraphicArtistText, -1
	object_event  0,  7, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMansion3FWriterText, -1
	object_event  2,  3, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMansion3FGameDesignerText, -1

	object_const_def
	const CELADONMANSION3F_PROGRAMMER
	const CELADONMANSION3F_GRAPHIC_ARTIST
	const CELADONMANSION3F_WRITER
	const CELADONMANSION3F_GAME_DESIGNER

CeladonMansion3FProgrammerTodoText:
	; TODO(yellow): placeholder; call CeladonMansion3_PokedexCount
	text "…"
	done

CeladonMansion3FGraphicArtistText:
	text "I'm the graphic"
	line "artist!"
	cont "I drew you!"
	done

CeladonMansion3FWriterText:
	text "I wrote the story!"
	line "Isn't Erika cute?"

	para "I like Misty a"
	line "lot too!"

	para "Oh, and Sabrina,"
	line "I like her!"
	done

CeladonMansion3FGameDesignerText:
	text "Is that right?"

	para "I'm the game"
	line "designer!"

	para "Filling up your"
	line "#Dex is tough,"
	cont "but don't quit!"

	para "When you finish,"
	line "come tell me!"
	done

CeladonMansion3FGameProgramPCText:
	text "It's the game"
	line "program! Messing"
	cont "with it could bug"
	cont "out the game!"
	done

CeladonMansion3FPlayingGamePCText:
	text "Someone's playing"
	line "a game instead of"
	cont "working!"
	done

CeladonMansion3FGameScriptPCText:
	text "It's the script!"
	line "Better not look"
	cont "at the ending!"
	done

CeladonMansion3FDevRoomSignText:
	text "Game Freak"
	line "Development Room"
	done

CeladonMansion3FProgrammerText:
	text "Me? I'm the"
	line "programmer!"
	done

CeladonMansion3FProgrammerText2:
	text "Me? I'm the"
	line "programmer!"

	para "What a surprise!"
	line "I never expected"
	cont "anyone to fill a"
	cont "#Dex."
	done

CeladonMansion3FGraphicArtistText2:
	text "I'm the graphic"
	line "artist!"

	para "Wow, you finished"
	line "your #Dex!"
	cont "Want me to Print"
	cont "out a Diploma"
	cont "as proof?"
	done

CeladonMansion3FGraphicArtistText3:
	text "Just tell me if"
	line "you want to Print"
	cont "out a Diploma."
	done

CeladonMansion3FGraphicArtistText4:
	text "All done!"
	done

CeladonMansion3FGraphicArtistText5:
	text "OK, let's not"
	line "Print."
	done

CeladonMansion3FWriterText2:
	text "I wrote the story!"

	para "It's great you"
	line "caught all the"
	cont "#mon! Thanks!"
	done

CeladonMansion3FGameDesignerCompletedDexText:
	text "Wow! Excellent!"
	line "You completed"
	cont "your #Dex!"
	cont "Congratulations!"
	cont "...@"
	text_end

CeladonMansion3FGameDesignerCompletedDexText2:
	text "Go show off your"
	line "Diploma to"
	cont "the development"
	cont "crew."
	done
