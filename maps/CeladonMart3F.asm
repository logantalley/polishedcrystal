CeladonMart3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMart3F.asm"

	def_coord_events

	def_bg_events
	bg_event  2,  4, BGEVENT_JUMPTEXT, .Snes1Text ; TEXT_CELADONMART3F_SNES1
	bg_event  3,  4, BGEVENT_JUMPTEXT, .RpgText ; TEXT_CELADONMART3F_RPG
	bg_event  5,  4, BGEVENT_JUMPTEXT, .Snes2Text ; TEXT_CELADONMART3F_SNES2
	bg_event  6,  4, BGEVENT_JUMPTEXT, .SportsGameText ; TEXT_CELADONMART3F_SPORTS_GAME
	bg_event  2,  6, BGEVENT_JUMPTEXT, .Snes3Text ; TEXT_CELADONMART3F_SNES3
	bg_event  3,  6, BGEVENT_JUMPTEXT, .PuzzleGameText ; TEXT_CELADONMART3F_PUZZLE_GAME
	bg_event  5,  6, BGEVENT_JUMPTEXT, .Snes4Text ; TEXT_CELADONMART3F_SNES4
	bg_event  6,  6, BGEVENT_JUMPTEXT, .FightingGameText ; TEXT_CELADONMART3F_FIGHTING_GAME
	bg_event 14,  1, BGEVENT_JUMPTEXT, .CurrentFloorSignText ; TEXT_CELADONMART3F_CURRENT_FLOOR_SIGN
	bg_event  4,  1, BGEVENT_JUMPTEXT, .PokemonPoster1Text ; TEXT_CELADONMART3F_POKEMON_POSTER1
	bg_event  6,  1, BGEVENT_JUMPTEXT, .PokemonPoster2Text ; TEXT_CELADONMART3F_POKEMON_POSTER2
	bg_event 10,  1, BGEVENT_JUMPTEXT, .PokemonPoster3Text ; TEXT_CELADONMART3F_POKEMON_POSTER3

	def_object_events
	object_event 16, 5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CELADONMART3F_CLERK
	object_event 11, 6, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GameboyKid1Text, -1 ; TEXT_CELADONMART3F_GAMEBOY_KID1
	object_event 7, 2, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GameboyKid2Text, -1 ; TEXT_CELADONMART3F_GAMEBOY_KID2
	object_event 8, 2, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GameboyKid3Text, -1 ; TEXT_CELADONMART3F_GAMEBOY_KID3
	object_event 2, 5, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .LittleBoyText, -1 ; TEXT_CELADONMART3F_LITTLE_BOY

.Todo:
	text "TODO"
	done

.GameboyKid1Text:
	text "Captured POKéMON"
	line "are registered"
	cont "with an ID No."
	cont "and OT, the name"
	cont "of the Original"
	cont "Trainer that"
	cont "caught it!"
	done

.GameboyKid2Text:
	text "All right!"
	para "My buddy's going"
	line "to trade me his"
	cont "KANGASKHAN for my"
	cont "GRAVELER!"
	done

.GameboyKid3Text:
	text "Come on GRAVELER!"
	para "I love GRAVELER!"
	line "I collect them!"
	para "Huh?"
	para "GRAVELER turned"
	line "into a different"
	cont "POKéMON!"
	done

.LittleBoyText:
	text "You can identify"
	line "POKéMON you got"
	cont "in trades by"
	cont "their ID Numbers!"
	done

.Snes1Text:
	text "It's an SNES!"
	done

.RpgText:
	text "An RPG! There's"
	line "no time for that!"
	done

.Snes2Text:
	text "It's an SNES!"
	done

.SportsGameText:
	text "A sports game!"
	line "Dad'll like that!"
	done

.Snes3Text:
	text "It's an SNES!"
	done

.PuzzleGameText:
	text "A puzzle game!"
	line "Looks addictive!"
	done

.Snes4Text:
	text "It's an SNES!"
	done

.FightingGameText:
	text "A fighting game!"
	line "Looks tough!"
	done

.CurrentFloorSignText:
	text "3F: TV GAME SHOP"
	done

.PokemonPoster1Text:
	text "Red and Blue!"
	line "Both are POKéMON!"
	done

.PokemonPoster2Text:
	text "Red and Blue!"
	line "Both are POKéMON!"
	done

.PokemonPoster3Text:
	text "Red and Blue!"
	line "Both are POKéMON!"
	done
