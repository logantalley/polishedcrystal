RockTunnelPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, ROUTE_10, 1
	warp_event  4,  7, ROUTE_10, 1

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_LEFT, RockTunnelPokecenterBenchGuyScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event  7,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RockTunnelPokecenterGentlemanText, -1
	object_event  2,  5, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RockTunnelPokecenterFisherText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RockTunnelPokecenterLinkReceptionistText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, RockTunnelPokecenterChanseyText, -1

	object_const_def
	const ROCKTUNNELPOKECENTER_NURSE
	const ROCKTUNNELPOKECENTER_GENTLEMAN
	const ROCKTUNNELPOKECENTER_FISHER
	const ROCKTUNNELPOKECENTER_LINK_RECEPTIONIST
	const ROCKTUNNELPOKECENTER_CHANSEY


RockTunnelPokecenterBenchGuyScript:
	jumpthistext

	text "I heard that"
	line "Ghosts haunt"
	cont "Lavender Town!"
	done

RockTunnelPokecenterGentlemanText:
	text "The element types"
	line "of #mon make"
	cont "them stronger"
	cont "than some types"
	cont "and weaker than"
	cont "others!"
	done

RockTunnelPokecenterFisherText:
	text "I sold a useless"
	line "Nugget for ¥5000!"
	done

RockTunnelPokecenterLinkReceptionistText:
	; TODO(yellow): link battles/trades are on PC's Pokecenter 2F (not reachable yet)
	text "Welcome to the"
	line "Cable Club!"

	para "This area is"
	line "reserved for 2"
	cont "friends who are"
	cont "linked by cable."
	done

RockTunnelPokecenterChanseyText:
	text "Chansey: Chaaan"
	line "sey!"
	done
