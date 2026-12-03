; LEVEL_FROM_BADGES + N will become
; BadgeBaseLevels[CountSetBits(wBadges)] + N

BadgeBaseLevels:
	table_width 1
	db  4 ; 0 badges
	db 10 ; 1 badge  (Boulder)
	db 16 ; 2 badges (Cascade)
	db 22 ; 3 badges (Thunder)
	db 28 ; 4 badges (Rainbow)
	db 34 ; 5 badges (Soul)
	db 40 ; 6 badges (Marsh)
	db 46 ; 7 badges (Volcano)
	db 52 ; 8 badges (Earth)
	assert_table_length NUM_BADGES + 1
