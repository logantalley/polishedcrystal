LavenderPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, LAVENDER_TOWN, 1
	warp_event  4,  7, LAVENDER_TOWN, 1

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_LEFT, LavenderPokecenterBenchGuyScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event  5,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderPokecenterGentlemanText, -1
	object_event 10,  5, SPRITE_TWIN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderPokecenterLittleGirlText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderPokecenterLinkReceptionistText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, LavenderPokecenterChanseyText, -1

	object_const_def
	const LAVENDERPOKECENTER_NURSE
	const LAVENDERPOKECENTER_GENTLEMAN
	const LAVENDERPOKECENTER_LITTLE_GIRL
	const LAVENDERPOKECENTER_LINK_RECEPTIONIST
	const LAVENDERPOKECENTER_CHANSEY


LavenderPokecenterBenchGuyScript:
	jumpthistext

	text "Cubone wear"
	line "skulls, right?"

	para "People will pay a"
	line "lot for one!"
	done

LavenderPokecenterGentlemanText:
	text "Team Rocket will"
	line "do anything for"
	cont "the sake of gold!"
	done

LavenderPokecenterLittleGirlText:
	text "I saw Cubone's"
	line "mother die trying"
	cont "to escape from"
	cont "Team Rocket!"
	done

LavenderPokecenterLinkReceptionistText:
	; TODO(yellow): link battles/trades are on PC's Pokecenter 2F (not reachable yet)
	text "Welcome to the"
	line "Cable Club!"

	para "This area is"
	line "reserved for 2"
	cont "friends who are"
	cont "linked by cable."
	done

LavenderPokecenterChanseyText:
	text "Chansey: Chaaan"
	line "sey!"
	done
