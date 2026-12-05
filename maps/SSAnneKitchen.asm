SSAnneKitchen_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  6,  0, SS_ANNE_1F, 11

	def_coord_events

	def_bg_events
	bg_event 13,  5, BGEVENT_JUMPSTD, trashcan
	bg_event 13,  7, BGEVENT_JUMPSTD, trashcan
	bg_event 13,  9, BGEVENT_ITEM + GREAT_BALL, EVENT_SS_ANNE_KITCHEN_HIDDEN_GREAT_BALL

	def_object_events
	object_event  1,  8, SPRITE_BAKER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnneKitchenCook1Text, -1
	object_event  5,  8, SPRITE_BAKER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnneKitchenCook2Text, -1
	object_event  9,  7, SPRITE_BAKER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnneKitchenCook3Text, -1
	object_event 13,  6, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnneKitchenCook4Text, -1
	object_event 13,  8, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnneKitchenCook5Text, -1
	object_event 13, 10, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnneKitchenCook6Text, -1
	object_event 11, 13, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SSAnneKitchenCook7Script, -1

	object_const_def
	const SSANNEKITCHEN_COOK1
	const SSANNEKITCHEN_COOK2
	const SSANNEKITCHEN_COOK3
	const SSANNEKITCHEN_COOK4
	const SSANNEKITCHEN_COOK5
	const SSANNEKITCHEN_COOK6
	const SSANNEKITCHEN_COOK7

SSAnneKitchenCook1Text:
	text "You, mon petit!"
	line "We're busy here!"
	cont "Out of the way!"
	done

SSAnneKitchenCook2Text:
	text "I saw an odd ball"
	line "in the trash."
	done

SSAnneKitchenCook3Text:
	text "I'm so busy I'm"
	line "getting dizzy!"
	done

SSAnneKitchenCook4Text:
	text "Hum-de-hum-de-"
	line "ho..."

	para "I peel spuds"
	line "every day!"
	cont "Hum-hum..."
	done

SSAnneKitchenCook5Text:
	text "Did you hear about"
	line "Snorlax?"

	para "All it does is"
	line "eat and sleep!"
	done

SSAnneKitchenCook6Text:
	text "Snivel...Sniff..."

	para "I only get to"
	line "peel onions..."
	cont "Snivel..."
	done

SSAnneKitchenCook7Script:
	faceplayer
	opentext
	writetext SSAnneKitchenCook7MainCourseIsText
	promptbutton
	random 4
	ifequalfwd 2, .eels
	ifequalfwd 3, .beef
	jumpopenedtext SSAnneKitchenCook7SalmonDuSaladText

.eels
	jumpopenedtext SSAnneKitchenCook7EelsAuBarbecueText

.beef
	jumpopenedtext SSAnneKitchenCook7PrimeBeefSteakText

SSAnneKitchenCook7MainCourseIsText:
	text "Er-hem! Indeed I"
	line "am le Chef!"

	para "Le main course is"
	done

SSAnneKitchenCook7SalmonDuSaladText:
	text "Salade de Salmon!"

	para "Les guests may"
	line "gripe it's fish"
	cont "again, however!"
	done

SSAnneKitchenCook7EelsAuBarbecueText:
	text "Eels au Barbecue!"

	para "Les guests will"
	line "mutiny, I fear."
	done

SSAnneKitchenCook7PrimeBeefSteakText:
	text "Prime Beef Steak!"

	para "But, have I enough"
	line "fillets du beef?"
	done
