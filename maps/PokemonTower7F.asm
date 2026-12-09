PokemonTower7F_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_POKEMONTOWER7F_JESSIE_JAMES
	scene_script DoNothingScript, SCENE_POKEMONTOWER7F_NOOP

	def_callbacks

INCLUDE "data/maps/yellow_warps/PokemonTower7F.asm"

	def_coord_events
	coord_event 10, 12, SCENE_POKEMONTOWER7F_JESSIE_JAMES, .JessieJamesLeftScript
	coord_event 11, 12, SCENE_POKEMONTOWER7F_JESSIE_JAMES, .JessieJamesRightScript

	def_bg_events

	def_object_events
	object_event 10, 8, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, DoNothingScript, EVENT_HIDE_POKEMON_TOWER_7F_JESSIE ; TEXT_POKEMONTOWER7F_JESSIE
	object_event 11, 8, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, DoNothingScript, EVENT_HIDE_POKEMON_TOWER_7F_JAMES ; TEXT_POKEMONTOWER7F_JAMES
	object_event 10, 3, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .MrFujiScript, EVENT_HIDE_POKEMON_TOWER_7F_MR_FUJI ; TEXT_POKEMONTOWER7F_MR_FUJI

	object_const_def
	const POKEMONTOWER7F_JESSIE
	const POKEMONTOWER7F_JAMES

.JessieJamesLeftScript: ; player at (10,12): Jessie above, James to the right
	jessie_james POKEMONTOWER7F_JESSIE, POKEMONTOWER7F_JAMES, EVENT_BEAT_POKEMONTOWER_7_JESSIE_JAMES, 44, down, 3, 4, DOWN, LEFT, .JessieJames, SCENE_POKEMONTOWER7F_NOOP

.JessieJamesRightScript: ; player at (11,12): Jessie to the left, James above
	jessie_james POKEMONTOWER7F_JESSIE, POKEMONTOWER7F_JAMES, EVENT_BEAT_POKEMONTOWER_7_JESSIE_JAMES, 44, down, 4, 3, RIGHT, DOWN, .JessieJames, SCENE_POKEMONTOWER7F_NOOP

.MrFujiScript:
	faceplayer
	showtext .MrFujiRescueText
	setevent EVENT_RESCUED_MR_FUJI
	setevent EVENT_RESCUED_MR_FUJI_2
	clearevent EVENT_HIDE_MR_FUJIS_HOUSE_MR_FUJI
	setevent EVENT_HIDE_SAFFRON_CITY_E
	clearevent EVENT_HIDE_SAFFRON_CITY_F
	setevent EVENT_HIDE_POKEMON_TOWER_7F_MR_FUJI
	warpfacing UP, MR_FUJIS_HOUSE, 3, 7
	end

.JessieJamesText1:
	text "Stop right there!"
	done

.JessieJamesText2:
	text "Grampa here wanted"
	line "to complain, so"
	cont "we're setting him"
	cont "straight."

	para "So render yourself"
	line "invisible, or"
	cont "prepare to fight!"
	done

.JessieJamesText3:
	text "You"
	line "will regret this!"
	done

.JessieJamesText4:
	text "Looks like TEAM"
	line "ROCKET's blasting"
	cont "off again!"
	done

.MrFujiRescueText:
	text "MR.FUJI: Heh? You"
	line "came to save me?"

	para "Thank you. But, I"
	line "came here of my"
	cont "own free will."

	para "I came to calm"
	line "the soul of"
	cont "CUBONE's mother."

	para "I think MAROWAK's"
	line "spirit has gone"
	cont "to the afterlife."

	para "I must thank you"
	line "for your kind"
	cont "concern!"

	para "Follow me to my"
	line "home, POKéMON"
	cont "HOUSE at the foot"
	cont "of this tower."
	done
