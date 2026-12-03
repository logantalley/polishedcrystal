; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
Colosseum_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event  5,  4, BGEVENT_READ, ColosseumHiddenCableClubRightGameboyScript
	bg_event  4,  4, BGEVENT_READ, ColosseumHiddenCableClubLeftGameboyScript

	def_object_events
	object_event  2,  2, SPRITE_RED, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ColosseumOpponentText, -1

	object_const_def
	const COLOSSEUM_OPPONENT

; yellow: Colosseum_Script also calls: TradeCenter_Script

ColosseumHiddenCableClubRightGameboyScript:
; TODO(yellow): hidden event CableClubRightGameboy, ANY_FACING
	end

ColosseumHiddenCableClubLeftGameboyScript:
; TODO(yellow): hidden event CableClubLeftGameboy, ANY_FACING
	end

ColosseumOpponentText:
	text "!"
	done
