GetOvercastIndex::
; Kanto has no weather: PC's overcast areas were all tuned to its own maps.
	xor a ; NOT_OVERCAST
	ret
