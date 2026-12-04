PalletTown_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PalletTownFlyPoint

	def_warp_events
	warp_event  5,  5, REDS_HOUSE_1F, 1
	warp_event 13,  5, BLUES_HOUSE, 1
	warp_event 12, 11, OAKS_LAB, 2

	def_coord_events
	coord_event 10,  0, SCENE_PALLETTOWN_OAK_STOPS_PLAYER, PalletTownOakStopsPlayerLeftScript
	coord_event 11,  0, SCENE_PALLETTOWN_OAK_STOPS_PLAYER, PalletTownOakStopsPlayerRightScript

	def_bg_events
	bg_event 13, 13, BGEVENT_JUMPTEXT, PalletTownOaksLabSignText
	bg_event  7,  9, BGEVENT_JUMPTEXT, PalletTownSignText
	bg_event  3,  5, BGEVENT_JUMPTEXT, PalletTownPlayersHouseSignText
	bg_event 11,  5, BGEVENT_JUMPTEXT, PalletTownRivalsHouseSignText

	def_object_events
	object_event 10,  4, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PalletTownOakWhewText, EVENT_TOGGLE_PALLET_TOWN_OAK
	object_event  3,  8, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PalletTownGirlText, -1
	object_event 11, 14, SPRITE_FISHER, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PalletTownFisherText, -1

	object_const_def
	const PALLETTOWN_OAK
	const PALLETTOWN_GIRL
	const PALLETTOWN_FISHER

PalletTownFlyPoint:
	setflag ENGINE_FLYPOINT_PALLET
	; Yellow: Oak rates your Pokédex once you come back with his Poké Balls
	checkevent EVENT_GOT_POKEBALLS_FROM_OAK
	iffalsefwd .done
	setevent EVENT_PALLET_AFTER_GETTING_POKEBALLS
	setevent EVENT_PALLET_AFTER_GETTING_POKEBALLS_2
.done
	; Yellow PalletTownDaisyScript: once you have the Town Map, Daisy gets up
	checkevent EVENT_DAISY_WALKING
	iftruefwd .daisy_done
	checkevent EVENT_GOT_TOWN_MAP
	iffalsefwd .daisy_done
	setevent EVENT_DAISY_WALKING
	setevent EVENT_TOGGLE_DAISY_SITTING
	clearevent EVENT_TOGGLE_DAISY_WALKING
.daisy_done
	endcallback

PalletTownOakStopsPlayerRightScript:
	setevent EVENT_PLAYER_AT_RIGHT_EXIT_TO_PALLET_TOWN
	sjumpfwd PalletTownOakStopsPlayerScript

PalletTownOakStopsPlayerLeftScript:
	clearevent EVENT_PLAYER_AT_RIGHT_EXIT_TO_PALLET_TOWN
PalletTownOakStopsPlayerScript:
	playmusic MUSIC_PROF_OAK
	setevent EVENT_OAK_APPEARED_IN_PALLET
	turnobject PLAYER, UP
	showtext PalletTownOakHeyWaitDontGoOutText
	showemote EMOTE_SHOCK, PLAYER, 15
	turnobject PLAYER, DOWN
	appear PALLETTOWN_OAK
	checkevent EVENT_PLAYER_AT_RIGHT_EXIT_TO_PALLET_TOWN
	iftruefwd .oak_walks_right
	applymovement PALLETTOWN_OAK, PalletTownOakWalksUpLeftMovement
	sjumpfwd .oak_arrived
.oak_walks_right
	applymovement PALLETTOWN_OAK, PalletTownOakWalksUpRightMovement
.oak_arrived
	showtext PalletTownOakThatWasCloseText
	; Oak turns to the grass beside you, where a wild Pikachu is hiding
	checkevent EVENT_PLAYER_AT_RIGHT_EXIT_TO_PALLET_TOWN
	iftruefwd .face_left
	turnobject PALLETTOWN_OAK, RIGHT
	sjumpfwd .pikachu
.face_left
	turnobject PALLETTOWN_OAK, LEFT
.pikachu
	; Yellow's BATTLE_TYPE_PIKACHU (Oak catches the wild Pikachu) as a cutscene
	pause 15
	pokepic PIKACHU
	cry PIKACHU
	waitsfx
	pause 30
	closepokepic
	showtext PalletTownWildPikachuAppearedText
	opentext
	writetext PalletTownOakUsedPokeBallText
	playsound SFX_THROW_BALL
	waitsfx
	playsound SFX_BALL_POOF
	waitsfx
	writetext PalletTownPikachuWasCaughtText
	playsound SFX_CAUGHT_MON
	waitsfx
	waitbutton
	closetext
	showtext PalletTownOakWhewText
	turnobject PALLETTOWN_OAK, UP
	showtext PalletTownOakComeWithMe
	playmusic MUSIC_MUSEUM_GUY_RBY
	checkevent EVENT_PLAYER_AT_RIGHT_EXIT_TO_PALLET_TOWN
	iffalsefwd .walk_to_lab
	applyonemovement PALLETTOWN_OAK, step_left
	applyonemovement PLAYER, step_left
.walk_to_lab
	follow PALLETTOWN_OAK, PLAYER
	applymovement PALLETTOWN_OAK, PalletTownOakWalksToLabMovement
	stopfollow
	disappear PALLETTOWN_OAK
	setscene SCENE_PALLETTOWN_NOOP
	setmapscene OAKS_LAB, SCENE_OAKSLAB_OAK_ENTERS
	playsound SFX_ENTER_DOOR
	warpfacing UP, OAKS_LAB, 5, 11
	end

PalletTownOakWalksUpLeftMovement:
	step_up
	step_up
	step_up
	step_end

PalletTownOakWalksUpRightMovement:
	step_up
	step_up
	step_right
	step_up
	step_end

PalletTownOakWalksToLabMovement:
	step_down
	step_down
	step_down
	step_down
	step_down
	step_down
	step_left
	step_down
	step_down
	step_down
	step_down
	step_down
	step_right
	step_right
	step_right
	step_up
	step_end

PalletTownOakHeyWaitDontGoOutText:
	text "Oak: Hey! Wait!"
	line "Don't go out!"
	done

PalletTownWildPikachuAppearedText:
	text "Wild Pikachu"
	line "appeared!"
	done

PalletTownOakUsedPokeBallText:
	text "Oak used"
	line "# Ball!"
	done

PalletTownPikachuWasCaughtText:
	text "All right!"
	line "Pikachu was"
	cont "caught!"
	done

PalletTownGirlText:
	text "I'm raising"
	line "#mon too!"

	para "When they get"
	line "strong, they can"
	cont "protect me!"
	done

PalletTownFisherText:
	text "Technology is"
	line "incredible!"

	para "You can now store"
	line "and recall items"
	cont "and #mon as"
	cont "data via PC!"
	done

PalletTownOaksLabSignText:
	text "Oak #mon"
	line "Research Lab"
	done

PalletTownSignText:
	text "Pallet Town"
	line "Shades of your"
	cont "journey await!"
	done

PalletTownPlayersHouseSignText:
	text "<PLAYER>'s house "
	done

PalletTownRivalsHouseSignText:
	text "<RIVAL>'s house "
	done

PalletTownOakThatWasCloseText:
	text "Oak: That was"
	line "close!"

	para "Wild #mon live"
	line "in tall grass!"
	done

PalletTownOakWhewText:
	text "Oak: Whew..."
	done

PalletTownOakComeWithMe:
	text "Oak: A #mon can"
	line "appear anytime in"
	cont "tall grass."

	para "You need your own"
	line "#mon for your"
	cont "protection."
	cont "I know!"

	para "Here, come with"
	line "me!"
	done
