; yellow-import: generated sha1 d72a7128895b3fe7946567f52158b70c756f0f89 (edit freely; any edit keeps --apply from overwriting it)
ViridianForestSouthGate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  0, VIRIDIAN_FOREST, 4
	warp_event  5,  0, VIRIDIAN_FOREST, 4
	warp_event  4,  7, ROUTE_2, 6
	warp_event  5,  7, ROUTE_2, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event  8,  4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianForestSouthGateGirlText, -1
	object_event  2,  4, SPRITE_TWIN, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianForestSouthGateLittleGirlText, -1

	object_const_def
	const VIRIDIANFORESTSOUTHGATE_GIRL
	const VIRIDIANFORESTSOUTHGATE_LITTLE_GIRL

ViridianForestSouthGateGirlText:
	text "Are you going to"
	line "Viridian Forest?"
	cont "Be careful, it's"
	cont "a natural maze!"
	done

ViridianForestSouthGateLittleGirlText:
	text "You have to roam"
	line "far to get new"
	cont "kinds of #mon."

	para "Look for other"
	line "types outside of"
	cont "Viridian Forest."
	done
