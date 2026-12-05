; yellow-import: generated sha1 dc55141513563a7050ca0168d4ef96bf317639ea (edit freely; any edit keeps --apply from overwriting it)
SSAnne3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  3, SS_ANNE_BOW, 1
	warp_event 19,  3, SS_ANNE_2F, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9,  3, SPRITE_SAILOR, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne3FSailorText, -1

	object_const_def
	const SSANNE3F_SAILOR

SSAnne3FSailorText:
	text "Our Captain is a"
	line "sword master!"

	para "He even teaches"
	line "Cut to #mon!"
	done
