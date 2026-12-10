; Yellow's slot chances (out of 256), for grass and water alike:
; each entry is the cumulative chance minus 1, the highest roll for its slot.
DEF wild_chance_total = 0
MACRO wild_chance
	DEF wild_chance_total += \1
	db wild_chance_total - 1
ENDM

WildMonProbTable:
	table_width 1
	wild_chance 51 ; 19.9%
	wild_chance 51 ; 19.9%
	wild_chance 39 ; 15.2%
	wild_chance 25 ;  9.8%
	wild_chance 25 ;  9.8%
	wild_chance 25 ;  9.8%
	wild_chance 13 ;  5.1%
	wild_chance 13 ;  5.1%
	wild_chance 11 ;  4.3%
	wild_chance  3 ;  1.2%
	assert_table_length NUM_WILDMONS
	ASSERT wild_chance_total == 256, "WildMonProbTable sums to {d:wild_chance_total}, not 256"
