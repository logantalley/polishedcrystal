LoadWildMonData:
	call _GrassWildmonLookup
	call .get_rate
	ld [wGrassEncounterRate], a
	call _WaterWildmonLookup
	call .get_rate
	ld [wWaterEncounterRate], a
	ret

.get_rate:
	ld a, 0 ; no-optimize a = 0
	ret nc
	inc hl
	inc hl
	ld a, [hl]
	ret

GetWildLocations:
; Writes to wDexAreaMons. Assumes we're in the correct WRAM bank for this.
; Parameters: e = type, d = region, c = species, b = form.
	ld a, e
	cp DEXAREA_SURFING
	ld hl, KantoWaterWildMons
	jr z, .got_wild_table_type
	ld hl, KantoGrassWildMons
.got_wild_table_type
	cp DEXAREA_SURFING

	; Set a to total mons per map (and per time for grass), e to start of
	; surf/grass mon list itself, d to mons struct size.
	jr nz, .grass_vars
	ld a, NUM_WATERMON
	lb de, WATER_WILDDATA_LENGTH, 4 ; 4 = first surf species (3=level)
	jr .got_vars

.grass_vars
	ld a, 4 - NUM_GRASSMON * 3 ; 4 = first morning species (3=level)
	inc e
.loop
	add NUM_GRASSMON * 3
	dec e
	jr nz, .loop
	ld e, a
	ld d, GRASS_WILDDATA_LENGTH
	ld a, NUM_GRASSMON
.got_vars
	and a ; set nonzero flag
.findmon_outer_loop
	push af
	ld a, [hl]
	inc a
	jr nz, .more_wildmons
	pop af
	ret z
	scf
	ret

.more_wildmons
	pop af
	push de
	push af
	push hl
	ld d, 0
	add hl, de
	ld d, a
.findmon_inner_loop
	; Compare species
	ld a, [hli]
	cp c
	ld a, [hli]
	inc hl
	jr nz, .findmon_next

	call DexCompareWildForm
	jr nz, .findmon_next

.found_species
	pop hl
	ld a, [hli]
	ld d, a
	ld a, [hld]
	ld e, a
	ld a, -1
	farcall Pokedex_SetWildLandmark
	pop af
	ld d, a
	xor a ; set zero flag to mark at least one capture
	ld a, d
	jr .findmon_next_outer

.findmon_next
	dec d
	jr nz, .findmon_inner_loop
	pop hl
	pop af
.findmon_next_outer
	pop de
	push de
	ld e, d
	ld d, 0
	add hl, de
	pop de
	jr .findmon_outer_loop

TryWildEncounter::
; Try to trigger a wild encounter.
	; Do this first, because this affects some abilities messing with encounter rate
	call ChooseWildEncounter
	jr nz, .no_battle
	call .EncounterRate
	jr nc, .no_battle
	call CheckRepelEffect
	jr nc, .no_battle
	xor a
	ret

.no_battle
	xor a ; BATTLETYPE_NORMAL
	ld [wTempWildMonSpecies], a
	ld [wBattleType], a
	ld a, 1
	and a
	ret

.EncounterRate:
	call GetMapEncounterRate
	call ApplyMusicEffectOnEncounterRate
	call ApplyCleanseTagEffectOnEncounterRate
	call SetBattlerLevel
	call ApplyAbilityEffectsOnEncounterMon
	call Random
	cp b
	ret

GetMapEncounterRate:
	call CheckOnWater
	ld a, [wWaterEncounterRate]
	jr z, .ok
	ld a, [wGrassEncounterRate]
.ok
	ld b, a
	ret

ApplyMusicEffectOnEncounterRate::
; Pokemon March and Ruins of Alph signal double encounter rate.
; Pokemon Lullaby halves encounter rate.
	ld a, [wMapMusic]
	cp MUSIC_POKEMON_MARCH
	jr z, .double
	cp MUSIC_RUINS_OF_ALPH_RADIO
	jr z, .double
	cp MUSIC_POKEMON_LULLABY
	ret nz
	srl b
	ret

.double
	sla b
	ret

ApplyCleanseTagEffectOnEncounterRate::
; Cleanse Tag halves encounter rate.
	ld a, [wPartyCount]
	and a
	ret z
	ld hl, wPartyMon1Item
	ld de, PARTYMON_STRUCT_LENGTH
	ld c, a
.loop
	ld a, [hl]
	cp CLEANSE_TAG
	jr z, .cleansetag
	add hl, de
	dec c
	jr nz, .loop
	ret

.cleansetag
	srl b
	ret

SetBattlerLevel:
; Sets c to the level of the first nonfainted mon (to be sent first into wild fights)
	push bc
	ld hl, wPartyMon1HP
	ld bc, PARTYMON_STRUCT_LENGTH - 1
.loop
	ld a, [hli]
	or [hl]
	jr nz, .ok
	add hl, bc
	jr .loop

.ok
	pop bc
	; Set hl to level of said mon
rept 4
	dec hl
endr
	ld c, [hl]
	ret

ChooseWildEncounter:
	ld c, $ff
_ChooseWildEncounter:
	push bc
	call SetBadgeBaseLevel
	call LoadWildMonDataPointer
	pop bc
	jmp nc, .nowildbattle
	xor a ; BATTLETYPE_NORMAL
	ld [wBattleType], a

	inc hl ; skip map group
	inc hl ; skip map number
	inc hl ; skip encounter chance
	push bc
	call CheckOnWater
	pop bc
	ld de, WaterMonProbTable
	ld b, NUM_WATERMON
	jr z, .got_table
	call GetTimeOfDayNotEve
	push bc
	ld bc, NUM_GRASSMON * 3
	rst AddNTimes
	pop bc
	ld de, GrassMonProbTable
	ld b, NUM_GRASSMON

.got_table
	; Check if we want to force a type
	inc c
	jr z, .get_random_mon
	dec c

	; Check if we can actually encounter a valid species of the given type
	push de
	push hl
.force_loop
	inc hl ; We don't care about level
	ld a, [hli]
	ld [wCurSpecies], a
	ld a, [hli]
	ld [wCurForm], a
	push bc
	push hl
	call GetBaseData
	pop hl
	pop bc
	ld a, [wBaseType1]
	cp c
	jr z, .can_force_type
	ld a, [wBaseType2]
	cp c
	jr z, .can_force_type
	dec b
	jr nz, .force_loop
	ld c, $ff
.can_force_type
	inc c
	pop hl
	pop de
.get_random_mon
	dec c
	push hl ; wild mon data pointer

; Roll [0, 100) normally, or [LONG_GRASS_BIAS, 100) in long grass for more rare encounters.
	ld a, [wPlayerTileCollision]
	cp COLL_LONG_GRASS
	ld a, 100 - LONG_GRASS_BIAS
	ld b, LONG_GRASS_BIAS
	jr z, .got_prob_params
	add b ; a = 100
	ld b, 0
.got_prob_params
	call RandomRange
	add b

	ld b, -1
	ld h, d
	ld l, e
; This next loop chooses which mon to load up.
.prob_bracket_loop
	inc b
	cp [hl]
	inc hl
	jr nc, .prob_bracket_loop

	; At this point, b contains wildmon index to encounter.
	; Since each entry is 3 bytes, add b*3 to hl.
	ld a, b
	add b
	add b
	pop hl
	push hl
	add l
	ld l, a
	adc h
	sub l
	ld h, a

	; Get level
	ld a, [hli]
	ld b, a

	; Mons encountered while surfing sometimes get a minor level boost.
	push bc
	call CheckOnWater
	pop bc
	jr nz, .ok
	call Random
	cp 35 percent
	jr c, .ok
	inc b
	cp 65 percent
	jr c, .ok
	inc b
	cp 85 percent
	jr c, .ok
	inc b
	cp 95 percent
	jr c, .ok
	inc b
; Store the level
.ok
	ld a, b
	call AdjustLevelForBadges
	ld [wCurPartyLevel], a
	ld a, [hli]
	ld b, [hl]
	pop hl

	; Check if we're forcing type
	ld [wCurSpecies], a
	ld a, b
	ld [wCurForm], a
	ld a, [wCurSpecies]
	ld b, a

	push bc
	push hl
	call GetBaseData
	pop hl
	pop bc
	ld a, [wBaseType1]
	cp c
	jr z, .loadwildmon
	ld a, [wBaseType2]
	cp c
	jr z, .loadwildmon
	inc c
	jmp nz, .get_random_mon

.loadwildmon
	ld a, [wCurForm]
	ld [wWildMonForm], a
	ld a, b
	ld [wTempWildMonSpecies], a
	call IsAPokemon
	jr c, .nowildbattle

	call CheckGhostMap
	jr nc, .not_ghost
	ld a, SILPHSCOPE2
	ld [wCurKeyItem], a
	call CheckKeyItem
	jr c, .not_ghost
	ld a, BATTLETYPE_GHOST
	ld [wBattleType], a
.not_ghost

	xor a
	ret

.nowildbattle
	ld a, 1
	and a
	ret

INCLUDE "data/wild/probabilities.asm"

CheckRepelEffect::
; If there is no active Repel, there's no need to be here.
	ld a, [wRepelEffect]
	and a
	jr z, .encounter
	call SetBattlerLevel

	ld a, [wCurPartyLevel]
	cp c
.encounter
	ccf
	ret

ApplyAbilityEffectsOnEncounterMon:
; Consider making the abilities more useful in non-faithful
	call GetLeadAbility
	and a
	ret z
	ld hl, .AbilityEffects
	jmp BattleJumptable

.AbilityEffects:
	dbw ARENA_TRAP,    .ArenaTrap
	dbw FLASH_FIRE,    .FlashFire
	dbw HARVEST,       .Harvest
	dbw HUSTLE,        .Hustle
	dbw ILLUMINATE,    .Illuminate
	dbw INFILTRATOR,   .Infiltrator
	dbw INTIMIDATE,    .Intimidate
	dbw KEEN_EYE,      .KeenEye
	dbw LIGHTNING_ROD, .LightningRod
	dbw MAGNET_PULL,   .MagnetPull
	dbw NO_GUARD,      .NoGuard
	dbw PRESSURE,      .Pressure
	dbw QUICK_FEET,    .QuickFeet
	dbw STATIC,        .Static
	dbw STENCH,        .Stench
	dbw VITAL_SPIRIT,  .VitalSpirit
	dbw WHITE_SMOKE,   .WhiteSmoke
	dbw -1, -1

.ArenaTrap:
.Illuminate:
.NoGuard:
.double_encounter_rate
	sla b
	ret nc
	ld b, $ff
	ret

.Infiltrator:
.QuickFeet:
.Stench:
.WhiteSmoke:
.halve_encounter_rate
	srl b
.avoid_rate_underflow
	ld a, b
	and a
	ret nz
	ld b, 1
	ret

.Hustle:
.Pressure:
.VitalSpirit:
; Vanilla 3gen+: 50% to force upper bound in a level range
; Since we don't have level ranges, 50% to increase level by 1/8 (min 1)
	call Random
	add a
	ret c
	ld a, c
	rrca
	rrca
	inc a ; round x.5+ up
	rrca
	and %11111
	jr nz, .increased
	inc a
.increased
	cp MAX_LEVEL
	jr c, .got_increment
	ld a, MAX_LEVEL
.got_increment
	ld c, a
	ret

.Intimidate:
.KeenEye:
; Halve encounter rate if enemy is 5+ levels below leading nonfainted mon
	ld a, [wCurPartyLevel]
	add 5
	cp c
	ret nc
	jr .halve_encounter_rate

.FlashFire:
	push bc
	ld c, FIRE
	jr .force_wildtype
.Harvest:
	push bc
	ld c, GRASS
	jr .force_wildtype
.MagnetPull:
	push bc
	ld c, STEEL
	jr .force_wildtype
.LightningRod:
.Static:
	push bc
	ld c, ELECTRIC
.force_wildtype
	; Force type (if we can) 50% of the time
	call Random
	and 1
	call z, _ChooseWildEncounter
	pop bc
	ret

LoadWildMonDataPointer:
	call CheckOnWater
	jr z, _WaterWildmonLookup

_GrassWildmonLookup:
	ld hl, KantoGrassWildMons
	ld bc, GRASS_WILDDATA_LENGTH
	jr _NormalWildmonOK

_WaterWildmonLookup:
	ld hl, KantoWaterWildMons
	ld bc, WATER_WILDDATA_LENGTH
	; fallthrough

_NormalWildmonOK:
	call CopyCurrMapDE
	jr LookUpWildmonsForMapDE

CopyCurrMapDE:
	ld a, [wMapGroup]
	ld d, a
	ld a, [wMapNumber]
	ld e, a
	ret

LookUpWildmonsForMapDE:
.loop
	push hl
	ld a, [hl]
	inc a
	jr z, .nope
	ld a, d
	cp [hl]
	jr nz, .next
	inc hl
	ld a, e
	cp [hl]
	jr z, .yup

.next
	pop hl
	add hl, bc
	jr .loop

.nope
	pop hl
	and a
	ret

.yup
	pop hl
	scf
	ret

CheckGhostMap:
; Return carry if the current map has ghost encounters
; (BATTLETYPE_GHOST unless the player has the Silph Scope).
	ld hl, GhostMaps
	ld a, [wMapGroup]
	ld d, a
	ld a, [wMapNumber]
	ld e, a
.loop
	ld a, [hli]
	and a
	ret z
	cp d
	ld a, [hli]
	jr nz, .loop
	cp e
	jr nz, .loop
	scf
	ret

GhostMaps:
; Yellow: wild Pokémon in Pokémon Tower are unidentified Ghosts without the Silph Scope
	map_id POKEMON_TOWER_1F
	map_id POKEMON_TOWER_2F
	map_id POKEMON_TOWER_3F
	map_id POKEMON_TOWER_4F
	map_id POKEMON_TOWER_5F
	map_id POKEMON_TOWER_6F
	map_id POKEMON_TOWER_7F
	db 0 ; end

CheckOnWater:
	call GetPlayerStandingTile
	dec a ; cp WATER_TILE
	ret

GetTimeOfDayNotEve:
	ld a, [wTimeOfDay]
	cp EVE
	ret nz
	; Evening uses day encounters 60% of the time
	; and night encounters 40%.
	call Random
	cp 60 percent
	ld a, DAY
	ret c
	inc a ; NITE
	ret

SetBadgeBaseLevel:
	ld hl, wBadges
	ld b, wBadgesEnd - wBadges
	call CountSetBits
	ld hl, BadgeBaseLevels
	ld b, 0
	add hl, bc
	ld a, [hl]
	ld [wBadgeBaseLevel], a
	ret

INCLUDE "data/wild/badge_base_levels.asm"

AdjustLevelForBadges:
	cp MAX_LEVEL + 1
	ret c
	sub LEVEL_FROM_BADGES
	ld b, a
	ld a, [wBadgeBaseLevel]
	add b
; cap underflow at level 2
	cp 2
	jr c, .underflow
	cp MAX_LEVEL
	ret c
; cap overflow at level 99
	cp LEVEL_FROM_BADGES
	ld a, MAX_LEVEL - 1
	ret c
; cap overflow at level 2
.underflow
	ld a, 2
	ret

KantoGrassWildMons:
INCLUDE "data/wild/yellow_grass.asm"

KantoWaterWildMons:
INCLUDE "data/wild/yellow_water.asm"
