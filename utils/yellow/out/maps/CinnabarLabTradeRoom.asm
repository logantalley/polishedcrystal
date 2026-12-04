; yellow-import: generated sha1 bd7dbb6e6fad066fd204232f14ac8247c352a534 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
CinnabarLabTradeRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CINNABAR_LAB, 3
	warp_event  3,  7, CINNABAR_LAB, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarLabTradeRoomSuperNerdText, -1
	object_event  1,  4, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarLabTradeRoomGrampsTodoText, -1
	object_event  5,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarLabTradeRoomBeautyTodoText, -1

	object_const_def
	const CINNABARLABTRADEROOM_SUPER_NERD
	const CINNABARLABTRADEROOM_GRAMPS
	const CINNABARLABTRADEROOM_BEAUTY

CinnabarLabTradeRoomSuperNerdText:
	text "I found this very"
	line "strange fossil in"
	cont "Mt.Moon!"

	para "I think it's a"
	line "rare, prehistoric"
	cont "#mon!"
	done

CinnabarLabTradeRoomGrampsTodoText:
	; TODO(yellow): placeholder; code (no recognisable calls)
	text "…"
	done

CinnabarLabTradeRoomBeautyTodoText:
	; TODO(yellow): placeholder; code (no recognisable calls)
	text "…"
	done
