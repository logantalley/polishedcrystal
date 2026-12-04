SeafoamIslandsB2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_CMDQUEUE, SeafoamIslandsB2FSetUpStoneTable

	def_warp_events
	warp_event  5,  3, SEAFOAM_ISLANDS_B1F, 1
	warp_event  5, 13, SEAFOAM_ISLANDS_B3F, 1
	warp_event 13,  7, SEAFOAM_ISLANDS_B1F, 3
	warp_event 19, 15, SEAFOAM_ISLANDS_B1F, 4
	warp_event 25,  3, SEAFOAM_ISLANDS_B3F, 4
	warp_event 25, 11, SEAFOAM_ISLANDS_B1F, 6
	warp_event 25, 14, SEAFOAM_ISLANDS_B3F, 5
	warp_event 19,  7, SEAFOAM_ISLANDS_B1F, 10 ; landing from the hole above
	warp_event 22,  7, SEAFOAM_ISLANDS_B1F, 11 ; landing from the hole above
	warp_event 19,  6, SEAFOAM_ISLANDS_B3F, 8 ; hole
	warp_event 22,  6, SEAFOAM_ISLANDS_B3F, 9 ; hole

	def_coord_events

	def_bg_events
	bg_event 15, 15, BGEVENT_ITEM + NUGGET, EVENT_SEAFOAM_ISLANDS_B2F_HIDDEN_NUGGET

	def_object_events
	strengthboulder_event 18,  6, EVENT_TOGGLE_SEAFOAM_ISLANDS_B2F_BOULDER_1
	strengthboulder_event 23,  6, EVENT_TOGGLE_SEAFOAM_ISLANDS_B2F_BOULDER_2

	object_const_def
	const SEAFOAMISLANDSB2F_BOULDER1
	const SEAFOAMISLANDSB2F_BOULDER2


SeafoamIslandsB2FSetUpStoneTable:
	usestonetable .StoneTable
	endcallback

.StoneTable:
	stonetable 10, SEAFOAMISLANDSB2F_BOULDER1, .Hole1Boulder1
	stonetable 10, SEAFOAMISLANDSB2F_BOULDER2, .Hole1Boulder2
	stonetable 11, SEAFOAMISLANDSB2F_BOULDER1, .Hole2Boulder1
	stonetable 11, SEAFOAMISLANDSB2F_BOULDER2, .Hole2Boulder2
	db -1

.Hole1Boulder1:
	disappear SEAFOAMISLANDSB2F_BOULDER1
	sjumpfwd .Hole1

.Hole1Boulder2:
	disappear SEAFOAMISLANDSB2F_BOULDER2
.Hole1:
	setevent EVENT_SEAFOAM3_BOULDER1_DOWN_HOLE
	clearevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_3
	sjumpfwd .Fell

.Hole2Boulder1:
	disappear SEAFOAMISLANDSB2F_BOULDER1
	sjumpfwd .Hole2

.Hole2Boulder2:
	disappear SEAFOAMISLANDSB2F_BOULDER2
.Hole2:
	setevent EVENT_SEAFOAM3_BOULDER2_DOWN_HOLE
	clearevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_4
	sjumpfwd .Fell

.Fell:
	pause 30
	playsound SFX_STRENGTH
	earthquake 80
	end

