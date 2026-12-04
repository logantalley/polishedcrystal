ViridianMart_MapScriptHeader:
	def_scene_scripts
	scene_script ViridianMartOaksParcelScene
	scene_script DoNothingScript

	def_callbacks
	callback MAPCALLBACK_NEWMAP, ViridianMartSpawnOldManCallback

	def_warp_events
	warp_event  3,  7, VIRIDIAN_CITY, 2
	warp_event  4,  7, VIRIDIAN_CITY, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianMartClerkScript, -1
	object_event  5,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianMartYoungsterText, -1
	object_event  3,  3, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianMartCooltrainerMText, -1

	object_const_def
	const VIRIDIANMART_CLERK
	const VIRIDIANMART_YOUNGSTER
	const VIRIDIANMART_COOLTRAINER_M

ViridianMartSpawnOldManCallback:
	; Yellow ViridianMartScript2: the old man from the catching demo moves up
	checkevent EVENT_COMPLETED_CATCH_TRAINING
	iffalsefwd .done
	checkevent EVENT_SPAWNED_OLD_MAN_1
	iftruefwd .done
	setevent EVENT_SPAWNED_OLD_MAN_1
	setevent EVENT_TOGGLE_OLD_MAN_2
	clearevent EVENT_TOGGLE_OLD_MAN_1
.done
	endcallback

ViridianMartOaksParcelScene:
	sdefer .Script
	end

.Script:
	showtext ViridianMartClerkYouCameFromPalletTownText
	applymovement PLAYER, ViridianMartPlayerToCounterMovement
	opentext
	writetext ViridianMartClerkParcelQuestText
	givekeyitem OAKS_PARCEL
	playsound SFX_KEY_ITEM
	waitsfx
	waitbutton
	closetext
	setevent EVENT_GOT_OAKS_PARCEL
	setscene SCENE_VIRIDIANMART_NOOP
	end

ViridianMartClerkScript:
	checkevent EVENT_OAK_GOT_PARCEL
	iffalse_jumptextfaceplayer ViridianMartClerkSayHiToOakText
	faceplayer
	pokemart MARTTYPE_STANDARD, MART_VIRIDIAN
	end

ViridianMartPlayerToCounterMovement:
	step_up
	step_up
	step_left
	step_end

ViridianMartClerkSayHiToOakText:
	text "Okay! Say hi to"
	line "Prof.Oak for me!"
	done

ViridianMartClerkYouCameFromPalletTownText:
	text "Hey! You came from"
	line "Pallet Town?"
	done

ViridianMartClerkParcelQuestText:
	text "You know Prof."
	line "Oak, right?"

	para "His order came in."
	line "Will you take it"
	cont "to him?"

	para "<PLAYER> got"
	line "Oak's Parcel!@"
	text_end

ViridianMartYoungsterText:
	text "This shop sells a"
	line "lot of Parlyz"
	cont "HEALs."
	done

ViridianMartCooltrainerMText:
	text "The shop finally"
	line "has some POTIONs"
	cont "in stock."
	done
