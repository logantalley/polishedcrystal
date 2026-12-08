YellowFuchsiaMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowFuchsiaMart.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_FUCHSIAMART_CLERK
	object_event 4, 2, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_FUCHSIAMART_MIDDLE_AGED_MAN
	object_event 6, 5, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_FUCHSIAMART_COOLTRAINER_F

.Text:
	text "TODO"
	done
