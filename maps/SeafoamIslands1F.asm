SeafoamIslands1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, SeafoamIslands1FEnterCallback
	callback MAPCALLBACK_CMDQUEUE, SeafoamIslands1FSetUpStoneTable

	def_warp_events
	warp_event  4, 17, ROUTE_20, 1
	warp_event  5, 17, ROUTE_20, 1
	warp_event 26, 17, ROUTE_20, 2
	warp_event 27, 17, ROUTE_20, 2
	warp_event  7,  5, SEAFOAM_ISLANDS_B1F, 2
	warp_event 25,  3, SEAFOAM_ISLANDS_B1F, 7
	warp_event 23, 15, SEAFOAM_ISLANDS_B1F, 5
	warp_event 17,  6, SEAFOAM_ISLANDS_B1F, 8 ; hole
	warp_event 24,  6, SEAFOAM_ISLANDS_B1F, 9 ; hole

	def_coord_events

	def_bg_events

	def_object_events
	strengthboulder_event 18, 10, EVENT_TOGGLE_SEAFOAM_ISLANDS_1F_BOULDER_1
	strengthboulder_event 26,  7, EVENT_TOGGLE_SEAFOAM_ISLANDS_1F_BOULDER_2

	object_const_def
	const SEAFOAMISLANDS1F_BOULDER1
	const SEAFOAMISLANDS1F_BOULDER2


SeafoamIslands1FSetUpStoneTable:
	usestonetable .StoneTable
	endcallback

.StoneTable:
	stonetable 8, SEAFOAMISLANDS1F_BOULDER1, .Hole1Boulder1
	stonetable 8, SEAFOAMISLANDS1F_BOULDER2, .Hole1Boulder2
	stonetable 9, SEAFOAMISLANDS1F_BOULDER1, .Hole2Boulder1
	stonetable 9, SEAFOAMISLANDS1F_BOULDER2, .Hole2Boulder2
	db -1

.Hole1Boulder1:
	disappear SEAFOAMISLANDS1F_BOULDER1
	sjumpfwd .Hole1

.Hole1Boulder2:
	disappear SEAFOAMISLANDS1F_BOULDER2
.Hole1:
	setevent EVENT_SEAFOAM1_BOULDER1_DOWN_HOLE
	clearevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B1F_BOULDER_1
	sjumpfwd .Fell

.Hole2Boulder1:
	disappear SEAFOAMISLANDS1F_BOULDER1
	sjumpfwd .Hole2

.Hole2Boulder2:
	disappear SEAFOAMISLANDS1F_BOULDER2
.Hole2:
	setevent EVENT_SEAFOAM1_BOULDER2_DOWN_HOLE
	clearevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B1F_BOULDER_2
	sjumpfwd .Fell

.Fell:
	pause 30
	playsound SFX_STRENGTH
	earthquake 80
	end

SeafoamIslands1FEnterCallback:
	setevent EVENT_IN_SEAFOAM_ISLANDS
	endcallback
