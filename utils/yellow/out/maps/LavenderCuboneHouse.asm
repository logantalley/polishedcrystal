; yellow-import: generated sha1 042c5ed5c91766ffd14e294ddfa5e5ca4bf97a5a (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
LavenderCuboneHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, LAVENDER_TOWN, 5
	warp_event  3,  7, LAVENDER_TOWN, 5

	def_coord_events

	def_bg_events

	def_object_events
	pokemon_event  3,  5, CUBONE, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, LavenderCuboneHouseCuboneText, -1
	object_event  2,  4, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderCuboneHouseBrunetteGirlPoorCubonesMotherText, -1

	object_const_def
	const LAVENDERCUBONEHOUSE_CUBONE
	const LAVENDERCUBONEHOUSE_BRUNETTE_GIRL

LavenderCuboneHouseCuboneText:
	text "Cubone: Kyarugoo!@"
	text_end

LavenderCuboneHouseBrunetteGirlPoorCubonesMotherText:
	text "I hate those"
	line "horrible ROCKETs!"

	para "That poor Cubone's"
	line "mother..."

	para "It was killed"
	line "trying to escape"
	cont "from Team Rocket!"
	done

LavenderCuboneHouseBrunetteGirlGhostIsGoneText:
	text "The Ghost of"
	line "#mon Tower is"
	cont "gone!"

	para "Someone must have"
	line "soothed its"
	cont "restless soul!"
	done
