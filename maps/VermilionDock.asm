VermilionDock_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_VERMILIONDOCK_SHIP
	scene_script DoNothingScript, SCENE_VERMILIONDOCK_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, .ShipCallback

INCLUDE "data/maps/yellow_warps/VermilionDock.asm"

	def_coord_events
	coord_event 14, 1, SCENE_VERMILIONDOCK_SHIP, .ShipLeavesScript

	def_bg_events

	def_object_events

; The S.S. Anne leaves once you walk off it with HM01: it sails right a
; block at a time (Yellow scrolls it smoothly and puffs smoke). Pikachu,
; left on the gangway, is put away until the next map.
.ShipLeavesScript:
	checkevent EVENT_GOT_HM01
	iffalse .stay
	readvar VAR_FACING
	ifnotequal UP, .stay ; walking off the gangway
	callasm DespawnFollowingPikachu
	playmusic MUSIC_SURF_KANTO ; till you leave, as in Yellow
	pause 60
	playsound SFX_BOAT
	FOR ship_col, 6, 14
		ship_at ship_col
	ENDR
	playsound SFX_BOAT
	waitsfx
	setevent EVENT_SS_ANNE_LEFT
	setscene SCENE_VERMILIONDOCK_NOOP
.stay
	end

.ShipCallback:
	checkevent EVENT_SS_ANNE_LEFT
	iffalsefwd .ship
	scall .ShipGone
.ship
	endcallback

.ShipGone: ; dock edge over the gangway, open water over the hull
	changeblock 10, 2, $01
	changeblock 12, 2, $01
	changeblock 14, 2, $01
	changeblock 16, 2, $01
	changeblock 10, 4, $0d
	changeblock 12, 4, $0d
	changeblock 14, 4, $0d
	changeblock 16, 4, $0d
	end
