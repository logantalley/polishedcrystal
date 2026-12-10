PewterPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/PewterPokecenter.asm"

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_LEFT, .BenchGuyScript ; PrintBenchGuyText
	bg_event 13,  3, BGEVENT_UP, .PCScript ; OpenPokemonCenterPC

	def_object_events
	pc_nurse_event 3, 1 ; TEXT_PEWTERPOKECENTER_NURSE
	object_event 11, 7, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GentlemanText, -1 ; TEXT_PEWTERPOKECENTER_GENTLEMAN
	object_event 1, 3, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, JIGGLYPUFF, -1, PAL_MON_PINK, OBJECTTYPE_SCRIPT, NO_FORM, .JigglypuffScript, -1 ; TEXT_PEWTERPOKECENTER_JIGGLYPUFF
	cable_club_event 11, 2 ; TEXT_PEWTERPOKECENTER_LINK_RECEPTIONIST
	object_event 4, 3, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerFText, -1 ; TEXT_PEWTERPOKECENTER_COOLTRAINER_F
	pokemon_event 4, 1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .ChanseyText, -1 ; TEXT_PEWTERPOKECENTER_CHANSEY

.GentlemanText:
	text "What!?"
	para "TEAM ROCKET is"
	line "at MT.MOON? Huh?"
	cont "I'm on the phone!"
	para "Scram!"
	done

.JigglypuffScript: ; PC's lullaby stands in for Yellow's Jigglypuff song (M7)
	showtext .JigglypuffText
	playmusic MUSIC_POKEMON_LULLABY
	pause 180
	special RestartMapMusic
	end

.JigglypuffText:
	text "JIGGLYPUFF: Puu"
	line "pupuu!"
	done

.CooltrainerFText:
	text "POKéMON CENTERS"
	line "are wonderful!"
	para "They heal POKéMON"
	line "completely."
	para "Even conditions"
	line "like sleep, burn,"
	cont "poison and others"
	cont "are cured."
	done

.ChanseyText:
	text "CHANSEY: Chaaan"
	line "sey!"
	done

.PewterCityPokecenterGuyText:
	text "Yawn!"
	para "When JIGGLYPUFF"
	line "sings, POKéMON"
	cont "get drowsy..."
	para "...Me too..."
	line "Snore..."
	done

.BenchGuyScript:
	jumptext .PewterCityPokecenterGuyText

.PCScript:
	jumpstd pcscript
