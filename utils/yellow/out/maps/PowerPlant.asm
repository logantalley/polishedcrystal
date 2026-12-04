; yellow-import: generated sha1 78a6ef87491478b6a9066247746fa970edecd4ca (edit freely; any edit keeps --apply from overwriting it)
PowerPlant_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 35, ROUTE_10, 4
	warp_event  5, 35, ROUTE_10, 4
	warp_event  0, 11, ROUTE_10, 4

	def_coord_events

	def_bg_events
	bg_event 17, 16, BGEVENT_ITEM + MAX_ELIXIR, EVENT_POWER_PLANT_HIDDEN_MAX_ELIXIR
	bg_event 12,  1, BGEVENT_ITEM + PP_UP, EVENT_POWER_PLANT_HIDDEN_PP_UP

	def_object_events
	object_event  9, 20, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, PowerPlantStatic1Script, EVENT_TOGGLE_VOLTORB_1
	object_event 32, 18, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, PowerPlantStatic2Script, EVENT_TOGGLE_VOLTORB_2
	object_event 21, 25, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, PowerPlantStatic3Script, EVENT_TOGGLE_VOLTORB_3
	object_event 25, 18, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, PowerPlantStatic4Script, EVENT_TOGGLE_ELECTRODE_1
	object_event 23, 34, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, PowerPlantStatic5Script, EVENT_TOGGLE_VOLTORB_4
	object_event 26, 28, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, PowerPlantStatic6Script, EVENT_TOGGLE_VOLTORB_5
	object_event 21, 14, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, PowerPlantStatic7Script, EVENT_TOGGLE_ELECTRODE_2
	object_event 37, 32, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, PowerPlantStatic8Script, EVENT_TOGGLE_VOLTORB_6
	object_event  4,  9, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, ZAPDOS, -1, 0, OBJECTTYPE_SCRIPT, NO_FORM, PowerPlantStatic9Script, EVENT_TOGGLE_ZAPDOS
	itemball_event  7, 25, CARBOS, 1, EVENT_POWER_PLANT_CARBOS
	itemball_event 28,  3, HP_UP, 1, EVENT_POWER_PLANT_HP_UP
	itemball_event 34,  3, RARE_CANDY, 1, EVENT_POWER_PLANT_RARE_CANDY
	tmhmball_event 26, 32, TM_THUNDER, EVENT_POWER_PLANT_TM_THUNDER
	tmhmball_event 20, 32, TM_REFLECT, EVENT_POWER_PLANT_TM_REFLECT

	object_const_def
	const POWERPLANT_VOLTORB1
	const POWERPLANT_VOLTORB2
	const POWERPLANT_VOLTORB3
	const POWERPLANT_ELECTRODE1
	const POWERPLANT_VOLTORB4
	const POWERPLANT_VOLTORB5
	const POWERPLANT_ELECTRODE2
	const POWERPLANT_VOLTORB6
	const POWERPLANT_ZAPDOS
	const POWERPLANT_CARBOS
	const POWERPLANT_HP_UP
	const POWERPLANT_RARE_CANDY
	const POWERPLANT_TM_THUNDER
	const POWERPLANT_TM_REFLECT

PowerPlantStatic1Script:
; static encounter from Yellow (PowerPlantVoltorb1Text)
	faceplayer
	cry VOLTORB
	pause 15
	loadwildmon VOLTORB, 40
	startbattle
	disappear POWERPLANT_VOLTORB1
	reloadmapafterbattle
	end

PowerPlantStatic2Script:
; static encounter from Yellow (PowerPlantVoltorb2Text)
	faceplayer
	cry VOLTORB
	pause 15
	loadwildmon VOLTORB, 40
	startbattle
	disappear POWERPLANT_VOLTORB2
	reloadmapafterbattle
	end

PowerPlantStatic3Script:
; static encounter from Yellow (PowerPlantVoltorb3Text)
	faceplayer
	cry VOLTORB
	pause 15
	loadwildmon VOLTORB, 40
	startbattle
	disappear POWERPLANT_VOLTORB3
	reloadmapafterbattle
	end

PowerPlantStatic4Script:
; static encounter from Yellow (PowerPlantElectrode1Text)
	faceplayer
	cry ELECTRODE
	pause 15
	loadwildmon ELECTRODE, 43
	startbattle
	disappear POWERPLANT_ELECTRODE1
	reloadmapafterbattle
	end

PowerPlantStatic5Script:
; static encounter from Yellow (PowerPlantVoltorb4Text)
	faceplayer
	cry VOLTORB
	pause 15
	loadwildmon VOLTORB, 40
	startbattle
	disappear POWERPLANT_VOLTORB4
	reloadmapafterbattle
	end

PowerPlantStatic6Script:
; static encounter from Yellow (PowerPlantVoltorb5Text)
	faceplayer
	cry VOLTORB
	pause 15
	loadwildmon VOLTORB, 40
	startbattle
	disappear POWERPLANT_VOLTORB5
	reloadmapafterbattle
	end

PowerPlantStatic7Script:
; static encounter from Yellow (PowerPlantElectrode2Text)
	faceplayer
	cry ELECTRODE
	pause 15
	loadwildmon ELECTRODE, 43
	startbattle
	disappear POWERPLANT_ELECTRODE2
	reloadmapafterbattle
	end

PowerPlantStatic8Script:
; static encounter from Yellow (PowerPlantVoltorb6Text)
	faceplayer
	cry VOLTORB
	pause 15
	loadwildmon VOLTORB, 40
	startbattle
	disappear POWERPLANT_VOLTORB6
	reloadmapafterbattle
	end

PowerPlantStatic9Script:
; static encounter from Yellow (PowerPlantZapdosText)
	faceplayer
	cry ZAPDOS
	pause 15
	loadwildmon ZAPDOS, 50
	startbattle
	disappear POWERPLANT_ZAPDOS
	reloadmapafterbattle
	end

PowerPlantVoltorbBattleText:
	text "Bzzzt!"
	done

PowerPlantZapdosBattleText:
	text "Gyaoo!@"
	text_end
