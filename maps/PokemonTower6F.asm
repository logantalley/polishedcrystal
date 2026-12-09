PokemonTower6F_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_POKEMONTOWER6F_MAROWAK
	scene_script DoNothingScript, SCENE_POKEMONTOWER6F_NOOP

	def_callbacks

INCLUDE "data/maps/yellow_warps/PokemonTower6F.asm"

	def_coord_events
	coord_event 10, 16, SCENE_POKEMONTOWER6F_MAROWAK, .MarowakScript

	def_bg_events

	def_object_events
	object_event 12, 10, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .Channeler1Trainer, -1 ; TEXT_POKEMONTOWER6F_CHANNELER1, OPP_CHANNELER, 19
	object_event 9, 5, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .Channeler2Trainer, -1 ; TEXT_POKEMONTOWER6F_CHANNELER2, OPP_CHANNELER, 20
	object_event 16, 5, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .Channeler3Trainer, -1 ; TEXT_POKEMONTOWER6F_CHANNELER3, OPP_CHANNELER, 21
	itemball_event 6, 8, RARE_CANDY, 1, EVENT_HIDE_POKEMON_TOWER_6F_ITEM_1 ; TEXT_POKEMONTOWER6F_RARE_CANDY
	itemball_event 14, 14, X_ACCURACY, 1, EVENT_HIDE_POKEMON_TOWER_6F_ITEM_2 ; TEXT_POKEMONTOWER6F_X_ACCURACY

.MarowakScript: ; Cubone's mother: a ghost the Silph Scope reveals (and can't be caught)
	showtext .BeGoneText
	loadvar VAR_BATTLETYPE, BATTLETYPE_GHOST
	loadwildmon MAROWAK, 30
	startbattle
	reloadmapafterbattle
	readvar VAR_BATTLERESULT
	iffalsefwd .Calmed ; WIN
	applyonemovement PLAYER, step_right
	end
.Calmed:
	setevent EVENT_BEAT_GHOST_MAROWAK
	setscene SCENE_POKEMONTOWER6F_NOOP
	opentext
	writetext .GhostWasCubonesMotherText
	cry MAROWAK
	waitsfx
	pause 30
	writetext .SoulWasCalmedText
	waitendtext

.BeGoneText:
	text "Be gone..."
	line "Intruders..."
	done

.GhostWasCubonesMotherText:
	text "The GHOST was the"
	line "restless soul of"
	cont "CUBONE's mother!"
	done

.SoulWasCalmedText:
	text "The mother's soul"
	line "was calmed."

	para "It departed to"
	line "the afterlife!"
	done

.Channeler1SeenText:
	text "Give...me..."
	line "blood..."
	done

.Channeler1BeatenText:
	text "Groan!"
	done

.Channeler1Trainer:
	generictrainer MEDIUM, 19, EVENT_BEAT_POKEMONTOWER_6_TRAINER_0, .Channeler1SeenText, .Channeler1BeatenText
	text "I feel anemic and"
	line "weak..."
	done

.Channeler2SeenText:
	text "Urff... Kwaah!"
	done

.Channeler2BeatenText:
	text "Some-"
	line "thing fell out!"
	done

.Channeler2Trainer:
	generictrainer MEDIUM, 20, EVENT_BEAT_POKEMONTOWER_6_TRAINER_1, .Channeler2SeenText, .Channeler2BeatenText
	text "Hair didn't fall"
	line "out! It was an"
	cont "evil spirit!"
	done

.Channeler3SeenText:
	text "Ke..ke...ke..."
	line "ke..ke...ke!!"
	done

.Channeler3BeatenText:
	text "Keee!"
	done

.Channeler3Trainer:
	generictrainer MEDIUM, 21, EVENT_BEAT_POKEMONTOWER_6_TRAINER_2, .Channeler3SeenText, .Channeler3BeatenText
	text "What's going on"
	line "here?"
	done
