YellowSSAnneKitchen_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  6,  0, YELLOW_SS_ANNE_1F, 11

	def_coord_events

	def_bg_events

	def_object_events
	object_event 1, 8, SPRITE_BAKER, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNEKITCHEN_COOK1
	object_event 5, 8, SPRITE_BAKER, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNEKITCHEN_COOK2
	object_event 9, 7, SPRITE_BAKER, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNEKITCHEN_COOK3
	object_event 13, 6, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNEKITCHEN_COOK4
	object_event 13, 8, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNEKITCHEN_COOK5
	object_event 13, 10, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNEKITCHEN_COOK6
	object_event 11, 13, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNEKITCHEN_COOK7

.Text:
	text "TODO"
	done
