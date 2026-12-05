MrFujisHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, LAVENDER_TOWN, 3
	warp_event  3,  7, LAVENDER_TOWN, 3

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_JUMPSTD, magazinebookshelf
	bg_event  1,  1, BGEVENT_JUMPSTD, magazinebookshelf
	bg_event  7,  1, BGEVENT_JUMPSTD, magazinebookshelf

	def_object_events
	object_event  3,  5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MrFujisHouseSuperNerdScript, -1
	object_event  6,  3, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MrFujisHouseLittleGirlScript, -1
	pokemon_event  6,  4, PSYDUCK, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_YELLOW, MrFujisHousePsyduckText, -1
	pokemon_event  1,  3, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, MrFujisHouseNidorinoText, -1
	object_event  3,  1, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MrFujisHouseMrFujiScript, EVENT_TOGGLE_MR_FUJIS_HOUSE_MR_FUJI
	object_event  3,  3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, MrFujisHouseMrFujiPokedexText, -1

	object_const_def
	const MRFUJISHOUSE_SUPER_NERD
	const MRFUJISHOUSE_LITTLE_GIRL
	const MRFUJISHOUSE_PSYDUCK
	const MRFUJISHOUSE_NIDORINO
	const MRFUJISHOUSE_MR_FUJI
	const MRFUJISHOUSE_POKEDEX

MrFujisHouseSuperNerdScript:
	checkevent EVENT_RESCUED_MR_FUJI
	iftrue_jumptextfaceplayer MrFujisHouseSuperNerdMrFujiHadBeenPrayingText
	jumpthistextfaceplayer

MrFujisHouseSuperNerdMrFujiIsntHereText:
	text "That's odd, Mr.Fuji"
	line "isn't here."
	cont "Where'd he go?"
	done

MrFujisHouseLittleGirlScript:
	checkevent EVENT_RESCUED_MR_FUJI
	iftrue_jumptextfaceplayer MrFujisHouseLittleGirlPokemonAreNiceToHugText
	jumpthistextfaceplayer

MrFujisHouseLittleGirlThisIsMrFujisHouseText:
	text "This is really"
	line "Mr.Fuji's house."

	para "He's really kind!"

	para "He looks after"
	line "abandoned and"
	cont "orphaned #mon!"
	done

MrFujisHousePsyduckText:
	text "Psyduck: Gwappa!@"
	text_end

MrFujisHouseNidorinoText:
	text "Nidorino: Gaoo!@"
	text_end

MrFujisHouseMrFujiScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_POKE_FLUTE
	iftrue_jumpopenedtext MrFujisHouseMrFujiHasMyFluteHelpedYouText
	writetext MrFujisHouseMrFujiIThinkThisMayHelpYourQuestText
	verbosegivekeyitem POKE_FLUTE
	iffalse_jumpopenedtext MrFujisHouseMrFujiPokeFluteNoRoomText
	setevent EVENT_GOT_POKE_FLUTE
	jumpopenedtext MrFujisHouseMrFujiPokeFluteExplanationText

MrFujisHouseMrFujiIThinkThisMayHelpYourQuestText:
	text "Mr.Fuji: <PLAYER>."

	para "Your #Dex quest"
	line "may fail without"
	cont "love for your"
	cont "#mon."

	para "I think this may"
	line "help your quest."
	prompt

MrFujisHouseMrFujiPokedexText:
	text "#mon Monthly"
	line "Grand Prize"
	cont "Drawing!"

	para "The application"
	line "form is..."

	para "Gone! It's been"
	line "clipped out!"
	done

MrFujisHouseSuperNerdMrFujiHadBeenPrayingText:
	text "Mr.Fuji had been"
	line "praying alone for"
	cont "Cubone's mother."
	done

MrFujisHouseLittleGirlPokemonAreNiceToHugText:
	text "It's so warm!"
	line "#mon are so"
	cont "nice to hug!"
	done

MrFujisHouseMrFujiPokeFluteExplanationText:
	text "Upon hearing #"
	line "Flute, sleeping"
	cont "#mon will"
	cont "spring awake."

	para "It works on all"
	line "sleeping #mon."
	done

MrFujisHouseMrFujiPokeFluteNoRoomText:
	text "You must make"
	line "room for this!"
	done

MrFujisHouseMrFujiHasMyFluteHelpedYouText:
	text "Mr.Fuji: Has my"
	line "Flute helped you?"
	done
