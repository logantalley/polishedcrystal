CopycatsHouse2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CopycatsHouse2F.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  5, BGEVENT_JUMPTEXT, .SnesText ; TEXT_COPYCATSHOUSE2F_SNES
	bg_event  0,  1, BGEVENT_JUMPTEXT, .Todo ; TEXT_COPYCATSHOUSE2F_PC

	def_object_events
	object_event 4, 3, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_COPYCATSHOUSE2F_COPYCAT
	pokemon_event 4, 6, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .DoduoText, -1 ; TEXT_COPYCATSHOUSE2F_DODUO
	pokemon_event 5, 1, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .MonsterText, -1 ; TEXT_COPYCATSHOUSE2F_MONSTER
	pokemon_event 2, 0, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .BirdText, -1 ; TEXT_COPYCATSHOUSE2F_BIRD
	object_event 1, 6, SPRITE_CLEFAIRY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .FairyText, -1 ; TEXT_COPYCATSHOUSE2F_FAIRY

.Todo:
	text "TODO"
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
