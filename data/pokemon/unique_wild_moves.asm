MACRO unique_moves
	db \1 ; landmark
	if _NARG == 4
		dp \2, \3 ; species, form
		db \4 ; move
	else
		dp \2 ; species
		db \3 ; move
	endc
ENDM

; TODO: finish unique moves
UniqueWildMoves:
	; event mons (100% chance, see engine/battle/unique_wild_moves.asm)
	; wild mons
	unique_moves VIRIDIAN_FOREST,  PIKACHU,    DISARM_VOICE ; Sketch-breed move
	unique_moves MT_MOON,          0,          0
	unique_moves CERULEAN_CAVE,    MACHAMP,    METRONOME    ; RBY TM move
	unique_moves CERULEAN_CAVE,    GOLEM,      METRONOME    ; RBY TM move
	unique_moves CERULEAN_CAVE,    GENGAR,     METRONOME    ; RBY TM move
	unique_moves CERULEAN_CAVE,    ALAKAZAM,   METRONOME    ; RBY TM move
	unique_moves ROUTE_25,         POLIWHIRL,  METRONOME    ; RBY TM move
	unique_moves DIGLETTS_CAVE,    DUGTRIO,    SCREECH      ; Sw/Sh move
	unique_moves ROCK_TUNNEL,      ELECTABUZZ, METRONOME    ; RBY TM move
	unique_moves SAFARI_ZONE,      TANGELA,    LEECH_SEED   ; Dream World move (hub)
	unique_moves SAFARI_ZONE,      TAUROS,     STOMP        ; RBY move (east)
	unique_moves SAFARI_ZONE,      PINSIR,     SLASH        ; RBY move (north)
	unique_moves SAFARI_ZONE,      KANGASKHAN, 0            ; (west)
	unique_moves SEAFOAM_ISLANDS,  JYNX,       METRONOME    ; RBY TM move
	unique_moves POKEMON_MANSION,  WEEZING,    CRUNCH       ; Prism tutor move
	unique_moves POKEMON_MANSION,  RAPIDASH,   NASTY_PLOT   ; Prism tutor move
	unique_moves VICTORY_ROAD,     0,          0
	unique_moves ROUTE_23,         GYARADOS,   POWER_WHIP   ; Sw/Sh TR move
	db -1
