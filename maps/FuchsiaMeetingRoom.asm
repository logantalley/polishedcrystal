FuchsiaMeetingRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/FuchsiaMeetingRoom.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 1, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SafariZoneWorker1Text, -1 ; TEXT_FUCHSIAMEETINGROOM_SAFARI_ZONE_WORKER1
	object_event 0, 2, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SafariZoneWorker2Text, -1 ; TEXT_FUCHSIAMEETINGROOM_SAFARI_ZONE_WORKER2
	object_event 10, 1, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SafariZoneWorker3Text, -1 ; TEXT_FUCHSIAMEETINGROOM_SAFARI_ZONE_WORKER3

.SafariZoneWorker1Text:
	text "We nicknamed the"
	line "WARDEN SLOWPOKE."
	para "He and SLOWPOKE"
	line "both look vacant!"
	done

.SafariZoneWorker2Text:
	text "SLOWPOKE is very"
	line "knowledgeable"
	cont "about POKéMON!"
	para "He even has some"
	line "fossils of rare,"
	cont "extinct POKéMON!"
	done

.SafariZoneWorker3Text:
	text "SLOWPOKE came in,"
	line "but I couldn't"
	cont "understand him."
	para "I think he's got"
	line "a speech problem!"
	done
