Daycare_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Daycare.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GentlemanScript, -1 ; TEXT_DAYCARE_GENTLEMAN

.GentlemanScript: ; PC's day-care man: one Pokémon, as in Yellow (no lady, no eggs)
	faceplayer
	opentext
	special Special_DayCareMan
	callasm RefreshFollowingPikachu ; deposited or withdrawn
	waitendtext
