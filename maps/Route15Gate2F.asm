Route15Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route15Gate2F.asm"

	def_coord_events

	def_bg_events
	bg_event  6,  2, BGEVENT_UP, .BinocularsScript ; TEXT_ROUTE15GATE2F_BINOCULARS
	bg_event  1,  2, BGEVENT_UP, .Route15GateLeftBinocularsScript ; Route15GateLeftBinoculars

	def_object_events
	object_event 4, 2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .AideScript, -1 ; TEXT_ROUTE15GATE2F_OAKS_AIDE

.AideScript:
	oaks_aide 50, verbosegiveitem_unsafe, EXP_SHARE, "EXP.SHARE", EVENT_GOT_EXP_ALL

.AfterText:
	text "EXP.SHARE gives"
	line "EXP points to the"
	cont "POKéMON holding"
	cont "it, even if it"
	cont "doesn't fight."
	done

.Route15UpstairsBinocularsText:
	text "Looked into the"
	line "binoculars..."
	para "A large, shining"
	line "bird is flying"
	cont "toward the sea."
	done

.Route15GateLeftBinocularsScript:
	showtext .Route15UpstairsBinocularsText
	reanchormap
	pokepic ARTICUNO
	cry ARTICUNO
	waitbutton
	closepokepic
	end

.BinocularsScript:
	jumpthistext

	text "Looked into the"
	line "binoculars."

	para "It looks like a"
	line "small island!"
	done
