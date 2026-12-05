HallOfFame_MapScriptHeader:
	def_scene_scripts
	scene_script HallOfFameEnterScene, SCENE_HALLOFFAME_DEFAULT
	scene_const SCENE_HALLOFFAME_NOOP

	def_callbacks

	def_warp_events
	warp_event  4,  7, CHAMPIONS_ROOM, 3
	warp_event  5,  7, CHAMPIONS_ROOM, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, HallOfFameOakText, -1

	object_const_def
	const HALLOFFAME_OAK

HallOfFameEnterScene:
	sdefer .Script
	end

.Script:
	applymovement PLAYER, .EntryMovement
	turnobject HALLOFFAME_OAK, LEFT
	turnobject PLAYER, RIGHT
	showtext HallOfFameOakText
	; Yellow: the guard in front of Cerulean Cave leaves
	setevent EVENT_TOGGLE_CERULEAN_CAVE_GUY
	setevent EVENT_BEAT_ELITE_FOUR
	; Yellow's HallOfFameResetEventsAndSaveScript: reset the League
	farscall IndigoPlateauResetLeagueScript
	clearevent EVENT_BEAT_CHAMPION_RIVAL
	setmapscene CHAMPIONS_ROOM, SCENE_CHAMPIONSROOM_PLAYER_ENTERS
	; Yellow: wLastBlackoutMap = PALLET_TOWN; continuing puts the player
	; in Pallet Town (SpawnAfterE4)
	blackoutmod PALLET_TOWN
	halloffame
	end

.EntryMovement:
	step_up
	step_up
	step_up
	step_up
	step_up
	step_end

HallOfFameOakText:
	text "Oak: Er-hem!"
	line "Congratulations,"
	cont "<PLAYER>!"

	para "This floor is the"
	line "#mon Hall Of"
	cont "Fame!"

	para "#mon League"
	line "champions are"
	cont "honored for their"
	cont "exploits here!"

	para "Their #mon are"
	line "also recorded in"
	cont "the Hall Of Fame!"

	para "<PLAYER>! You have"
	line "endeavored hard"
	cont "to become the new"
	cont "League champion!"

	para "Congratulations,"
	line "<PLAYER>, you and"
	cont "your #mon are"
	cont "Hall Of FAMERs!"
	done
