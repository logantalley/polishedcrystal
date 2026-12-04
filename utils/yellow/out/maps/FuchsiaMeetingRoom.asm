; yellow-import: generated sha1 c3b35db63c0265379a3b92180e47a6a51ae25b59 (edit freely; any edit keeps --apply from overwriting it)
FuchsiaMeetingRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, FUCHSIA_CITY, 7
	warp_event  5,  7, FUCHSIA_CITY, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  1, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaMeetingRoomSafariZoneWorker1, -1
	object_event  0,  2, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaMeetingRoomSafariZoneWorker2, -1
	object_event 10,  1, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaMeetingRoomSafariZoneWorker3, -1

	object_const_def
	const FUCHSIAMEETINGROOM_SAFARI_ZONE_WORKER1
	const FUCHSIAMEETINGROOM_SAFARI_ZONE_WORKER2
	const FUCHSIAMEETINGROOM_SAFARI_ZONE_WORKER3

FuchsiaMeetingRoomSafariZoneWorker1:
	text "We nicknamed the"
	line "Warden Slowpoke."

	para "He and Slowpoke"
	line "both look vacant!"
	done

FuchsiaMeetingRoomSafariZoneWorker2:
	text "Slowpoke is very"
	line "knowledgeable"
	cont "about #mon!"

	para "He even has some"
	line "fossils of rare,"
	cont "extinct #mon!"
	done

FuchsiaMeetingRoomSafariZoneWorker3:
	text "Slowpoke came in,"
	line "but I couldn't"
	cont "understand him."

	para "I think he's got"
	line "a speech problem!"
	done
