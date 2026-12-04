CeladonPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, CELADON_CITY, 6
	warp_event  4,  7, CELADON_CITY, 6

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_LEFT, CeladonPokecenterBenchGuyScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event  7,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonPokecenterGentlemanText, -1
	object_event 10,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonPokecenterBeautyText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonPokecenterLinkReceptionistText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, CeladonPokecenterChanseyText, -1

	object_const_def
	const CELADONPOKECENTER_NURSE
	const CELADONPOKECENTER_GENTLEMAN
	const CELADONPOKECENTER_BEAUTY
	const CELADONPOKECENTER_LINK_RECEPTIONIST
	const CELADONPOKECENTER_CHANSEY


CeladonPokecenterBenchGuyScript:
	jumpthistext

	text "If I had a Bike,"
	line "I would go to"
	cont "Cycling Road!"
	done

CeladonPokecenterGentlemanText:
	text "# Flute awakens"
	line "#mon with a"
	cont "sound that only"
	cont "they can hear!"
	done

CeladonPokecenterBeautyText:
	text "I rode uphill on"
	line "Cycling Road from"
	cont "Fuchsia!"
	done

CeladonPokecenterLinkReceptionistText:
	; TODO(yellow): link battles/trades are on PC's Pokecenter 2F (not reachable yet)
	text "Welcome to the"
	line "Cable Club!"

	para "This area is"
	line "reserved for 2"
	cont "friends who are"
	cont "linked by cable."
	done

CeladonPokecenterChanseyText:
	text "Chansey: Chaaan"
	line "sey!"
	done
