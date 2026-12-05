CinnabarIsland_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CinnabarIslandFlyPoint

	def_warp_events
	warp_event  6,  3, POKEMON_MANSION_1F, 2
	warp_event 18,  3, CINNABAR_GYM, 1
	warp_event  6,  9, CINNABAR_LAB, 1
	warp_event 11, 11, CINNABAR_POKECENTER, 1
	warp_event 15, 11, CINNABAR_MART, 1

	def_coord_events
	coord_event 18,  4, SCENE_ALWAYS, CinnabarIslandGymDoorScript

	def_bg_events
	bg_event  9,  5, BGEVENT_JUMPTEXT, CinnabarIslandSignText
	bg_event 16, 11, BGEVENT_JUMPSTD, martsign
	bg_event 12, 11, BGEVENT_JUMPSTD, pokecentersign
	bg_event  9, 11, BGEVENT_JUMPTEXT, CinnabarIslandPokemonLabSignText
	bg_event 13,  3, BGEVENT_JUMPTEXT, CinnabarIslandGymSignText

	def_object_events
	object_event 12,  5, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarIslandGirlText, -1
	object_event 14,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarIslandGamblerText, -1

	object_const_def
	const CINNABARISLAND_GIRL
	const CINNABARISLAND_GAMBLER

CinnabarIslandFlyPoint:
	setflag ENGINE_FLYPOINT_CINNABAR
	clearevent EVENT_MANSION_SWITCH_ON
	clearevent EVENT_LAB_STILL_REVIVING_FOSSIL
	endcallback

CinnabarIslandGirlText:
	text "Cinnabar Gym's"
	line "Blaine is an odd"
	cont "man who has lived"
	cont "here for decades."
	done

CinnabarIslandGamblerText:
	text "Scientists conduct"
	line "experiments in"
	cont "the burned-out"
	cont "building."
	done

CinnabarIslandSignText:
	text "Cinnabar Island"
	line "The Fiery Town of"
	cont "Burning Desire"
	done

CinnabarIslandPokemonLabSignText:
	text "#mon Lab"
	done

CinnabarIslandGymSignText:
	text "Cinnabar Island"
	line "#mon Gym"
	cont "Leader: Blaine"

	para "The Hot-Headed"
	line "Quiz Master!"
	done

CinnabarIslandDoorIsLockedText:
	text "The door is"
	line "locked..."
	done

CinnabarIslandGymDoorScript:
; Yellow: the Gym is locked until the player has the Secret Key
	checkkeyitem SECRET_KEY
	iftruefwd .open
	turnobject PLAYER, UP
	showtext CinnabarIslandDoorIsLockedText
	applyonemovement PLAYER, step_down
.open:
	end
