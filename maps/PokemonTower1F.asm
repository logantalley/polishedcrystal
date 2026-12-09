PokemonTower1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/PokemonTower1F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 15, 13, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ReceptionistText, -1 ; TEXT_POKEMONTOWER1F_RECEPTIONIST
	object_event 6, 8, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedWomanText, -1 ; TEXT_POKEMONTOWER1F_MIDDLE_AGED_WOMAN
	object_event 8, 12, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BaldingGuyText, -1 ; TEXT_POKEMONTOWER1F_BALDING_GUY
	object_event 13, 7, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GirlText, -1 ; TEXT_POKEMONTOWER1F_GIRL
	object_event 17, 7, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ChannelerText, -1 ; TEXT_POKEMONTOWER1F_CHANNELER

.ReceptionistText:
	text "POKéMON TOWER was"
	line "erected in the"
	cont "memory of POKéMON"
	cont "that had died."
	done

.MiddleAgedWomanText:
	text "Did you come to"
	line "pay respects?"
	cont "Bless you!"
	done

.BaldingGuyText:
	text "I came to pray"
	line "for my CLEFAIRY."
	para "Sniff! I can't"
	line "stop crying..."
	done

.GirlText:
	text "My GROWLITHE..."
	line "Why did you die?"
	done

.ChannelerText:
	text "I am a CHANNELER!"
	line "There are spirits"
	cont "up to mischief!"
	done
