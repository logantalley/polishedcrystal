VermilionMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/VermilionMart.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_VERMILIONMART_CLERK
	object_event 5, 6, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerMText, -1 ; TEXT_VERMILIONMART_COOLTRAINER_M
	object_event 3, 3, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerFText, -1 ; TEXT_VERMILIONMART_COOLTRAINER_F

.Todo:
	text "TODO"
	done

.CooltrainerMText:
	text "There are evil"
	line "people who will"
	cont "use POKéMON for"
	cont "criminal acts."
	para "TEAM ROCKET"
	line "traffics in rare"
	cont "POKéMON."
	para "They also abandon"
	line "POKéMON that they"
	cont "consider not to"
	cont "be popular or"
	cont "useful."
	done

.CooltrainerFText:
	text "I think POKéMON"
	line "can be good or"
	cont "evil. It depends"
	cont "on the trainer."
	done
