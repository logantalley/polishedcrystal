SafariZoneNorthRestHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SafariZoneNorthRestHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 6, 3, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ScientistText, -1 ; TEXT_SAFARIZONENORTHRESTHOUSE_SCIENTIST
	object_event 3, 4, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SafariZoneWorkerText, -1 ; TEXT_SAFARIZONENORTHRESTHOUSE_SAFARI_ZONE_WORKER
	object_event 1, 5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GentlemanText, -1 ; TEXT_SAFARIZONENORTHRESTHOUSE_GENTLEMAN

.ScientistText:
	text "You can keep any"
	line "item you find on"
	cont "the ground here."
	para "But, you'll run"
	line "out of time if"
	cont "you try for all"
	cont "of them at once!"
	done

.SafariZoneWorkerText:
	text "Go to the deepest"
	line "part of the"
	cont "SAFARI ZONE. You"
	cont "will win a prize!"
	done

.GentlemanText:
	text "My EEVEE evolved"
	line "into FLAREON!"
	para "But, a friend's"
	line "EEVEE turned into"
	cont "a VAPOREON!"
	cont "I wonder why?"
	done
