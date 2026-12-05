GetOvercastIndex::
; Some outdoor maps are randomly overcast each day.
; Yellow has no weather: no map is overcast (see data/maps/overcast_maps.asm).
	xor a ; NOT_OVERCAST
	ret

; PC's random overcast, kept for reference (unreachable)
	call CheckGenericOvercast
	cp GENERIC_OVERCAST
	ret z
	xor a ; NOT_OVERCAST
	ret

CheckGenericOvercast:
	; Skip indoor/cave/gate/dungeon environments
	ld a, [wEnvironment]
	cp FIRST_INDOOR_ENV
	jr nc, .not_overcast

	ld a, [wOvercastRandomDay]
	ld b, a
	ld a, [wCurDay]
	cp b
	ld [wOvercastRandomDay], a
	call nz, GenerateNewRandomOvercastMaps

	ld a, [wMapGroup]
	ld b, a
	ld a, [wMapNumber]
	ld c, a

	ld d, 4
	ld hl, wOvercastRandomMaps
.loop_overcast_maps
	ld a, [hli]
	ld [wOvercastCurIntensity], a
	ld a, [hli]
	cp NUM_MAP_GROUPS + 1
	jr nc, .aliased_group
	; normal group
	cp b
	jr nz, .skip_map
	ld a, [hli]
	cp c
	jr z, .overcast
	dec d
	jr nz, .loop_overcast_maps
	jr .not_overcast

.skip_map
	inc hl
	dec d
	jr nz, .loop_overcast_maps
	jr .not_overcast

.aliased_group
	push hl
	call GetAliasedGroup
.alias_loop
	ld a, [hli]
	cp -1
	jr z, .not_in_alias_group
	cp b
	jr nz, .check_next_alias_map
	ld a, [hli]
	cp c
	jr z, .found_map_in_alias
	jr .alias_loop

.check_next_alias_map
	inc hl
	jr .alias_loop

.found_map_in_alias
	pop hl
	jr .overcast

.not_in_alias_group
	pop hl
	inc hl ; skip map id
	dec d
	jr nz, .loop_overcast_maps
; fallthrough
.not_overcast
	xor a
	ret

.overcast
	ld a, GENERIC_OVERCAST
	ret

; @input: a = alias id
; @output: hl = aliased group pointer
GetAliasedGroup:
	push bc
	sub NUM_MAP_GROUPS + 1
	ld b, a
	ld hl, RandomAliasedOvercastMapGroups
.outer_loop
	ld a, b
	and a
	jr z, .found
	; consume bytes until we are past the terminator
.inner_loop
	ld a, [hli]
	inc a
	jr nz, .inner_loop
	dec b
	jr .outer_loop

.found
	pop bc
	ret

GenerateNewRandomOvercastMaps:
	ld bc, wOvercastRandomMaps

	assert wOvercastRandomMaps + 0 == wOvercastRandomMap1
	ld a, NUM_OVERCAST_MAPS
	ld de, RandomOvercastMaps
	call .GenerateNextOvercastMap

	assert wOvercastRandomMaps + 3 == wOvercastRandomMap2
	ld a, NUM_OVERCAST_MAPS
	ld de, RandomOvercastMaps
	call .GenerateNextOvercastMap

	assert wOvercastRandomMaps + 6 == wOvercastRandomMap3
	ld a, NUM_OVERCAST_MAPS
	ld de, RandomOvercastMaps
	call .GenerateNextOvercastMap

	assert wOvercastRandomMaps + 9 == wOvercastRandomMap4
	ld a, NUM_OVERCAST_MAPS
	ld de, RandomOvercastMaps
	; fallthrough

.GenerateNextOvercastMap:
	inc bc
	call RandomRange
	ld h, 0
	ld l, a
	add hl, hl
	add hl, de
	ld a, [hli]
	ld [bc], a ; map group
	inc bc
	ld a, [hli]
	ld [bc], a ; map number
	dec bc
	dec bc
	call GenerateRandomIntensity
	ld [bc], a ; intensity
	inc bc
	inc bc
	inc bc
	ret

GenerateRandomIntensity:
	call Random
	cp 50 percent
	jr c, .low_intensity
	cp (50 + 40) percent
	jr c, .medium_intensity
	ld a, OVERCAST_INTENSITY_THUNDERSTORM
	ret
.medium_intensity
	ld a, OVERCAST_INTENSITY_RAIN
	ret
.low_intensity
	ld a, OVERCAST_INTENSITY_OVERCAST
	ret

INCLUDE "data/maps/overcast_maps.asm"
