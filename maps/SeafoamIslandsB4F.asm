; yellow-import: generated sha1 d4f1383764574f52f04455641f373cdb25798b25 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
SeafoamIslandsB4F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 20, 17, SEAFOAM_ISLANDS_B3F, 6
	warp_event 21, 17, SEAFOAM_ISLANDS_B3F, 7
	warp_event 11,  7, SEAFOAM_ISLANDS_B3F, 2
	warp_event 25,  4, SEAFOAM_ISLANDS_B3F, 3

	def_coord_events

	def_bg_events
	bg_event  9, 15, BGEVENT_JUMPTEXT, SeafoamIslandsB4FBouldersSignText
	bg_event 23,  1, BGEVENT_JUMPTEXT, SeafoamIslandsB4FDangerSignText
	bg_event 25, 17, BGEVENT_ITEM + ULTRA_BALL, EVENT_SEAFOAM_ISLANDS_B4F_HIDDEN_ULTRA_BALL

	def_object_events
	strengthboulder_event  4, 15, EVENT_TOGGLE_SEAFOAM_ISLANDS_B4F_BOULDER_1
	strengthboulder_event  5, 15, EVENT_TOGGLE_SEAFOAM_ISLANDS_B4F_BOULDER_2
	object_event  6,  1, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, ARTICUNO, -1, 0, OBJECTTYPE_SCRIPT, NO_FORM, SeafoamIslandsB4FStatic3Script, EVENT_TOGGLE_ARTICUNO

	object_const_def
	const SEAFOAMISLANDSB4F_BOULDER1
	const SEAFOAMISLANDSB4F_BOULDER2
	const SEAFOAMISLANDSB4F_ARTICUNO

SeafoamIslandsB4FStatic3Script:
; static encounter from Yellow (SeafoamIslandsB4FArticunoText)
	faceplayer
	cry ARTICUNO
	pause 15
	loadwildmon ARTICUNO, 50
	startbattle
	disappear SEAFOAMISLANDSB4F_ARTICUNO
	reloadmapafterbattle
	end

SeafoamIslandsB4FBouldersSignText:
	text "Boulders might"
	line "change the flow"
	cont "of water!"
	done

SeafoamIslandsB4FDangerSignText:
	text "Danger"
	line "Fast current!"
	done

SeafoamIslandsB4FArticunoBattleText:
	text "Gyaoo!@"
	text_end
