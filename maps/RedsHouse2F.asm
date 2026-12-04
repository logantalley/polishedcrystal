RedsHouse2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  1, REDS_HOUSE_1F, 3

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_JUMPSTD, pcscript
	bg_event  3,  5, BGEVENT_READ, RedsHouse2FHiddenPrintRedSNESTextScript

	def_object_events

RedsHouse2FHiddenPrintRedSNESTextScript:
	jumpthistext

	text "<PLAYER> is"
	line "playing the SNES!"
	cont "…Okay!"
	cont "It's time to go!"
	done
