CopycatsHouse2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CopycatsHouse2F.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  5, BGEVENT_JUMPTEXT, .SnesText ; TEXT_COPYCATSHOUSE2F_SNES
	bg_event  0,  1, BGEVENT_UP, .PCScript ; TEXT_COPYCATSHOUSE2F_PC
	bg_event  1,  1, BGEVENT_ITEM + NUGGET, EVENT_COPYCATS_HOUSE_2F_HIDDEN_NUGGET ; HiddenItems

	def_object_events
	object_event 4, 3, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, .CopycatScript, -1 ; TEXT_COPYCATSHOUSE2F_COPYCAT
	pokemon_event 4, 6, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .DoduoText, -1 ; TEXT_COPYCATSHOUSE2F_DODUO
	pokemon_event 5, 1, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .MonsterText, -1 ; TEXT_COPYCATSHOUSE2F_MONSTER
	pokemon_event 2, 0, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .BirdText, -1 ; TEXT_COPYCATSHOUSE2F_BIRD
	object_event 1, 6, SPRITE_CLEFAIRY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .FairyText, -1 ; TEXT_COPYCATSHOUSE2F_FAIRY

.PCScript: ; Yellow's "Huh? Can't see!" from other sides is dropped
	jumpthistext

	text "..."

	para "My Secrets!"

	para "Skill: Mimicry!"
	line "Hobby: Collecting"
	cont "dolls!"
	cont "Favorite POKéMON:"
	cont "CLEFAIRY!"
	done

; Yellow's TM31 Mimic is PC's Attract (import_items.TMS); her lines keep Mimic.
.CopycatScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM31
	iftrue_jumpopenedtext .ThanksText
	writetext .MimicText
	checkitem POKE_DOLL
	iftruefwd .Doll
	waitendtext

.Doll:
	promptbutton
	writetext .DollText
	promptbutton
	verbosegivetmhm TM_ATTRACT
	takeitem POKE_DOLL
	setevent EVENT_GOT_TM31
	jumpthisopenedtext

	text "TM31 contains my"
	line "favorite, MIMIC!"

	para "Use it on a good"
	line "POKéMON!"
	done

.MimicText:
	text "<PLAYER>: Hi! Do"
	line "you like POKéMON?"

	para "<PLAYER>: Uh no, I"
	line "just asked you."

	para "<PLAYER>: Huh?"
	line "You're strange!"

	para "COPYCAT: Hmm?"
	line "Quit mimicking?"

	para "But, that's my"
	line "favorite hobby!"
	done

.DollText:
	text "Oh wow!"
	line "A POKé DOLL!"

	para "For me?"
	line "Thank you!"

	para "You can have"
	line "this, then!"
	done

.ThanksText:
	text "<PLAYER>: Hi!"
	line "Thanks for TM31!"

	para "<PLAYER>: Pardon?"

	para "<PLAYER>: Is it"
	line "that fun to mimic"
	cont "my every move?"

	para "COPYCAT: You bet!"
	line "It's a scream!"
	done

.DoduoText:
	text "DODUO: Giiih!"
	para "MIRROR MIRROR ON"
	line "THE WALL, WHO IS"
	cont "THE FAIREST ONE"
	cont "OF ALL?"
	done

.MonsterText:
	text "This is a rare"
	line "POKéMON! Huh?"
	cont "It's only a doll!"
	done

.BirdText:
	text "This is a rare"
	line "POKéMON! Huh?"
	cont "It's only a doll!"
	done

.FairyText:
	text "This is a rare"
	line "POKéMON! Huh?"
	cont "It's only a doll!"
	done

.SnesText:
	text "A game with MARIO"
	line "wearing a bucket"
	cont "on his head!"
	done
