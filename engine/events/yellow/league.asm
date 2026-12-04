IndigoPlateauResetLeagueScript::
; Yellow's ResetEventRange INDIGO_PLATEAU_EVENTS_START, EVENT_LANCES_ROOM_LOCK_DOOR
; plus the Elite Four rooms' scene variables. Run by the Indigo Plateau lobby
; on entry (Yellow: only if the challenge started; clearing is the same) and
; by the Hall of Fame (which also clears EVENT_BEAT_CHAMPION_RIVAL).
	clearevent EVENT_BEAT_LORELEIS_ROOM_TRAINER_0
	clearevent EVENT_AUTOWALKED_INTO_LORELEIS_ROOM
	clearevent EVENT_BEAT_BRUNOS_ROOM_TRAINER_0
	clearevent EVENT_AUTOWALKED_INTO_BRUNOS_ROOM
	clearevent EVENT_BEAT_AGATHAS_ROOM_TRAINER_0
	clearevent EVENT_AUTOWALKED_INTO_AGATHAS_ROOM
	clearevent EVENT_BEAT_LANCES_ROOM_TRAINER_0
	clearevent EVENT_BEAT_LANCE
	clearevent EVENT_LANCES_ROOM_LOCK_DOOR
	setmapscene LORELEIS_ROOM, SCENE_LORELEISROOM_DEFAULT
	setmapscene BRUNOS_ROOM, SCENE_BRUNOSROOM_DEFAULT
	setmapscene AGATHAS_ROOM, SCENE_AGATHASROOM_DEFAULT
	setmapscene LANCES_ROOM, SCENE_LANCESROOM_DEFAULT
	setmapscene CHAMPIONS_ROOM, SCENE_CHAMPIONSROOM_PLAYER_ENTERS
	end
