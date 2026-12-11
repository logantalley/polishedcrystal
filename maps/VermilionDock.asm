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

; The S.S. Anne leaves once you walk off it with HM01: it sails left a
; block at a time (Yellow scrolls it smoothly and puffs smoke).
.ShipLeavesScript:
	checkevent EVENT_GOT_HM01
	iffalsefwd .stay
	readvar VAR_FACING
	ifnotequal UP, .stay ; walking off the gangway
	playmusic MUSIC_SURF_KANTO
	pause 60
	playsound SFX_BOAT
	ship_at 4
	ship_at 3
	ship_at 2
	ship_at 1
	scall .ShipGone
	changeblock 2, 2, $01
	changeblock 4, 2, $01
	changeblock 6, 2, $01
	changeblock 8, 2, $01
	changeblock 2, 4, $0d
	changeblock 4, 4, $0d
	changeblock 6, 4, $0d
	changeblock 8, 4, $0d
	refreshmap
	playsound SFX_BOAT
	waitsfx
	pause 60
	playmapmusic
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
