IndigoPlateau_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, IndigoPlateauFlyPoint

	def_warp_events
	warp_event  9,  5, INDIGO_PLATEAU_LOBBY, 1
	warp_event 10,  5, INDIGO_PLATEAU_LOBBY, 1

	def_coord_events

	def_bg_events
	bg_event  8, 13, BGEVENT_UP, IndigoPlateauHQSignScript
	bg_event 11, 13, BGEVENT_UP, IndigoPlateauHQSignScript

	def_object_events

IndigoPlateauFlyPoint:
	setflag ENGINE_FLYPOINT_INDIGO_PLATEAU
	endcallback

IndigoPlateauHQSignScript:
	jumpthistext

	text "Indigo Plateau"
	line "#mon League HQ"
	done
