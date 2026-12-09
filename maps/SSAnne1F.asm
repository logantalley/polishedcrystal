SSAnne1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SSAnne1F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 12, 6, SPRITE_WAITRESS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .WaiterText, -1 ; TEXT_SSANNE1F_WAITER
	object_event 27, 5, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SailorText, -1 ; TEXT_SSANNE1F_SAILOR

.WaiterText:
	text "Bonjour!"
	line "I am le waiter on"
	cont "this ship!"
	para "I will be happy"
	line "to serve you any-"
	cont "thing you please!"
	para "Ah! Le strong"
	line "silent type!"
	done

.SailorText:
	text "The passengers"
	line "are restless!"
	para "You might be"
	line "challenged by the"
	cont "more bored ones!"
	done
