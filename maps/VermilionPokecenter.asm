VermilionPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, VERMILION_CITY, 1
	warp_event  4,  7, VERMILION_CITY, 1

	def_coord_events

	def_bg_events
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript
	bg_event  0,  4, BGEVENT_LEFT, VermilionPokecenterBenchGuyScript

	def_object_events
	pc_nurse_event  3,  1
	object_event 10,  5, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionPokecenterFishingGuruText, -1
	object_event  5,  4, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionPokecenterSailorText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionPokecenterLinkReceptionistTodoText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, VermilionPokecenterChanseyText, -1

	object_const_def
	const VERMILIONPOKECENTER_NURSE
	const VERMILIONPOKECENTER_FISHING_GURU
	const VERMILIONPOKECENTER_SAILOR
	const VERMILIONPOKECENTER_LINK_RECEPTIONIST
	const VERMILIONPOKECENTER_CHANSEY

; yellow: VermilionPokecenter_Script also calls: Serial_TryEstablishingExternallyClockedConnection

VermilionPokecenterBenchGuyScript:
	jumpthistext

	text "It is true that a"
	line "higher level"
	cont "#mon will be"
	cont "more powerful..."

	para "But, all #mon"
	line "will have weak"
	cont "points against"
	cont "specific types."

	para "So, there is no"
	line "universally"
	cont "strong #mon."
	done

VermilionPokecenterFishingGuruText:
	text "Even if they are"
	line "the same level,"
	cont "#mon can have"
	cont "very different"
	cont "abilities."

	para "A #mon raised"
	line "by a trainer is"
	cont "stronger than one"
	cont "in the wild."
	done

VermilionPokecenterSailorText:
	text "My #mon was"
	line "poisoned! It"
	cont "fainted while we"
	cont "were walking!"
	done

VermilionPokecenterLinkReceptionistTodoText:
	; TODO(yellow): placeholder; cable club receptionist (PC: link is on Pokecenter 2F)
	text "…"
	done

VermilionPokecenterChanseyText:
	text "Chansey: Chaaan"
	line "sey!"
	done
