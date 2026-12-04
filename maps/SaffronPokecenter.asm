SaffronPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, SAFFRON_CITY, 7
	warp_event  4,  7, SAFFRON_CITY, 7

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_LEFT, SaffronPokecenterBenchGuyScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event  5,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronPokecenterBeautyText, -1
	object_event  8,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronPokecenterGentlemanText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronPokecenterLinkReceptionistText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, SaffronPokecenterChanseyText, -1

	object_const_def
	const SAFFRONPOKECENTER_NURSE
	const SAFFRONPOKECENTER_BEAUTY
	const SAFFRONPOKECENTER_GENTLEMAN
	const SAFFRONPOKECENTER_LINK_RECEPTIONIST
	const SAFFRONPOKECENTER_CHANSEY

SaffronPokecenterBenchGuyScript:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptext SaffronPokecenterBenchGuyTeamRocketTookOffText
	jumptext SaffronPokecenterBenchGuyEliteFourText

SaffronPokecenterBeautyText:
	text "#mon growth"
	line "rates differ from"
	cont "specie to specie."
	done

SaffronPokecenterGentlemanText:
	text "Silph Co. is very"
	line "famous. That's"
	cont "why it attracted"
	cont "Team Rocket!"
	done

SaffronPokecenterLinkReceptionistText:
	; Yellow CableClubNPC without a link partner (PC's link rooms are on
	; Pokecenter 2F, which Yellow's centers lack)
	text "Welcome to the"
	line "Cable Club!"

	para "Please come again!"
	done

SaffronPokecenterChanseyText:
	text "Chansey: Chaaan"
	line "sey!"
	done

SaffronPokecenterBenchGuyEliteFourText:
	text "It would be great"
	line "if the Elite Four"
	cont "came and stomped"
	cont "Team Rocket!"
	done

SaffronPokecenterBenchGuyTeamRocketTookOffText:
	text "Team Rocket took"
	line "off! We can go"
	cont "out safely again!"
	cont "That's great!"
	done
