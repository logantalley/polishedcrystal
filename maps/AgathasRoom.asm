AgathasRoom_MapScriptHeader:
	def_scene_scripts
	scene_script AgathasRoomEntranceScene, SCENE_AGATHASROOM_DEFAULT
	scene_const SCENE_AGATHASROOM_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, AgathasRoomExitBlockCallback

	def_warp_events
	warp_event  4, 11, BRUNOS_ROOM, 3
	warp_event  5, 11, BRUNOS_ROOM, 4
	warp_event  4,  0, LANCES_ROOM, 1
	warp_event  5,  0, LANCES_ROOM, 1

	def_coord_events
	coord_event  4, 10, SCENE_ALWAYS, AgathasRoomDontRunAwayScript
	coord_event  5, 10, SCENE_ALWAYS, AgathasRoomDontRunAwayScript

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_AGATHA, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, AgathasRoomAgathaScript, -1

	object_const_def
	const AGATHASROOM_AGATHA

AgathasRoomExitBlockCallback:
; Yellow's AgathaShowOrHideExitBlock: the exit opens once Agatha is beaten
	checkevent EVENT_BEAT_AGATHAS_ROOM_TRAINER_0
	iftruefwd .open
	changeblock 4, 0, $3b
	endcallback

.open:
	changeblock 4, 0, $6e
	endcallback

AgathasRoomEntranceScene:
	sdefer .Script
	end

.Script:
; walk six steps into the room (once per challenge)
	setscene SCENE_AGATHASROOM_NOOP
	checkevent EVENT_AUTOWALKED_INTO_AGATHAS_ROOM
	iftruefwd .done
	setevent EVENT_AUTOWALKED_INTO_AGATHAS_ROOM
	applymovement PLAYER, EliteFourWalkIntoRoomMovement
.done:
	end

AgathasRoomDontRunAwayScript:
	showtext AgathasRoomAgathaDontRunAwayText
	applyonemovement PLAYER, step_up
	end

AgathasRoomAgathaScript:
	checkevent EVENT_BEAT_AGATHAS_ROOM_TRAINER_0
	iftrue_jumptextfaceplayer .AfterText
	showtextfaceplayer .SeenText
	winlosstext .BeatenText, 0
	setlasttalked AGATHASROOM_AGATHA
	loadtrainer AGATHA, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_AGATHAS_ROOM_TRAINER_0
	; Yellow: beating Agatha arms the champion's room entrance
	setmapscene CHAMPIONS_ROOM, SCENE_CHAMPIONSROOM_PLAYER_ENTERS
	changeblock 4, 0, $6e
	refreshmap
	jumptext .AfterText

.AfterText:
	text "You win! I see"
	line "what the old duff"
	cont "sees in you now!"

	para "I have nothing"
	line "else to say! Run"
	cont "along now, child!"
	done


.SeenText:
	text "I am Agatha of"
	line "the Elite Four!"

	para "Oak's taken a lot"
	line "of interest in"
	cont "you, child!"

	para "That old duff was"
	line "once tough and"
	cont "handsome! That"
	cont "was decades ago!"

	para "Now he just wants"
	line "to fiddle with"
	cont "his #Dex! He's"
	cont "wrong! #mon"
	cont "are for fighting!"

	para "<PLAYER>! I'll show"
	line "you how a real"
	cont "trainer fights!"
	done


.BeatenText:
	text "Woo-hoo!"
	line "You're something"
	cont "special, child!"
	done

AgathasRoomAgathaDontRunAwayText:
	text "Someone's voice:"
	line "Don't run away!"
	done
