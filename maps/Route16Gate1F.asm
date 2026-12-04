; yellow-import: generated sha1 f51289f150d3d0967bc068574426f9363e9b0ada (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
Route16Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  8, ROUTE_16, 1
	warp_event  0,  9, ROUTE_16, 2
	warp_event  7,  8, ROUTE_16, 3
	warp_event  7,  9, ROUTE_16, 3
	warp_event  0,  2, ROUTE_16, 5
	warp_event  0,  3, ROUTE_16, 6
	warp_event  7,  2, ROUTE_16, 7
	warp_event  7,  3, ROUTE_16, 8
	warp_event  6, 12, ROUTE_16_GATE_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  5, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route16Gate1FGuardNoPedestriansAllowedText, -1
	object_event  4,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route16Gate1FGamblerText, -1

	object_const_def
	const ROUTE16GATE1F_GUARD
	const ROUTE16GATE1F_GAMBLER

Route16Gate1FGuardNoPedestriansAllowedText:
	text "No pedestrians"
	line "are allowed on"
	cont "Cycling Road!"
	done

Route16Gate1FGamblerText:
	text "How'd you get in?"
	line "Good effort!"
	done

Route16Gate1FGuardCyclingRoadExplanationText:
	text "Cycling Road is a"
	line "downhill course"
	cont "by the sea. It's"
	cont "a great ride."
	done

Route16Gate1FGuardWaitUpText:
	text "Excuse me! Wait"
	line "up please!"
	done
