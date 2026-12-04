; yellow-import: generated sha1 3f7c19c2c227c84dfeef4e3fd36211dc619ab1b7 (edit freely; any edit keeps --apply from overwriting it)
CeruleanCaveB1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  6, CERULEAN_CAVE_1F, 9

	def_coord_events

	def_bg_events
	bg_event  8, 14, BGEVENT_ITEM + PP_UP, EVENT_CERULEAN_CAVE_B1F_HIDDEN_PP_UP

	def_object_events
	object_event 27, 13, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, MEWTWO, -1, 0, OBJECTTYPE_SCRIPT, NO_FORM, CeruleanCaveB1FStatic1Script, EVENT_TOGGLE_MEWTWO
	itemball_event 26,  1, ULTRA_BALL, 1, EVENT_CERULEAN_CAVE_B1F_ULTRA_BALL
	itemball_event  2, 13, ULTRA_BALL, 1, EVENT_CERULEAN_CAVE_B1F_ULTRA_BALL_2
	itemball_event  3, 13, MAX_REVIVE, 1, EVENT_CERULEAN_CAVE_B1F_MAX_REVIVE
	itemball_event 15,  3, MAX_ELIXIR, 1, EVENT_CERULEAN_CAVE_B1F_MAX_ELIXIR

	object_const_def
	const CERULEANCAVEB1F_MEWTWO
	const CERULEANCAVEB1F_ULTRA_BALL1
	const CERULEANCAVEB1F_ULTRA_BALL2
	const CERULEANCAVEB1F_MAX_REVIVE
	const CERULEANCAVEB1F_MAX_ELIXER

CeruleanCaveB1FStatic1Script:
; static encounter from Yellow (CeruleanCaveB1FMewtwoText)
	faceplayer
	cry MEWTWO
	pause 15
	loadwildmon MEWTWO, 70
	startbattle
	disappear CERULEANCAVEB1F_MEWTWO
	reloadmapafterbattle
	end

MewtwoBattleText:
	text "Mew!@"
	text_end
