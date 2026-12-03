; Landmarks indexes (see data/maps/landmarks.asm)
	const_def
	const SPECIAL_MAP        ; 00
DEF KANTO_LANDMARK EQU const_value
	const PALLET_TOWN        ; 01
	const ROUTE_1            ; 02
	const VIRIDIAN_CITY      ; 03
	const ROUTE_2            ; 04
	const VIRIDIAN_FOREST    ; 05
	const PEWTER_CITY        ; 06
	const ROUTE_3            ; 07
	const MT_MOON            ; 08
	const ROUTE_4            ; 09
	const CERULEAN_CITY      ; 0a
	const CERULEAN_CAVE      ; 0b
	const ROUTE_24           ; 0c
	const ROUTE_25           ; 0d
	const CERULEAN_CAPE      ; 0e
	const ROUTE_5            ; 0f
	const UNDERGROUND_PATH   ; 10
	const ROUTE_6            ; 11
	const VERMILION_CITY     ; 12
	const DIGLETTS_CAVE      ; 13
	const ROUTE_7            ; 14
	const ROUTE_8            ; 15
	const ROUTE_9            ; 16
	const ROUTE_10           ; 17
	const ROCK_TUNNEL        ; 18
	const POWER_PLANT        ; 19
	const LAVENDER_TOWN      ; 1a
	const CELADON_CITY       ; 1b
	const SAFFRON_CITY       ; 1c
	const ROUTE_11           ; 1d
	const ROUTE_12           ; 1e
	const ROUTE_13           ; 1f
	const ROUTE_14           ; 20
	const ROUTE_15           ; 21
	const ROUTE_16           ; 22
	const ROUTE_17           ; 23
	const ROUTE_18           ; 24
	const FUCHSIA_CITY       ; 25
	const SAFARI_ZONE        ; 26
	const ROUTE_19           ; 27
	const ROUTE_20           ; 28
	const SEAFOAM_ISLANDS    ; 29
	const CINNABAR_ISLAND    ; 2a
	const POKEMON_MANSION    ; 2b
	const ROUTE_21           ; 2c
	const ROUTE_22           ; 2d
	const POKEMON_LEAGUE     ; 2e
	const ROUTE_23           ; 2f
	const VICTORY_ROAD       ; 30
	const INDIGO_PLATEAU     ; 31
	const CINNABAR_LAB       ; 32
DEF NUM_LANDMARKS EQU const_value
; no Orange Islands landmarks; kept for the Pokédex area region math
DEF SHAMOUTI_LANDMARK EQU NUM_LANDMARKS

; used in CaughtData
DEF LANDMARK_EVENT EQU $ff

; Regions
	const_def
	const JOHTO_REGION  ; 0
	const KANTO_REGION  ; 1
	const ORANGE_REGION ; 2
DEF NUM_REGIONS EQU const_value
