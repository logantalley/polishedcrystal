Route22Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route22Gate.asm"

	def_coord_events
	coord_event 4, 2, SCENE_ALWAYS, .GuardStops
	coord_event 5, 2, SCENE_ALWAYS, .GuardStops

	def_bg_events

	def_object_events
	object_event 6, 2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GuardScript, -1 ; TEXT_ROUTE22GATE_GUARD

.GuardStops: ; Yellow greets a badge holder once; this stays quiet
	checkflag ENGINE_BOULDERBADGE
	iftrue DoNothingScript
.GuardScript:
	checkflag ENGINE_BOULDERBADGE
	iftrue_jumptext .GoAheadText
	opentext
	writetext .NoBadgeText
	playsound SFX_WRONG
	waitsfx
	writetext .RulesText
	waitbutton
	closetext
	applyonemovement PLAYER, step_down
	end

.NoBadgeText:
	text "Only truly skilled"
	line "trainers are"
	cont "allowed through."

	para "You don't have the"
	line "BOULDERBADGE yet!"
	prompt

.RulesText:
	text "The rules are"
	line "rules. I can't"
	cont "let you pass."
	done

.GoAheadText:
	text "Oh! That is the"
	line "BOULDERBADGE!"
	cont "Go right ahead!"
	done
