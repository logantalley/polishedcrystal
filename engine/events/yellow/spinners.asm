; Yellow spinner (arrow) tiles: Viridian Gym and the Rocket Hideout B2F/B3F.
;
; Yellow drives these from each map's script: when the player stands on an arrow
; tile, a per-tile run-length path is fed to the simulated joypad (read back to
; front) and the player spins along it. This ports that table-driven design:
;
; - Each map's table (below) lists `spinner_arrow x, y, path` entries; each path is
;   Yellow's list of (direction, steps) pairs in Yellow's order, with the
;   direction already converted to a `movement_turn_in_*` byte.
; - `special YellowSpinnerArrow` looks up the current map and the player's
;   position. If they are on an arrow, it writes the path (reversed, like Yellow's
;   joypad buffer) into wMovementBuffer as spinning steps and sets hScriptVar to
;   TRUE; otherwise hScriptVar is FALSE.
;
; How a map uses it (see maps/RocketHideoutB2F.asm):
;   1. Add its table here and an entry in YellowSpinnerMaps.
;   2. Add `coord_event x, y, SCENE_ALWAYS, <Map>SpinnerScript` for every arrow
;      (the same coordinates as the table).
;   3. <Map>SpinnerScript:
;          special YellowSpinnerArrow
;          iffalse .done
;          playsound SFX_SQUEAK
;          applymovement PLAYER, wMovementBuffer
;      .done
;          end

MACRO spinner_arrow
	db \1, \2 ; x, y
	dw \3 ; path
ENDM

YellowSpinnerArrow::
	xor a
	ldh [hScriptVar], a
	ld a, [wMapGroup]
	ld d, a
	ld a, [wMapNumber]
	ld e, a
	ld hl, YellowSpinnerMaps
.map_loop
	ld a, [hli]
	and a
	ret z
	cp d
	ld a, [hli]
	jr nz, .next_map
	cp e
	jr z, .found_map
.next_map
	inc hl
	inc hl
	jr .map_loop

.found_map
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wPlayerMapX]
	sub 4
	ld d, a
	ld a, [wPlayerMapY]
	sub 4
	ld e, a
.coord_loop
	ld a, [hli]
	cp -1
	ret z
	cp d
	ld a, [hli]
	jr nz, .next_coord
	cp e
	jr z, .found_coord
.next_coord
	inc hl
	inc hl
	jr .coord_loop

.found_coord
	ld a, [hli]
	ld h, [hl]
	ld l, a
	; c = number of (direction, steps) pairs
	ld c, 0
	push hl
.count_loop
	ld a, [hli]
	cp -1
	jr z, .counted
	inc hl
	inc c
	jr .count_loop
.counted
	pop hl
	ld de, wMovementBuffer
.pair_loop
	ld a, c
	and a
	jr z, .done
	dec c
	push hl
	ld a, c
	add a
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hli] ; movement
	ld b, [hl] ; steps
.step_loop
	ld [de], a
	inc de
	dec b
	jr nz, .step_loop
	pop hl
	jr .pair_loop

.done
	ld a, movement_step_end
	ld [de], a
	ld a, TRUE
	ldh [hScriptVar], a
	ret

YellowSpinnerMaps:
	map_id ROCKET_HIDEOUT_B2F
	dw YellowSpinner_RocketHideoutB2F
	map_id ROCKET_HIDEOUT_B3F
	dw YellowSpinner_RocketHideoutB3F
	map_id VIRIDIAN_GYM ; area 5 adds its coord events
	dw YellowSpinner_ViridianGym
	db 0 ; end

YellowSpinner_RocketHideoutB2F:
	spinner_arrow  4,  9, YellowSpinnerPath_RocketHideout2ArrowMovement1
	spinner_arrow  4, 11, YellowSpinnerPath_RocketHideout2ArrowMovement2
	spinner_arrow  4, 15, YellowSpinnerPath_RocketHideout2ArrowMovement3
	spinner_arrow  4, 16, YellowSpinnerPath_RocketHideout2ArrowMovement4
	spinner_arrow  4, 19, YellowSpinnerPath_RocketHideout2ArrowMovement1
	spinner_arrow  4, 22, YellowSpinnerPath_RocketHideout2ArrowMovement5
	spinner_arrow  5, 14, YellowSpinnerPath_RocketHideout2ArrowMovement6
	spinner_arrow  6, 22, YellowSpinnerPath_RocketHideout2ArrowMovement7
	spinner_arrow  6, 24, YellowSpinnerPath_RocketHideout2ArrowMovement8
	spinner_arrow  8,  9, YellowSpinnerPath_RocketHideout2ArrowMovement9
	spinner_arrow  8, 12, YellowSpinnerPath_RocketHideout2ArrowMovement10
	spinner_arrow  8, 15, YellowSpinnerPath_RocketHideout2ArrowMovement8
	spinner_arrow  8, 19, YellowSpinnerPath_RocketHideout2ArrowMovement9
	spinner_arrow  8, 23, YellowSpinnerPath_RocketHideout2ArrowMovement11
	spinner_arrow  9, 14, YellowSpinnerPath_RocketHideout2ArrowMovement12
	spinner_arrow  9, 22, YellowSpinnerPath_RocketHideout2ArrowMovement12
	spinner_arrow 10,  9, YellowSpinnerPath_RocketHideout2ArrowMovement13
	spinner_arrow 10, 10, YellowSpinnerPath_RocketHideout2ArrowMovement14
	spinner_arrow 10, 15, YellowSpinnerPath_RocketHideout2ArrowMovement15
	spinner_arrow 10, 17, YellowSpinnerPath_RocketHideout2ArrowMovement16
	spinner_arrow 10, 19, YellowSpinnerPath_RocketHideout2ArrowMovement17
	spinner_arrow 10, 25, YellowSpinnerPath_RocketHideout2ArrowMovement2
	spinner_arrow 11, 14, YellowSpinnerPath_RocketHideout2ArrowMovement18
	spinner_arrow 11, 16, YellowSpinnerPath_RocketHideout2ArrowMovement19
	spinner_arrow 11, 18, YellowSpinnerPath_RocketHideout2ArrowMovement12
	spinner_arrow 12,  9, YellowSpinnerPath_RocketHideout2ArrowMovement20
	spinner_arrow 12, 11, YellowSpinnerPath_RocketHideout2ArrowMovement21
	spinner_arrow 12, 13, YellowSpinnerPath_RocketHideout2ArrowMovement22
	spinner_arrow 12, 17, YellowSpinnerPath_RocketHideout2ArrowMovement23
	spinner_arrow 13, 10, YellowSpinnerPath_RocketHideout2ArrowMovement24
	spinner_arrow 13, 12, YellowSpinnerPath_RocketHideout2ArrowMovement25
	spinner_arrow 13, 16, YellowSpinnerPath_RocketHideout2ArrowMovement26
	spinner_arrow 13, 18, YellowSpinnerPath_RocketHideout2ArrowMovement27
	spinner_arrow 13, 19, YellowSpinnerPath_RocketHideout2ArrowMovement28
	spinner_arrow 13, 22, YellowSpinnerPath_RocketHideout2ArrowMovement29
	spinner_arrow 13, 23, YellowSpinnerPath_RocketHideout2ArrowMovement30
	spinner_arrow 14, 17, YellowSpinnerPath_RocketHideout2ArrowMovement31
	spinner_arrow 15, 16, YellowSpinnerPath_RocketHideout2ArrowMovement12
	spinner_arrow 16, 14, YellowSpinnerPath_RocketHideout2ArrowMovement32
	spinner_arrow 16, 16, YellowSpinnerPath_RocketHideout2ArrowMovement33
	spinner_arrow 16, 18, YellowSpinnerPath_RocketHideout2ArrowMovement34
	spinner_arrow 17, 10, YellowSpinnerPath_RocketHideout2ArrowMovement35
	spinner_arrow 17, 11, YellowSpinnerPath_RocketHideout2ArrowMovement36
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement1:
	db movement_turn_in_left, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement2:
	db movement_turn_in_right, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement3:
	db movement_turn_in_up, 4
	db movement_turn_in_right, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement4:
	db movement_turn_in_up, 4
	db movement_turn_in_right, 4
	db movement_turn_in_up, 1
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement5:
	db movement_turn_in_left, 2
	db movement_turn_in_up, 3
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement6:
	db movement_turn_in_down, 2
	db movement_turn_in_right, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement7:
	db movement_turn_in_up, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement8:
	db movement_turn_in_up, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement9:
	db movement_turn_in_left, 6
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement10:
	db movement_turn_in_up, 1
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement11:
	db movement_turn_in_left, 6
	db movement_turn_in_up, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement12:
	db movement_turn_in_down, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement13:
	db movement_turn_in_left, 8
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement14:
	db movement_turn_in_left, 8
	db movement_turn_in_up, 1
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement15:
	db movement_turn_in_left, 8
	db movement_turn_in_up, 6
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement16:
	db movement_turn_in_up, 2
	db movement_turn_in_right, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement17:
	db movement_turn_in_up, 2
	db movement_turn_in_right, 4
	db movement_turn_in_up, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement18:
	db movement_turn_in_down, 2
	db movement_turn_in_right, 4
	db movement_turn_in_down, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement19:
	db movement_turn_in_down, 2
	db movement_turn_in_right, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement20:
	db movement_turn_in_left, 10
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement21:
	db movement_turn_in_left, 10
	db movement_turn_in_up, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement22:
	db movement_turn_in_left, 10
	db movement_turn_in_up, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement23:
	db movement_turn_in_up, 2
	db movement_turn_in_right, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement24:
	db movement_turn_in_right, 1
	db movement_turn_in_down, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement25:
	db movement_turn_in_right, 1
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement26:
	db movement_turn_in_down, 2
	db movement_turn_in_right, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement27:
	db movement_turn_in_down, 2
	db movement_turn_in_left, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement28:
	db movement_turn_in_up, 2
	db movement_turn_in_right, 4
	db movement_turn_in_up, 2
	db movement_turn_in_left, 3
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement29:
	db movement_turn_in_down, 2
	db movement_turn_in_left, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement30:
	db movement_turn_in_left, 6
	db movement_turn_in_up, 4
	db movement_turn_in_left, 5
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement31:
	db movement_turn_in_up, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement32:
	db movement_turn_in_up, 1
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement33:
	db movement_turn_in_up, 3
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement34:
	db movement_turn_in_up, 5
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement35:
	db movement_turn_in_right, 1
	db movement_turn_in_down, 2
	db movement_turn_in_left, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout2ArrowMovement36:
	db movement_turn_in_left, 10
	db movement_turn_in_up, 2
	db movement_turn_in_left, 5
	db -1 ; end

YellowSpinner_RocketHideoutB3F:
	spinner_arrow 10, 13, YellowSpinnerPath_RocketHideout3ArrowMovement6
	spinner_arrow 10, 19, YellowSpinnerPath_RocketHideout3ArrowMovement1
	spinner_arrow 11, 18, YellowSpinnerPath_RocketHideout3ArrowMovement2
	spinner_arrow 12, 11, YellowSpinnerPath_RocketHideout3ArrowMovement3
	spinner_arrow 12, 17, YellowSpinnerPath_RocketHideout3ArrowMovement4
	spinner_arrow 12, 20, YellowSpinnerPath_RocketHideout3ArrowMovement5
	spinner_arrow 13, 16, YellowSpinnerPath_RocketHideout3ArrowMovement6
	spinner_arrow 14, 11, YellowSpinnerPath_RocketHideout3ArrowMovement7
	spinner_arrow 14, 15, YellowSpinnerPath_RocketHideout3ArrowMovement6
	spinner_arrow 14, 17, YellowSpinnerPath_RocketHideout3ArrowMovement8
	spinner_arrow 14, 19, YellowSpinnerPath_RocketHideout3ArrowMovement9
	spinner_arrow 15, 16, YellowSpinnerPath_RocketHideout3ArrowMovement7
	spinner_arrow 15, 18, YellowSpinnerPath_RocketHideout3ArrowMovement10
	spinner_arrow 16, 13, YellowSpinnerPath_RocketHideout3ArrowMovement11
	spinner_arrow 17, 12, YellowSpinnerPath_RocketHideout3ArrowMovement10
	spinner_arrow 18, 16, YellowSpinnerPath_RocketHideout3ArrowMovement12
	db -1 ; end

YellowSpinnerPath_RocketHideout3ArrowMovement6:
	db movement_turn_in_right, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout3ArrowMovement1:
	db movement_turn_in_right, 4
	db movement_turn_in_up, 4
	db movement_turn_in_right, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout3ArrowMovement2:
	db movement_turn_in_down, 4
	db movement_turn_in_right, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout3ArrowMovement3:
	db movement_turn_in_left, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout3ArrowMovement4:
	db movement_turn_in_right, 4
	db movement_turn_in_up, 2
	db movement_turn_in_right, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout3ArrowMovement5:
	db movement_turn_in_right, 4
	db movement_turn_in_up, 2
	db movement_turn_in_right, 2
	db movement_turn_in_up, 3
	db -1 ; end

YellowSpinnerPath_RocketHideout3ArrowMovement7:
	db movement_turn_in_right, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout3ArrowMovement8:
	db movement_turn_in_right, 4
	db movement_turn_in_up, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout3ArrowMovement9:
	db movement_turn_in_right, 4
	db movement_turn_in_up, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout3ArrowMovement10:
	db movement_turn_in_down, 4
	db -1 ; end

YellowSpinnerPath_RocketHideout3ArrowMovement11:
	db movement_turn_in_up, 2
	db -1 ; end

YellowSpinnerPath_RocketHideout3ArrowMovement12:
	db movement_turn_in_up, 1
	db -1 ; end

YellowSpinner_ViridianGym:
	spinner_arrow 19, 11, YellowSpinnerPath_ViridianGymArrowMovement1
	spinner_arrow 19,  1, YellowSpinnerPath_ViridianGymArrowMovement2
	spinner_arrow 18,  2, YellowSpinnerPath_ViridianGymArrowMovement3
	spinner_arrow 11,  2, YellowSpinnerPath_ViridianGymArrowMovement4
	spinner_arrow 16, 10, YellowSpinnerPath_ViridianGymArrowMovement5
	spinner_arrow  4,  6, YellowSpinnerPath_ViridianGymArrowMovement6
	spinner_arrow  5, 13, YellowSpinnerPath_ViridianGymArrowMovement7
	spinner_arrow  4, 14, YellowSpinnerPath_ViridianGymArrowMovement8
	spinner_arrow  0, 15, YellowSpinnerPath_ViridianGymArrowMovement9
	spinner_arrow  1, 15, YellowSpinnerPath_ViridianGymArrowMovement10
	spinner_arrow 13, 16, YellowSpinnerPath_ViridianGymArrowMovement11
	spinner_arrow 13, 17, YellowSpinnerPath_ViridianGymArrowMovement12
	db -1 ; end

YellowSpinnerPath_ViridianGymArrowMovement1:
	db movement_turn_in_up, 9
	db -1 ; end

YellowSpinnerPath_ViridianGymArrowMovement2:
	db movement_turn_in_left, 8
	db -1 ; end

YellowSpinnerPath_ViridianGymArrowMovement3:
	db movement_turn_in_down, 9
	db -1 ; end

YellowSpinnerPath_ViridianGymArrowMovement4:
	db movement_turn_in_right, 6
	db -1 ; end

YellowSpinnerPath_ViridianGymArrowMovement5:
	db movement_turn_in_down, 2
	db -1 ; end

YellowSpinnerPath_ViridianGymArrowMovement6:
	db movement_turn_in_down, 7
	db -1 ; end

YellowSpinnerPath_ViridianGymArrowMovement7:
	db movement_turn_in_right, 8
	db -1 ; end

YellowSpinnerPath_ViridianGymArrowMovement8:
	db movement_turn_in_right, 9
	db -1 ; end

YellowSpinnerPath_ViridianGymArrowMovement9:
	db movement_turn_in_up, 8
	db -1 ; end

YellowSpinnerPath_ViridianGymArrowMovement10:
	db movement_turn_in_up, 6
	db -1 ; end

YellowSpinnerPath_ViridianGymArrowMovement11:
	db movement_turn_in_left, 6
	db -1 ; end

YellowSpinnerPath_ViridianGymArrowMovement12:
	db movement_turn_in_left, 12
	db -1 ; end

