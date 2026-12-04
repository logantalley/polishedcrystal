NameRatersHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, LAVENDER_TOWN, 6
	warp_event  3,  7, LAVENDER_TOWN, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, NameRatersHouseNameRaterScript, -1

	object_const_def
	const NAMERATERSHOUSE_NAME_RATER

NameRatersHouseNameRaterScript:
	; Polished Crystal's Name Rater (its own text) replaces Yellow's
	faceplayer
	opentext
	special SpecialNameRater
	waitendtext
