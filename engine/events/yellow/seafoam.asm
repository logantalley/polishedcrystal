YellowForceSurf::
; Yellow's ForceBikeOrSurf (wWalkBikeSurfState 2): landing in Seafoam's water
; from a hole (data/maps/force_bike_surf.asm)
	ld a, PLAYER_SURF
	jr YellowSetPlayerState

YellowForceWalk::
; Yellow's ForceBikeOrSurf (wWalkBikeSurfState 0): the B4F current ends on land
	ld a, PLAYER_NORMAL
YellowSetPlayerState:
	ld [wPlayerState], a
	jmp UpdatePlayerSprite
