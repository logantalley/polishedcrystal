SSAnneKitchen_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SSAnneKitchen.asm"

	def_coord_events

	def_bg_events
	bg_event 13,  5, BGEVENT_JUMPSTD, trashcan ; PrintTrashText
	bg_event 13,  7, BGEVENT_JUMPSTD, trashcan ; PrintTrashText
	bg_event 13,  9, BGEVENT_ITEM + GREAT_BALL, EVENT_SS_ANNE_KITCHEN_HIDDEN_GREAT_BALL ; HiddenItems

	def_object_events
	object_event 1, 8, SPRITE_BAKER, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Cook1Text, -1 ; TEXT_SSANNEKITCHEN_COOK1
	object_event 5, 8, SPRITE_BAKER, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Cook2Text, -1 ; TEXT_SSANNEKITCHEN_COOK2
	object_event 9, 7, SPRITE_BAKER, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Cook3Text, -1 ; TEXT_SSANNEKITCHEN_COOK3
	object_event 13, 6, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Cook4Text, -1 ; TEXT_SSANNEKITCHEN_COOK4
	object_event 13, 8, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Cook5Text, -1 ; TEXT_SSANNEKITCHEN_COOK5
	object_event 13, 10, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Cook6Text, -1 ; TEXT_SSANNEKITCHEN_COOK6
	object_event 11, 13, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .ChefScript, -1 ; TEXT_SSANNEKITCHEN_COOK7

.Cook1Text:
	text "You, mon petit!"
	line "We're busy here!"
	cont "Out of the way!"
	done

.Cook2Text:
	text "I saw an odd ball"
	line "in the trash."
	done

.Cook3Text:
	text "I'm so busy I'm"
	line "getting dizzy!"
	done

.Cook4Text:
	text "Hum-de-hum-de-"
	line "ho..."
	para "I peel spuds"
	line "every day!"
	cont "Hum-hum..."
	done

.Cook5Text:
	text "Did you hear about"
	line "SNORLAX?"
	para "All it does is"
	line "eat and sleep!"
	done

.Cook6Text:
	text "Snivel...Sniff..."
	para "I only get to"
	line "peel onions..."
	cont "Snivel..."
	done

.ChefScript: ; salmon 1/2, eels or beef 1/4 each
	faceplayer
	opentext
	writetext .MainCourseText
	promptbutton
	random 4
	ifequalfwd 2, .Eels
	ifequalfwd 3, .Beef
	jumpthisopenedtext

	text "Salade de Salmon!"

	para "Les guests may"
	line "gripe it's fish"
	cont "again, however!"
	done

.Eels:
	jumpthisopenedtext

	text "Eels au Barbecue!"

	para "Les guests will"
	line "mutiny, I fear."
	done

.Beef:
	jumpthisopenedtext

	text "Prime Beef Steak!"

	para "But, have I enough"
	line "fillets du beef?"
	done

.MainCourseText:
	text "Er-hem! Indeed I"
	line "am le CHEF!"

	para "Le main course is"
	done
