; yellow-import: generated sha1 0034547defa42bc2f02e53504a3a98272a05184d (edit freely; any edit keeps --apply from overwriting it)
CeladonMansionRoof_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  6,  1, CELADON_MANSION_3F, 2
	warp_event  2,  1, CELADON_MANSION_3F, 3
	warp_event  2,  7, CELADON_MANSION_ROOF_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event  3,  7, BGEVENT_JUMPTEXT, CeladonMansionRoofHouseSignText

	def_object_events

CeladonMansionRoofHouseSignText:
	text "I Know Everything!"
	done
