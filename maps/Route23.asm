Route23_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, Route23ResetVictoryRoadBouldersCallback

	def_warp_events
	warp_event  7, 139, ROUTE_22_GATE, 3
	warp_event  8, 139, ROUTE_22_GATE, 4
	warp_event  4, 31, VICTORY_ROAD_1F, 1
	warp_event 14, 31, VICTORY_ROAD_2F, 2

	def_coord_events
	coord_event  0, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event  1, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event  2, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event  3, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event  4, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event  5, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event  6, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event  7, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event  8, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event  9, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event 10, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event 11, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event 12, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event 13, 35, SCENE_ALWAYS, Route23EarthBadgeCheckScript
	coord_event  0, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event  1, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event  2, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event  3, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event  4, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event  5, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event  6, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event  7, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event  8, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event  9, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event 10, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event 11, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event 12, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event 13, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event 14, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event 15, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event 16, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event 17, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event 18, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event 19, 56, SCENE_ALWAYS, Route23VolcanoBadgeCheckScript
	coord_event  0, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event  1, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event  2, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event  3, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event  4, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event  5, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event  6, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event  7, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event  8, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event  9, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event 10, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event 11, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event 12, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event 13, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event 14, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event 15, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event 16, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event 17, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event 18, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event 19, 85, SCENE_ALWAYS, Route23MarshBadgeCheckScript
	coord_event  0, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event  1, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event  2, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event  3, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event  4, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event  5, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event  6, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event  7, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event  8, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event  9, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event 10, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event 11, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event 12, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event 13, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event 14, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event 15, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event 16, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event 17, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event 18, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event 19, 96, SCENE_ALWAYS, Route23SoulBadgeCheckScript
	coord_event  0, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event  1, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event  2, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event  3, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event  4, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event  5, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event  6, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event  7, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event  8, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event  9, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event 10, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event 11, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event 12, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event 13, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event 14, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event 15, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event 16, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event 17, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event 18, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event 19, 105, SCENE_ALWAYS, Route23RainbowBadgeCheckScript
	coord_event  0, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event  1, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event  2, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event  3, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event  4, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event  5, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event  6, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event  7, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event  8, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event  9, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event 10, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event 11, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event 12, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event 13, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event 14, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event 15, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event 16, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event 17, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event 18, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event 19, 119, SCENE_ALWAYS, Route23ThunderBadgeCheckScript
	coord_event  0, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event  1, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event  2, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event  3, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event  4, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event  5, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event  6, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event  7, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event  8, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event  9, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event 10, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event 11, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event 12, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event 13, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event 14, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event 15, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event 16, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event 17, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event 18, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript
	coord_event 19, 136, SCENE_ALWAYS, Route23CascadeBadgeCheckScript

	def_bg_events
	bg_event  3, 33, BGEVENT_JUMPTEXT, Route23VictoryRoadGateSignText
	bg_event  9, 44, BGEVENT_ITEM + FULL_RESTORE, EVENT_ROUTE_23_HIDDEN_FULL_RESTORE
	bg_event 19, 70, BGEVENT_ITEM + ULTRA_BALL, EVENT_ROUTE_23_HIDDEN_ULTRA_BALL
	bg_event  8, 90, BGEVENT_ITEM + MAX_ETHER, EVENT_ROUTE_23_HIDDEN_MAX_ETHER

	def_object_events
	object_event  4, 35, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route23Guard1Script, -1
	object_event 10, 56, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route23Guard2Script, -1
	object_event  8, 85, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route23Swimmer1Script, -1
	object_event 11, 96, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route23Swimmer2Script, -1
	object_event 12, 105, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route23Guard3Script, -1
	object_event  8, 119, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route23Guard4Script, -1
	object_event  8, 136, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route23Guard5Script, -1

	object_const_def
	const ROUTE23_GUARD1
	const ROUTE23_GUARD2
	const ROUTE23_SWIMMER1
	const ROUTE23_SWIMMER2
	const ROUTE23_GUARD3
	const ROUTE23_GUARD4
	const ROUTE23_GUARD5

Route23ResetVictoryRoadBouldersCallback:
; Yellow's Route23SetVictoryRoadBoulders
	clearevent EVENT_VICTORY_ROAD_2_BOULDER_ON_SWITCH1
	clearevent EVENT_VICTORY_ROAD_2_BOULDER_ON_SWITCH2
	clearevent EVENT_VICTORY_ROAD_3_BOULDER_ON_SWITCH1
	clearevent EVENT_VICTORY_ROAD_3_BOULDER_ON_SWITCH2
	clearevent EVENT_TOGGLE_VICTORY_ROAD_3F_BOULDER
	setevent EVENT_TOGGLE_VICTORY_ROAD_2F_BOULDER
	endcallback

Route23Guard1Script:
	faceplayer
	sjumpfwd Route23EarthBadgeCheckScript.check

Route23EarthBadgeCheckScript:
; Yellow's Route23DefaultScript: stepping on row 35 until the check is passed
	checkevent EVENT_PASSED_EARTHBADGE_CHECK
	iftruefwd .done
.check:
	getstring .BadgeName, STRING_BUFFER_3
	checkflag ENGINE_EARTHBADGE
	iftruefwd .have
	sjumpfwd Route23NoBadgeScript

.have:
	setevent EVENT_PASSED_EARTHBADGE_CHECK
	sjumpfwd Route23HaveBadgeScript

.done:
	end

.BadgeName:
	db "Earthbadge@"

Route23Guard2Script:
	faceplayer
	sjumpfwd Route23VolcanoBadgeCheckScript.check

Route23VolcanoBadgeCheckScript:
; Yellow's Route23DefaultScript: stepping on row 56 until the check is passed
	checkevent EVENT_PASSED_VOLCANOBADGE_CHECK
	iftruefwd .done
.check:
	getstring .BadgeName, STRING_BUFFER_3
	checkflag ENGINE_VOLCANOBADGE
	iftruefwd .have
	sjumpfwd Route23NoBadgeScript

.have:
	setevent EVENT_PASSED_VOLCANOBADGE_CHECK
	sjumpfwd Route23HaveBadgeScript

.done:
	end

.BadgeName:
	db "Volcanobadge@"

Route23Swimmer1Script:
	faceplayer
	sjumpfwd Route23MarshBadgeCheckScript.check

Route23MarshBadgeCheckScript:
; Yellow's Route23DefaultScript: stepping on row 85 until the check is passed
	checkevent EVENT_PASSED_MARSHBADGE_CHECK
	iftruefwd .done
.check:
	getstring .BadgeName, STRING_BUFFER_3
	checkflag ENGINE_MARSHBADGE
	iftruefwd .have
	sjumpfwd Route23NoBadgeScript

.have:
	setevent EVENT_PASSED_MARSHBADGE_CHECK
	sjumpfwd Route23HaveBadgeScript

.done:
	end

.BadgeName:
	db "Marshbadge@"

Route23Swimmer2Script:
	faceplayer
	sjumpfwd Route23SoulBadgeCheckScript.check

Route23SoulBadgeCheckScript:
; Yellow's Route23DefaultScript: stepping on row 96 until the check is passed
	checkevent EVENT_PASSED_SOULBADGE_CHECK
	iftruefwd .done
.check:
	getstring .BadgeName, STRING_BUFFER_3
	checkflag ENGINE_SOULBADGE
	iftruefwd .have
	sjumpfwd Route23NoBadgeScript

.have:
	setevent EVENT_PASSED_SOULBADGE_CHECK
	sjumpfwd Route23HaveBadgeScript

.done:
	end

.BadgeName:
	db "Soulbadge@"

Route23Guard3Script:
	faceplayer
	sjumpfwd Route23RainbowBadgeCheckScript.check

Route23RainbowBadgeCheckScript:
; Yellow's Route23DefaultScript: stepping on row 105 until the check is passed
	checkevent EVENT_PASSED_RAINBOWBADGE_CHECK
	iftruefwd .done
.check:
	getstring .BadgeName, STRING_BUFFER_3
	checkflag ENGINE_RAINBOWBADGE
	iftruefwd .have
	sjumpfwd Route23NoBadgeScript

.have:
	setevent EVENT_PASSED_RAINBOWBADGE_CHECK
	sjumpfwd Route23HaveBadgeScript

.done:
	end

.BadgeName:
	db "Rainbowbadge@"

Route23Guard4Script:
	faceplayer
	sjumpfwd Route23ThunderBadgeCheckScript.check

Route23ThunderBadgeCheckScript:
; Yellow's Route23DefaultScript: stepping on row 119 until the check is passed
	checkevent EVENT_PASSED_THUNDERBADGE_CHECK
	iftruefwd .done
.check:
	getstring .BadgeName, STRING_BUFFER_3
	checkflag ENGINE_THUNDERBADGE
	iftruefwd .have
	sjumpfwd Route23NoBadgeScript

.have:
	setevent EVENT_PASSED_THUNDERBADGE_CHECK
	sjumpfwd Route23HaveBadgeScript

.done:
	end

.BadgeName:
	db "Thunderbadge@"

Route23Guard5Script:
	faceplayer
	sjumpfwd Route23CascadeBadgeCheckScript.check

Route23CascadeBadgeCheckScript:
; Yellow's Route23DefaultScript: stepping on row 136 until the check is passed
	checkevent EVENT_PASSED_CASCADEBADGE_CHECK
	iftruefwd .done
.check:
	getstring .BadgeName, STRING_BUFFER_3
	checkflag ENGINE_CASCADEBADGE
	iftruefwd .have
	sjumpfwd Route23NoBadgeScript

.have:
	setevent EVENT_PASSED_CASCADEBADGE_CHECK
	sjumpfwd Route23HaveBadgeScript

.done:
	end

.BadgeName:
	db "Cascadebadge@"

Route23NoBadgeScript:
	opentext
	writetext Route23YouDontHaveTheBadgeYetText
	playsound SFX_WRONG
	waitsfx
	waitbutton
	closetext
	applyonemovement PLAYER, step_down
	end

Route23HaveBadgeScript:
	opentext
	writetext Route23OhThatIsTheBadgeText
	playsound SFX_ITEM
	waitsfx
	writetext Route23GoRightAheadText
	waitbutton
	closetext
	end

Route23VictoryRoadGateSignText:
	text "Victory Road Gate"
	line "- #mon League"
	done

Route23YouDontHaveTheBadgeYetText:
	text "You can pass here"
	line "only if you have"
	cont "the @"
	text_ram wStringBuffer3
	text "!"

	para "You don't have the"
	line "@"
	text_ram wStringBuffer3
	text " yet!"

	para "You have to have"
	line "it to get to"
	cont "#mon League!@"
	text_end

Route23OhThatIsTheBadgeText:
	text "You can pass here"
	line "only if you have"
	cont "the @"
	text_ram wStringBuffer3
	text "!"

	para "Oh! That is the"
	line "@"
	text_ram wStringBuffer3
	text "!@"
	text_end

Route23GoRightAheadText:
	text ""

	para "OK then! Please,"
	line "go right ahead!"
	done
