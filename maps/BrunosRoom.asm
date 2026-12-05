BrunosRoom_MapScriptHeader:
	def_scene_scripts
	scene_script BrunosRoomEntranceScene, SCENE_BRUNOSROOM_DEFAULT
	scene_const SCENE_BRUNOSROOM_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, BrunosRoomExitBlockCallback

	def_warp_events
	warp_event  4, 11, LORELEIS_ROOM, 3
	warp_event  5, 11, LORELEIS_ROOM, 4
	warp_event  4,  0, AGATHAS_ROOM, 1
	warp_event  5,  0, AGATHAS_ROOM, 2

	def_coord_events
	coord_event  4, 10, SCENE_ALWAYS, BrunosRoomDontRunAwayScript
	coord_event  5, 10, SCENE_ALWAYS, BrunosRoomDontRunAwayScript

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_BRUNO, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, BrunosRoomBrunoScript, -1

	object_const_def
	const BRUNOSROOM_BRUNO

BrunosRoomExitBlockCallback:
; Yellow's BrunoShowOrHideExitBlock: the exit opens once Bruno is beaten
	checkevent EVENT_BEAT_BRUNOS_ROOM_TRAINER_0
	iftruefwd .open
	changeblock 4, 0, $24
	endcallback

.open:
	changeblock 4, 0, $74
	endcallback

BrunosRoomEntranceScene:
	sdefer .Script
	end

.Script:
; walk six steps into the room (once per challenge)
	setscene SCENE_BRUNOSROOM_NOOP
	checkevent EVENT_AUTOWALKED_INTO_BRUNOS_ROOM
	iftruefwd .done
	setevent EVENT_AUTOWALKED_INTO_BRUNOS_ROOM
	applymovement PLAYER, EliteFourWalkIntoRoomMovement
.done:
	end

BrunosRoomDontRunAwayScript:
	showtext BrunosRoomBrunoDontRunAwayText
	applyonemovement PLAYER, step_up
	end

BrunosRoomBrunoScript:
	checkevent EVENT_BEAT_BRUNOS_ROOM_TRAINER_0
	iftrue_jumptextfaceplayer .AfterText
	showtextfaceplayer .SeenText
	winlosstext .BeatenText, 0
	setlasttalked BRUNOSROOM_BRUNO
	loadtrainer BRUNO, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BRUNOS_ROOM_TRAINER_0
	changeblock 4, 0, $74
	refreshmap
	jumptext .AfterText

.AfterText:
	text "My job is done!"
	line "Go face your next"
	cont "challenge!"
	done


.SeenText:
	text "I am Bruno of"
	line "the Elite Four!"

	para "Through rigorous"
	line "training, people"
	cont "and #mon can"
	cont "become stronger!"

	para "I've weight"
	line "trained with"
	cont "my #mon!"

	para "<PLAYER>!"

	para "We will grind you"
	line "down with our"
	cont "superior power!"

	para "Hoo hah!"
	done


.BeatenText:
	text "Why?"
	line "How could I lose?"
	done

BrunosRoomBrunoDontRunAwayText:
	text "Someone's voice:"
	line "Don't run away!"
	done
