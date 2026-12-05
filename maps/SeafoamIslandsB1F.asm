SeafoamIslandsB1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_CMDQUEUE, SeafoamIslandsB1FSetUpStoneTable

	def_warp_events
	warp_event  4,  2, SEAFOAM_ISLANDS_B2F, 1
	warp_event  7,  5, SEAFOAM_ISLANDS_1F, 5
	warp_event 13,  7, SEAFOAM_ISLANDS_B2F, 3
	warp_event 19, 15, SEAFOAM_ISLANDS_B2F, 4
	warp_event 23, 15, SEAFOAM_ISLANDS_1F, 7
	warp_event 25, 11, SEAFOAM_ISLANDS_B2F, 6
	warp_event 25,  3, SEAFOAM_ISLANDS_1F, 6
	warp_event 18,  7, SEAFOAM_ISLANDS_1F, 8 ; landing from the hole above
	warp_event 23,  7, SEAFOAM_ISLANDS_1F, 9 ; landing from the hole above
	warp_event 18,  6, SEAFOAM_ISLANDS_B2F, 8 ; hole
	warp_event 23,  6, SEAFOAM_ISLANDS_B2F, 9 ; hole

	def_coord_events

	def_bg_events

	def_object_events
	strengthboulder_event 17,  6, EVENT_TOGGLE_SEAFOAM_ISLANDS_B1F_BOULDER_1
	strengthboulder_event 22,  6, EVENT_TOGGLE_SEAFOAM_ISLANDS_B1F_BOULDER_2

	object_const_def
	const SEAFOAMISLANDSB1F_BOULDER1
	const SEAFOAMISLANDSB1F_BOULDER2


SeafoamIslandsB1FSetUpStoneTable:
	usestonetable .StoneTable
	endcallback

.StoneTable:
	stonetable 10, SEAFOAMISLANDSB1F_BOULDER1, .Hole1Boulder1
	stonetable 10, SEAFOAMISLANDSB1F_BOULDER2, .Hole1Boulder2
	stonetable 11, SEAFOAMISLANDSB1F_BOULDER1, .Hole2Boulder1
	stonetable 11, SEAFOAMISLANDSB1F_BOULDER2, .Hole2Boulder2
	db -1

.Hole1Boulder1:
	disappear SEAFOAMISLANDSB1F_BOULDER1
	sjumpfwd .Hole1

.Hole1Boulder2:
	disappear SEAFOAMISLANDSB1F_BOULDER2
.Hole1:
	setevent EVENT_SEAFOAM2_BOULDER1_DOWN_HOLE
	clearevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B2F_BOULDER_1
	sjumpfwd .Fell

.Hole2Boulder1:
	disappear SEAFOAMISLANDSB1F_BOULDER1
	sjumpfwd .Hole2

.Hole2Boulder2:
	disappear SEAFOAMISLANDSB1F_BOULDER2
.Hole2:
	setevent EVENT_SEAFOAM2_BOULDER2_DOWN_HOLE
	clearevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B2F_BOULDER_2
	sjumpfwd .Fell

.Fell:
	pause 30
	playsound SFX_STRENGTH
	earthquake 80
	end

