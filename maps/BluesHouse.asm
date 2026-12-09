BluesHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/BluesHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_DAISY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_BLUESHOUSE_DAISY_SITTING, 0
	object_event 6, 4, SPRITE_DAISY, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .DaisyWalkingText, -1 ; TEXT_BLUESHOUSE_DAISY_WALKING, 0
	object_event 3, 3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .TownMapText, -1 ; TEXT_BLUESHOUSE_TOWN_MAP, 0

.Todo:
	text "TODO"
	done

.DaisyWalkingText:
	text "Spending time"
	line "with your POKéMON"
	cont "makes them more"
	cont "friendly to you."
	done

.TownMapText:
	text "It's a big map!"
	line "This is useful!"
	done
