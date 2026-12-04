MrPsychicsHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SAFFRON_CITY, 8
	warp_event  3,  7, SAFFRON_CITY, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MrPsychicsHouseMrPsychicScript, -1

	object_const_def
	const MRPSYCHICSHOUSE_MR_PSYCHIC

MrPsychicsHouseMrPsychicScript:
	checkevent EVENT_GOT_TM29
	iftrue_jumptextfaceplayer MrPsychicsHouseMrPsychicTM29ExplanationText
	faceplayer
	opentext
	writetext MrPsychicsHouseMrPsychicYouWantedThisText
	verbosegivetmhm TM_PSYCHIC
	setevent EVENT_GOT_TM29
	endtext

MrPsychicsHouseMrPsychicYouWantedThisText:
	text "...Wait! Don't"
	line "say a word!"

	para "You wanted this!"
	prompt

MrPsychicsHouseMrPsychicTM29ExplanationText:
	text "TM29 is Psychic!"

	para "It can lower the"
	line "target's Special"
	cont "abilities."
	done
