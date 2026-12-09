MapGroupRoofs:
; entries correspond to map groups
; values are indexes for LoadMapGroupRoof.Roofs
	table_width 1
	ds NUM_MAP_GROUPS + 1, -1 ; TODO: Yellow roofs (M7)
	assert_table_length NUM_MAP_GROUPS + 1
