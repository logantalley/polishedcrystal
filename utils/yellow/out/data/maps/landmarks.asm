; Landmarks (generated). x/y: PC town map pixels; reused from PC where the
; landmark already exists, else linearly mapped from Yellow's 16x16 grid.

Landmarks:
	table_width 4
	landmark  -8, -16, SpecialMapName
	landmark  52, 100, PalletTownName ; yellow grid (2, 11)
	landmark  52,  76, ViridianCityName ; yellow grid (2, 8)
	landmark  52,  44, PewterCityName ; yellow grid (2, 3)
	landmark 108,  44, CeruleanCityName ; yellow grid (10, 2)
	landmark 140,  60, LavenderTownName ; yellow grid (14, 5)
	landmark 108,  76, VermilionCityName ; yellow grid (10, 9)
	landmark  84,  60, CeladonCityName ; yellow grid (7, 5)
	landmark  92, 108, FuchsiaCityName ; yellow grid (8, 13)
	landmark  52, 132, CinnabarIslandName ; yellow grid (2, 15)
	landmark  28,  36, IndigoPlateauName ; yellow grid (0, 2)
	landmark 108,  60, SaffronCityName ; yellow grid (10, 5)
	landmark  52,  88, Route1Name ; yellow grid (2, 10)
	landmark  52,  68, Route2Name ; yellow grid (2, 6)
	landmark  64,  44, Route3Name ; yellow grid (4, 3)
	landmark  92,  44, Route4Name ; yellow grid (8, 2)
	landmark 108,  52, Route5Name ; yellow grid (10, 3)
	landmark 108,  68, Route6Name ; yellow grid (10, 8)
	landmark  96,  60, Route7Name ; yellow grid (8, 5)
	landmark 124,  60, Route8Name ; yellow grid (13, 5)
	landmark 124,  44, Route9Name ; yellow grid (13, 2)
	landmark 140,  52, Route10Name ; yellow grid (14, 4)
	landmark 124,  76, Route11Name ; yellow grid (12, 9)
	landmark 140,  76, Route12Name ; yellow grid (14, 9)
	landmark 132,  92, Route13Name ; yellow grid (13, 11)
	landmark 124, 100, Route14Name ; yellow grid (11, 12)
	landmark 108, 108, Route15Name ; yellow grid (10, 13)
	landmark  68,  60, Route16Name ; yellow grid (5, 5)
	landmark  76,  88, Route17Name ; yellow grid (4, 8)
	landmark  80, 108, Route18Name ; yellow grid (6, 13)
	landmark  92, 120, Route19Name ; yellow grid (6, 15)
	landmark  80, 132, Route20Name ; yellow grid (4, 15)
	landmark  52, 116, Route21Name ; yellow grid (2, 13)
	landmark  40,  76, Route22Name ; yellow grid (0, 8)
	landmark  28,  64, Route23Name ; yellow grid (0, 6)
	landmark 108,  36, Route24Name ; yellow grid (10, 1)
	landmark 124,  28, Route25Name ; yellow grid (11, 0)
	landmark  52,  60, ViridianForestName ; yellow grid (2, 4)
	landmark  81,  43, MountMoonName ; yellow grid (6, 2)
	landmark 140,  44, RockTunnelName ; yellow grid (14, 3)
	landmark 148,  52, PowerPlantName ; yellow grid (15, 4)
	landmark 125,  30, SeaCottageName ; yellow grid (12, 0)
	landmark 103,  92, SSAnneName ; yellow grid (9, 10)
	landmark  28,  52, VictoryRoadName ; yellow grid (0, 4)
	landmark  28,  76, PokemonLeagueName ; yellow grid (0, 2)
	landmark 114,  66, UndergroundPathName ; yellow grid (10, 5)
	landmark 146,  61, PokemonTowerName ; yellow grid (15, 5)
	landmark  92, 100, SafariZoneName ; yellow grid (8, 12)
	landmark  68, 132, SeafoamIslandsName ; yellow grid (5, 15)
	landmark  50, 130, PokemonMansionName ; yellow grid (2, 15)
	landmark 116,  68, DiglettsCaveName ; yellow grid (3, 4)
	landmark  89,  61, RocketHQName ; yellow grid (7, 5)
	landmark 110,  61, SilphCoName ; yellow grid (10, 5)
	landmark 100,  36, CeruleanCaveName ; yellow grid (9, 1)
	assert_table_length NUM_LANDMARKS

SpecialMapName: rawchar "Special@"
PalletTownName:        rawchar "Pallet Town@"
ViridianCityName:      rawchar "Viridian¯City@"
PewterCityName:        rawchar "Pewter City@"
CeruleanCityName:      rawchar "Cerulean¯City@"
LavenderTownName:      rawchar "Lavender¯Town@"
VermilionCityName:     rawchar "Vermilion¯City@"
CeladonCityName:       rawchar "Celadon¯City@"
FuchsiaCityName:       rawchar "Fuchsia¯City@"
CinnabarIslandName:    rawchar "Cinnabar¯Island@"
IndigoPlateauName:     rawchar "Indigo¯Plateau@"
SaffronCityName:       rawchar "Saffron¯City@"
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
Route19Name:           rawchar "Sea¯Route 19@"
Route20Name:           rawchar "Sea¯Route 20@"
Route21Name:           rawchar "Sea¯Route 21@"
Route22Name:           rawchar "Route 22@"
Route23Name:           rawchar "Route 23@"
Route24Name:           rawchar "Route 24@"
Route25Name:           rawchar "Route 25@"
ViridianForestName:    rawchar "Viridian¯Forest@"
MountMoonName:         rawchar "Mt.Moon@"
RockTunnelName:        rawchar "Rock Tunnel@"
PowerPlantName:        rawchar "Power Plant@"
SeaCottageName:        rawchar "Sea Cottage@"
SSAnneName:            rawchar "S.S.Anne@"
VictoryRoadName:       rawchar "Victory¯Road@"
PokemonLeagueName:     rawchar "Pokémon¯League@"
UndergroundPathName:   rawchar "Underground¯Path@"
PokemonTowerName:      rawchar "Pokémon¯Tower@"
SafariZoneName:        rawchar "Safari Zone@"
SeafoamIslandsName:    rawchar "Seafoam¯Islands@"
PokemonMansionName:    rawchar "<PKMN>¯Mansion@"
DiglettsCaveName:      rawchar "Diglett's¯Cave@"
RocketHQName:          rawchar "Rocket HQ@"
SilphCoName:           rawchar "Silph Co.@"
CeruleanCaveName:      rawchar "Cerulean¯Cave@"
