; Yellow story constants for area 1 (Pallet, Viridian, Pewter, Routes 1/2/22).

; Yellow's wRivalStarter values (see engine/events/yellow/area1.asm)
DEF RIVAL_STARTER_JOLTEON  EQU 1
DEF RIVAL_STARTER_FLAREON  EQU 2
DEF RIVAL_STARTER_VAPOREON EQU 3

; wPalletTownSceneID
	const_def
	const SCENE_PALLETTOWN_OAK_STOPS_PLAYER ; 0: Oak stops you at the north exit
	const SCENE_PALLETTOWN_NOOP             ; 1

; wOaksLabSceneID
	const_def
	const SCENE_OAKSLAB_DEFAULT          ; 0
	const SCENE_OAKSLAB_OAK_ENTERS       ; 1: set by Pallet Town as Oak leads you in
	const SCENE_OAKSLAB_CANT_LEAVE       ; 2: Oak asked you to take the ball
	const SCENE_OAKSLAB_RIVAL_CHALLENGE  ; 3: got Pikachu; Blue battles you at the exit
	const SCENE_OAKSLAB_NOOP             ; 4

; wViridianCitySceneID
	const_def
	const SCENE_VIRIDIANCITY_DEFAULT       ; 0: sleepy old man blocks the west exit
	const SCENE_VIRIDIANCITY_AFTER_POKEDEX ; 1: old man's catching demo on the way north
	const SCENE_VIRIDIANCITY_NOOP          ; 2

; wViridianMartSceneID
	const_def
	const SCENE_VIRIDIANMART_OAKS_PARCEL ; 0: clerk hands you Oak's Parcel
	const SCENE_VIRIDIANMART_NOOP        ; 1

; wRoute22SceneID
	const_def
	const SCENE_ROUTE22_DEFAULT ; 0
	const SCENE_ROUTE22_NOOP    ; 1

; wRoute22GateSceneID
	const_def
	const SCENE_ROUTE22GATE_DEFAULT ; 0: guard checks the Boulder Badge
	const SCENE_ROUTE22GATE_NOOP    ; 1

; wPewterCitySceneID
	const_def
	const SCENE_PEWTERCITY_DEFAULT ; 0: the gym kid stops you at the east exit
	const SCENE_PEWTERCITY_NOOP    ; 1

; wMuseum1FSceneID
	const_def
	const SCENE_MUSEUM1F_TICKET ; 0: the clerk asks for the entrance fee
	const SCENE_MUSEUM1F_NOOP   ; 1
