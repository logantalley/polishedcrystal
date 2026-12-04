; yellow-import: generated sha1 85c11d2d2ef03d608a1f93c4a3d1289c5089b750 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
HallOfFame_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, CHAMPIONS_ROOM, 3
	warp_event  5,  7, CHAMPIONS_ROOM, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, HallOfFameOakText, -1

	object_const_def
	const HALLOFFAME_OAK

HallOfFameOakText:
	text "Oak: Er-hem!"
	line "Congratulations,"
	cont "<PLAYER>!"

	para "This floor is the"
	line "#mon Hall Of"
	cont "Fame!"

	para "#mon League"
	line "champions are"
	cont "honored for their"
	cont "exploits here!"

	para "Their #mon are"
	line "also recorded in"
	cont "the Hall Of Fame!"

	para "<PLAYER>! You have"
	line "endeavored hard"
	cont "to become the new"
	cont "League champion!"

	para "Congratulations,"
	line "<PLAYER>, you and"
	cont "your #mon are"
	cont "Hall Of FAMERs!"
	done
