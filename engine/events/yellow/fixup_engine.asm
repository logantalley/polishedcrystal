; Wave-4 engine fixups for the Yellow port.

YellowIsTowerGhostMarowak:
; Return z if the wild battle is against the ghost Marowak on Pokémon Tower 6F
; (Yellow's RESTLESS_SOUL check in ItemUseBall: the ball always misses).
	ld a, [wMapGroup]
	cp GROUP_POKEMON_TOWER_6F
	ret nz
	ld a, [wMapNumber]
	cp MAP_POKEMON_TOWER_6F
	ret nz
	ld a, [wEnemyMonSpecies]
	cp LOW(MAROWAK)
	ret
