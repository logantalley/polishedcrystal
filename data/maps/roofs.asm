MapGroupRoofs:
; entries correspond to map groups
; values are indexes for LoadMapGroupRoof.Roofs
	table_width 1
	db -1             ; 0
	db -1             ; 1
	db -1             ; 2
	db -1             ; 3
	db -1             ; 4
	db -1             ; 5
	db -1             ; 6
	db ROOF_NEW_BARK  ; 7 (Route 26)
	db -1             ; 8
	db -1             ; 9
	db -1             ; 10
	db -1             ; 11
	db -1             ; 12
	db -1             ; 13
	db -1             ; 14
	db -1             ; 15
	db -1             ; 16
	db ROOF_NEW_BARK  ; 17 (Route 27)
	assert_table_length NUM_MAP_GROUPS + 1
