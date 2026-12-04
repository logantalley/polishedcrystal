; yellow-import: generated sha1 724f43e5fc6d62b9793206d2afa3e7315e65cda1 (edit freely; any edit keeps --apply from overwriting it)
VermilionTradeHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, VERMILION_CITY, 8
	warp_event  3,  7, VERMILION_CITY, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, TeachingHMsText, -1

	object_const_def
	const VERMILIONTRADEHOUSE_GENTLEMAN

TeachingHMsText:
	text "Once a #mon"
	line "learns an HM, the"
	cont "technique can't"
	cont "be replaced."

	para "Better think care-"
	line "fully before you"
	cont "teach HM moves."
	done
