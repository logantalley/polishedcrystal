ViridianMart_MapScriptHeader:
	def_scene_scripts
	scene_script ViridianMartParcelScene, SCENE_VIRIDIANMART_PARCEL
	scene_script DoNothingScript, SCENE_VIRIDIANMART_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, ViridianMartOldManCallback

INCLUDE "data/maps/yellow_warps/ViridianMart.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianMartClerkScript, -1
	object_event 5, 5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianMartYoungsterText, -1
	object_event 3, 3, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianMartCooltrainerMText, -1

	object_const_def
	const VIRIDIANMART_CLERK

ViridianMartParcelScene:
	sdefer .Script
	end

.Script:
	showtext ViridianMartClerkYouCameFromPalletTownText
	applymovement PLAYER, ViridianMartPlayerToCounterMovement
	opentext
	writetext ViridianMartClerkParcelQuestText
	playsound SFX_KEY_ITEM
	waitsfx
	waitbutton
	closetext
	givekeyitem OAKS_PARCEL
	setevent EVENT_GOT_OAKS_PARCEL
	setscene SCENE_VIRIDIANMART_NOOP
	end

; The catch-demo old man "buys balls" here, then wanders Viridian.
ViridianMartOldManCallback:
	checkevent EVENT_COMPLETED_CATCH_TRAINING
	iffalsefwd .done
	clearevent EVENT_HIDE_OLD_MAN_1
.done
	endcallback

ViridianMartClerkScript:
	checkevent EVENT_OAK_GOT_PARCEL
	iffalse_jumptextfaceplayer ViridianMartClerkSayHiToOakText
	faceplayer
	pokemart MARTTYPE_STANDARD, MART_VIRIDIAN

ViridianMartPlayerToCounterMovement:
	step_up
	step_up
	step_left
	step_end

ViridianMartClerkSayHiToOakText:
	text "Okay! Say hi to"
	line "PROF.OAK for me!"
	done

ViridianMartClerkYouCameFromPalletTownText:
	text "Hey! You came from"
	line "PALLET TOWN?"
	done

ViridianMartClerkParcelQuestText:
	text "You know PROF."
	line "OAK, right?"
	para "His order came in."
	line "Will you take it"
	cont "to him?"
	para "<PLAYER> got"
	line "OAK's PARCEL!"
	done

ViridianMartYoungsterText:
	text "This shop sells a"
	line "lot of PARLYZ"
	cont "HEALs."
	done

ViridianMartCooltrainerMText:
	text "The shop finally"
	line "has some POTIONs"
	cont "in stock."
	done
