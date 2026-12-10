SeafoamIslandsB4F_MapScriptHeader:
	seafoam_scenes SEAFOAMB4F

INCLUDE "data/maps/yellow_warps/SeafoamIslandsB4F.asm"

	def_coord_events

	def_bg_events
	bg_event  9, 15, BGEVENT_JUMPTEXT, .BouldersSignText ; TEXT_SEAFOAMISLANDSB4F_BOULDERS_SIGN
	bg_event 23,  1, BGEVENT_JUMPTEXT, .DangerSignText ; TEXT_SEAFOAMISLANDSB4F_DANGER_SIGN
	bg_event 25, 17, BGEVENT_ITEM + ULTRA_BALL, EVENT_SEAFOAM_ISLANDS_B4F_HIDDEN_ULTRA_BALL ; HiddenItems

	def_object_events
	strengthboulder_event 4, 15, EVENT_HIDE_SEAFOAM_ISLANDS_B4F_BOULDER_1 ; TEXT_SEAFOAMISLANDSB4F_BOULDER1
	strengthboulder_event 5, 15, EVENT_HIDE_SEAFOAM_ISLANDS_B4F_BOULDER_2 ; TEXT_SEAFOAMISLANDSB4F_BOULDER2
	object_event 6, 1, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, ARTICUNO, -1, PAL_MON_BLUE, OBJECTTYPE_SCRIPT, NO_FORM, .ArticunoScript, EVENT_HIDE_ARTICUNO ; TEXT_SEAFOAMISLANDSB4F_ARTICUNO, ARTICUNO, 50

; B3F's current pushes the player off its exit at (20|21, 17). Falling
; through B3F's holes to (4|5, 14), until B3F's boulders dam this one, the
; current carries the player ashore at (7, 10).
.ResetArrive:
	setscene SCENE_SEAFOAMB4F_ARRIVE
	endcallback

.ArriveScene:
	sdefer .Arrive
	end

.Arrive:
	setscene SCENE_SEAFOAMB4F_NOOP
	readmem wYCoord
	ifequalfwd 17, .OffExit
	ifnotequal 14, .End
	checkdammed EVENT_SEAFOAM4_BOULDER1_DOWN_HOLE, EVENT_SEAFOAM4_BOULDER2_DOWN_HOLE
	iftruefwd .End
	readmem wXCoord
	ifequalfwd 5, .FromRight
	applymovement PLAYER, .HoleLeft
	sjumpfwd .Ashore

.FromRight:
	applymovement PLAYER, .HoleRight
.Ashore:
	loadvar VAR_MOVEMENT, PLAYER_NORMAL
	special UpdatePlayerSprite
	playmapmusic
.End:
	end

.OffExit:
	applymovement PLAYER, .Up2
	end

; Yellow's left path goes up before right; same landing.
.HoleLeft:
	step_right
.HoleRight:
	step_up
	steps right, 2
	steps up, 3
	step_end

.Up2:
	steps up, 2
	step_end

.ArticunoScript:
	static_mon ARTICUNO, 50, EVENT_BEAT_ARTICUNO, .ArticunoText, CRY

.ArticunoText:
	text "Gyaoo!"
	done

.BouldersSignText:
	text "Boulders might"
	line "change the flow"
	cont "of water!"
	done

.DangerSignText:
	text "DANGER"
	line "Fast current!"
	done
