MACRO treemon_map
	map_id \1
	db  \2 ; treemon set
ENDM

TreeMonMaps:
	db -1

RockMonMaps:
	treemon_map ROUTE_19, TREEMON_SET_ROCK
	treemon_map VERMILION_CITY, TREEMON_SET_ROCK
	db -1
