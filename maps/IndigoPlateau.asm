; yellow-import: generated sha1 6b7961b2838810e664fedc9749dedeb9e16e4837 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
IndigoPlateau_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, IndigoPlateauFlyPoint

	def_warp_events
	warp_event  9,  5, INDIGO_PLATEAU_LOBBY, 1
	warp_event 10,  5, INDIGO_PLATEAU_LOBBY, 1

	def_coord_events

	def_bg_events
	bg_event  8, 13, BGEVENT_READ, IndigoPlateauHiddenPrintIndigoPlateauHQTextScript
	bg_event 11, 13, BGEVENT_READ, IndigoPlateauHiddenPrintIndigoPlateauHQText_2Script

	def_object_events

IndigoPlateauFlyPoint:
	setflag ENGINE_FLYPOINT_INDIGO_PLATEAU
	endcallback

IndigoPlateauHiddenPrintIndigoPlateauHQTextScript:
; TODO(yellow): hidden event PrintIndigoPlateauHQText, $ff
	end

IndigoPlateauHiddenPrintIndigoPlateauHQText_2Script:
; TODO(yellow): hidden event PrintIndigoPlateauHQText, SPRITE_FACING_DOWN
	end
