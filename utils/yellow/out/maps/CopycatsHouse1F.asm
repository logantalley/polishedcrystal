; yellow-import: generated sha1 e8b87f005dc452dcca88e1c12db819d76dde7060 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
CopycatsHouse1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SAFFRON_CITY, 1
	warp_event  3,  7, SAFFRON_CITY, 1
	warp_event  7,  1, COPYCATS_HOUSE_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  2, SPRITE_MATRON, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CopycatsHouse1FMiddleAgedWomanText, -1
	object_event  5,  4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CopycatsHouse1FMiddleAgedManText, -1
	pokemon_event  1,  4, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, CopycatsHouse1FChanseyText, -1

	object_const_def
	const COPYCATSHOUSE1F_MIDDLE_AGED_WOMAN
	const COPYCATSHOUSE1F_MIDDLE_AGED_MAN
	const COPYCATSHOUSE1F_CHANSEY

CopycatsHouse1FMiddleAgedWomanText:
	text "My daughter is so"
	line "self-centered."
	cont "She only has a"
	cont "few friends."
	done

CopycatsHouse1FMiddleAgedManText:
	text "My daughter likes"
	line "to mimic people."

	para "Her mimicry has"
	line "earned her the"
	cont "nickname Copycat"
	cont "around here!"
	done

CopycatsHouse1FChanseyText:
	text "Chansey: Chaaan"
	line "sey!@"
	text_end
