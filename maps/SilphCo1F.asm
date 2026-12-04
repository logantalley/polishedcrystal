; yellow-import: generated sha1 711a559f926a9328a48e6a6ac14776250aac8a7e (edit freely; any edit keeps --apply from overwriting it)
SilphCo1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 10, 17, SAFFRON_CITY, 6
	warp_event 11, 17, SAFFRON_CITY, 6
	warp_event 26,  0, SILPH_CO_2F, 1
	warp_event 20,  0, SILPH_CO_ELEVATOR, 1
	warp_event 16, 10, SILPH_CO_3F, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo1FLinkReceptionistText, EVENT_TOGGLE_SILPH_CO_1F_RECEPTIONIST

	object_const_def
	const SILPHCO1F_LINK_RECEPTIONIST

SilphCo1FLinkReceptionistText:
	text "Welcome!"

	para "The President is"
	line "in the boardroom"
	cont "on 11F!"
	done
