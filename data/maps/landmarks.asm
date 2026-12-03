MACRO landmark
; x, y, name
	db \1 + 8, \2 + 16
	dw \3
ENDM

Landmarks:
	table_width 4
	landmark  -8, -16, SpecialMapName
	landmark  52, 100, PalletTownName
	landmark  52,  88, Route1Name
	landmark  52,  76, ViridianCityName
	landmark  52,  68, Route2Name
	landmark  52,  60, ViridianForestName
	landmark  52,  44, PewterCityName
	landmark  64,  44, Route3Name
	landmark  76,  44, MtMoonName
	landmark  92,  44, Route4Name
	landmark 108,  44, CeruleanCityName
	landmark 100,  36, CeruleanCaveName
	landmark 108,  36, Route24Name
	landmark 124,  28, Route25Name
	landmark 140,  28, CeruleanCapeName
	landmark 108,  52, Route5Name
	landmark 114,  66, UndergroundPathName
	landmark 108,  68, Route6Name
	landmark 108,  76, VermilionCityName
	landmark 116,  68, DiglettsCaveName
	landmark  96,  60, Route7Name
	landmark 124,  60, Route8Name
	landmark 124,  44, Route9Name
	landmark 140,  52, Route10Name
	landmark 140,  44, RockTunnelName
	landmark 148,  52, PowerPlantName
	landmark 140,  60, LavenderTownName
	landmark  84,  60, CeladonCityName
	landmark 108,  60, SaffronCityName
	landmark 124,  76, Route11Name
	landmark 140,  76, Route12Name
	landmark 132,  92, Route13Name
	landmark 124, 100, Route14Name
	landmark 108, 108, Route15Name
	landmark  68,  60, Route16Name
	landmark  76,  88, Route17Name
	landmark  80, 108, Route18Name
	landmark  92, 108, FuchsiaCityName
	landmark  92, 100, SafariZoneName
	landmark  92, 120, Route19Name
	landmark  80, 132, Route20Name
	landmark  68, 132, SeafoamIslandsName
	landmark  52, 132, CinnabarIslandName
	landmark  50, 130, PokemonMansionName
	landmark  52, 116, Route21Name
	landmark  40,  76, Route22Name
	landmark  28,  76, PokemonLeagueName
	landmark  28,  64, Route23Name
	landmark  28,  52, VictoryRoadName
	landmark  28,  36, IndigoPlateauName
	landmark  54, 134, CinnabarLabName
	assert_table_length NUM_LANDMARKS

PowerPlantName:        rawchar "Power Plant@"
PalletTownName:        rawchar "Pallet Town@"
ViridianCityName:      rawchar "Viridian¯City@"
PewterCityName:        rawchar "Pewter City@"
CeruleanCityName:      rawchar "Cerulean¯City@"
LavenderTownName:      rawchar "Lavender¯Town@"
VermilionCityName:     rawchar "Vermilion¯City@"
CeladonCityName:       rawchar "Celadon¯City@"
SaffronCityName:       rawchar "Saffron¯City@"
FuchsiaCityName:       rawchar "Fuchsia¯City@"
CinnabarIslandName:    rawchar "Cinnabar¯Island@"
PokemonLeagueName:     rawchar "Pokémon¯League Gate@"
VictoryRoadName:       rawchar "Victory¯Road@"
IndigoPlateauName:     rawchar "Indigo¯Plateau@"
MtMoonName:            rawchar "Mt.Moon@"
RockTunnelName:        rawchar "Rock Tunnel@"
SafariZoneName:        rawchar "Safari Zone@"
SeafoamIslandsName:    rawchar "Seafoam¯Islands@"
PokemonMansionName:    rawchar "Pokémon¯Mansion@"
CeruleanCaveName:      rawchar "Cerulean¯Cave@"
CeruleanCapeName:      rawchar "Cerulean¯Cape@"
Route1Name:            rawchar "Route 1@"
Route2Name:            rawchar "Route 2@"
Route3Name:            rawchar "Route 3@"
Route4Name:            rawchar "Route 4@"
Route5Name:            rawchar "Route 5@"
Route6Name:            rawchar "Route 6@"
Route7Name:            rawchar "Route 7@"
Route8Name:            rawchar "Route 8@"
Route9Name:            rawchar "Route 9@"
Route10Name:           rawchar "Route 10@"
Route11Name:           rawchar "Route 11@"
Route12Name:           rawchar "Route 12@"
Route13Name:           rawchar "Route 13@"
Route14Name:           rawchar "Route 14@"
Route15Name:           rawchar "Route 15@"
Route16Name:           rawchar "Route 16@"
Route17Name:           rawchar "Route 17@"
Route18Name:           rawchar "Route 18@"
Route19Name:           rawchar "Route 19@"
Route20Name:           rawchar "Route 20@"
Route21Name:           rawchar "Route 21@"
Route22Name:           rawchar "Route 22@"
Route23Name:           rawchar "Route 23@"
Route24Name:           rawchar "Route 24@"
Route25Name:           rawchar "Route 25@"
ViridianForestName:    rawchar "Viridian¯Forest@"
DiglettsCaveName:      rawchar "Diglett's¯Cave@"
UndergroundPathName:   rawchar "Underground¯Path@"
CinnabarLabName:       rawchar "Pokémon¯Lab@"
SpecialMapName:        rawchar "?@"
