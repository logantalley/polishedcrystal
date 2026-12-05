Daycare_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_5, 5
	warp_event  3,  7, ROUTE_5, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, DaycareGentlemanScript, -1

	object_const_def
	const DAYCARE_GENTLEMAN

DaycareGentlemanScript:
	; PC's Day-Care Man (one #mon, ¥100 + ¥100 per level) with Yellow's
	; dialogue: the Day-Care texts in data/text/common.asm are Yellow's
	; (only Route 5's Day Care uses them)
	faceplayer
	opentext
	special Special_DayCareMan
	waitendtext
