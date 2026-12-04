MACRO fishgroup
; mon chance, mon+item chance, old rod, good rod, super rod
	db \1, \2
	dw \3, \4, \5
ENDM

FishGroups:
; entries correspond to FISHGROUP_* constants
	table_width FISHGROUP_DATA_LENGTH
INCLUDE "data/wild/yellow_fish_groups.asm"
	assert_table_length NUM_FISHGROUPS

MACRO fishentry
; % chance, species, level
	db \1
	if _NARG == 4
		dp \2, \3
		shift
	else
		dp \2
	endc
	db \3
ENDM

INCLUDE "data/wild/yellow_fish.asm"
