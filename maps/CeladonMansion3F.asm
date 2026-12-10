CeladonMansion3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMansion3F.asm"

	def_coord_events

	def_bg_events
	bg_event  1,  3, BGEVENT_JUMPTEXT, .GameProgramPcText ; TEXT_CELADONMANSION3F_GAME_PROGRAM_PC
	bg_event  4,  3, BGEVENT_JUMPTEXT, .PlayingGamePcText ; TEXT_CELADONMANSION3F_PLAYING_GAME_PC
	bg_event  1,  6, BGEVENT_JUMPTEXT, .GameScriptPcText ; TEXT_CELADONMANSION3F_GAME_SCRIPT_PC
	bg_event  4,  9, BGEVENT_JUMPTEXT, .DevRoomSignText ; TEXT_CELADONMANSION3F_DEV_ROOM_SIGN

	def_object_events
	object_event 0, 4, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .ProgrammerScript, -1 ; TEXT_CELADONMANSION3F_PROGRAMMER
	object_event 3, 4, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GraphicArtistScript, -1 ; TEXT_CELADONMANSION3F_GRAPHIC_ARTIST
	object_event 0, 7, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .WriterScript, -1 ; TEXT_CELADONMANSION3F_WRITER
	object_event 2, 3, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GameDesignerScript, -1 ; TEXT_CELADONMANSION3F_GAME_DESIGNER

.ProgrammerScript:
	checkdexdone
	iftrue_jumptextfaceplayer .ProgrammerDoneText
	jumptextfaceplayer .ProgrammerText

.WriterScript:
	checkdexdone
	iftrue_jumptextfaceplayer .WriterDoneText
	jumptextfaceplayer .WriterText

.GraphicArtistScript:
	checkdexdone
	iffalse_jumptextfaceplayer .GraphicArtistText
	faceplayer
	opentext
	writetext .GraphicArtistDoneText
	yesorno
	iffalse_jumpopenedtext .NoPrintText
	special PrintDiploma
	jumpthisopenedtext

	text "All done!"
	done

.GameDesignerScript:
	checkdexdone
	iffalse_jumptextfaceplayer .GameDesignerText
	showtextfaceplayer .CompletedDexText
	special Diploma
	jumpthistext

	text "Go show off your"
	line "DIPLOMA to"
	cont "the development"
	cont "crew."
	done

.ProgrammerText:
	text "Me? I'm the"
	line "programmer!"
	done

.ProgrammerDoneText:
	text "Me? I'm the"
	line "programmer!"

	para "What a surprise!"
	line "I never expected"
	cont "anyone to fill a"
	cont "POKéDEX."
	done

.WriterText:
	text "I wrote the story!"
	line "Isn't ERIKA cute?"

	para "I like MISTY a"
	line "lot too!"

	para "Oh, and SABRINA,"
	line "I like her!"
	done

.WriterDoneText:
	text "I wrote the story!"

	para "It's great you"
	line "caught all the"
	cont "POKéMON! Thanks!"
	done

.GraphicArtistText:
	text "I'm the graphic"
	line "artist!"
	cont "I drew you!"
	done

.GraphicArtistDoneText:
	text "I'm the graphic"
	line "artist!"

	para "Wow, you finished"
	line "your POKéDEX!"
	cont "Want me to PRINT"
	cont "out a DIPLOMA"
	cont "as proof?"
	done

.NoPrintText:
	text "Just tell me if"
	line "you want to PRINT"
	cont "out a DIPLOMA."
	done

.GameDesignerText:
	text "Is that right?"

	para "I'm the game"
	line "designer!"

	para "Filling up your"
	line "POKéDEX is tough,"
	cont "but don't quit!"

	para "When you finish,"
	line "come tell me!"
	done

.CompletedDexText:
	text "Wow! Excellent!"
	line "You completed"
	cont "your POKéDEX!"
	cont "Congratulations!"
	cont "..."
	done

.GameProgramPcText:
	text "It's the game"
	line "program! Messing"
	cont "with it could bug"
	cont "out the game!"
	done

.PlayingGamePcText:
	text "Someone's playing"
	line "a game instead of"
	cont "working!"
	done

.GameScriptPcText:
	text "It's the script!"
	line "Better not look"
	cont "at the ending!"
	done

.DevRoomSignText:
	text "GAME FREAK"
	line "Development Room"
	done
