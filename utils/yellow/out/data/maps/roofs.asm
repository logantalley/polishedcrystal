MapGroupRoofs:
; entries correspond to map groups
; values are indexes for LoadMapGroupRoof.Roofs
; TODO(yellow): add ROOF_* entries for the Yellow town roofs named below
; (RGB values in utils/yellow/tileset_info.json roof_colors).
	table_width 1
	db -1             ; 0
	db -1             ; 1 (Pallet) Yellow PalletRoof
	db -1             ; 2 (Viridian) Yellow ViridianRoof
	db -1             ; 3 (Pewter) Yellow PewterRoof
	db -1             ; 4 (Cerulean) Yellow CeruleanRoof
	db -1             ; 5 (Lavender) Yellow LavenderRoof
	db -1             ; 6 (Vermilion) Yellow VermilionRoof
	db -1             ; 7 (Celadon) Yellow CeladonRoof
	db -1             ; 8 (Fuchsia) Yellow FuchsiaRoof
	db -1             ; 9 (Cinnabar) Yellow CinnabarRoof
	db -1             ; 10 (Saffron) Yellow SaffronRoof
	db -1             ; 11 (IndigoPlateau) Yellow IndigoRoof
	db -1             ; 12 (RoutesNorth) Yellow PalletRoof
	db -1             ; 13 (RoutesCentral) Yellow SaffronRoof
	db -1             ; 14 (RoutesSouth) Yellow CeladonRoof
	db -1             ; 15 (ViridianForest)
	db -1             ; 16 (MtMoon)
	db -1             ; 17 (RockTunnel)
	db -1             ; 18 (PowerPlant)
	db -1             ; 19 (DiglettsCave)
	db -1             ; 20 (UndergroundPath)
	db -1             ; 21 (SSAnne)
	db -1             ; 22 (PokemonTower)
	db -1             ; 23 (RocketHQ)
	db -1             ; 24 (SilphCo)
	db -1             ; 25 (SafariZone)
	db -1             ; 26 (SeafoamIslands)
	db -1             ; 27 (PokemonMansion)
	db -1             ; 28 (VictoryRoad)
	db -1             ; 29 (CeruleanCave)
	db -1             ; 30 (Link)
	assert_table_length NUM_MAP_GROUPS + 1
