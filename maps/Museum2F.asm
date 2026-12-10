Museum2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Museum2F.asm"

	def_coord_events

	def_bg_events
	bg_event 11,  2, BGEVENT_JUMPTEXT, .SpaceShuttleSignText ; TEXT_MUSEUM2F_SPACE_SHUTTLE_SIGN
	bg_event  2,  5, BGEVENT_JUMPTEXT, .MoonStoneSignText ; TEXT_MUSEUM2F_MOON_STONE_SIGN

	def_object_events
	object_event 1, 7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .YoungsterText, -1 ; TEXT_MUSEUM2F_YOUNGSTER
	object_event 0, 5, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GrampsText, -1 ; TEXT_MUSEUM2F_GRAMPS
	object_event 7, 5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ScientistText, -1 ; TEXT_MUSEUM2F_SCIENTIST
	object_event 11, 5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BrunetteGirlText, -1 ; TEXT_MUSEUM2F_BRUNETTE_GIRL
	object_event 12, 5, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .HikerScript, -1 ; TEXT_MUSEUM2F_HIKER

.YoungsterText:
	text "MOON STONE?"
	para "What's so special"
	line "about it?"
	done

.GrampsText:
	text "July 20, 1969!"
	para "The 1st lunar"
	line "landing!"
	para "I bought a color"
	line "TV to watch it!"
	done

.ScientistText:
	text "We have a space"
	line "exhibit now."
	done

.BrunetteGirlText:
	text "I want a PIKACHU!"
	line "It's so cute!"
	para "I asked my Daddy"
	line "to catch me one!"
	done

.HikerScript:
	getpikahappy
	iffalse_jumptextfaceplayer .HikerPromiseText
	ifless 101, .Untamed
	jumptextfaceplayer .HikerAttachedText

.Untamed:
	jumptextfaceplayer .HikerUntamedText

.HikerPromiseText:
	text "Yeah, a PIKACHU"
	line "soon, I promise!"
	done

.HikerUntamedText:
	text "Your PIKACHU looks"
	line "untamed."
	cont "May I have it for"
	cont "my daughter?"
	done

.HikerAttachedText:
	text "I'd like to get"
	line "that PIKACHU off"
	cont "you, but it's too"
	cont "attached to you."
	done

.SpaceShuttleSignText:
	text "SPACE SHUTTLE"
	line "COLUMBIA"
	done

.MoonStoneSignText:
	text "Meteorite that"
	line "fell on MT.MOON."
	cont "(MOON STONE?)"
	done
