NameRatersHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/NameRatersHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .NameRaterScript, -1 ; TEXT_NAMERATERSHOUSE_NAME_RATER

.NameRaterScript: ; PC's Name Rater and texts
	faceplayer
	opentext
	special SpecialNameRater
	waitendtext
