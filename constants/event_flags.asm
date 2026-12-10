; wEventFlags bit flags

	const_def

; The first eight flags are reset upon reloading the map
	const EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	const EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	const EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3
	const EVENT_TEMPORARY_UNTIL_MAP_RELOAD_4
	const EVENT_TEMPORARY_UNTIL_MAP_RELOAD_5
	const EVENT_TEMPORARY_UNTIL_MAP_RELOAD_6
	const EVENT_TEMPORARY_UNTIL_MAP_RELOAD_7
	const EVENT_TEMPORARY_UNTIL_MAP_RELOAD_8

	const EVENT_INITIALIZED_EVENTS
	const EVENT_BEAT_ELITE_FOUR ; set entering the Hall of Fame
	const EVENT_LOST_TO_RIVAL_IN_OAKS_LAB ; Yellow keeps this in wRivalStarter
	const EVENT_GOT_LAPRAS ; Yellow's BIT_GOT_LAPRAS
	const EVENT_GAVE_SAFFRON_GUARDS_DRINK ; Yellow's BIT_GAVE_SAFFRON_GUARDS_DRINK

; Johto story events
	const EVENT_GOT_A_POKEMON_FROM_ELM
	const EVENT_GOT_TOTODILE_FROM_ELM
	const EVENT_GOT_CHIKORITA_FROM_ELM
	const EVENT_GOT_MYSTERY_EGG_FROM_MR_POKEMON
	const EVENT_GAVE_MYSTERY_EGG_TO_ELM
	const EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE
	const EVENT_TALKED_TO_MOM_AFTER_MYSTERY_EGG_QUEST
	const EVENT_LEARNED_TO_CATCH_POKEMON
	const EVENT_ELM_CALLED_ABOUT_STOLEN_POKEMON
	const EVENT_TOGEPI_HATCHED
	const EVENT_SHOWED_TOGEPI_TO_ELM
	const EVENT_TOLD_ELM_ABOUT_TOGEPI_OVER_THE_PHONE
	const EVENT_CHERRYGROVE_BAY_FOUGHT_GALARIAN_ARTICUNO
	const EVENT_CHERRYGROVE_BAY_FOUGHT_GALARIAN_ZAPDOS
	const EVENT_CHERRYGROVE_BAY_FOUGHT_GALARIAN_MOLTRES

; Kanto story events
	const EVENT_VISITED_NAVEL_ROCK
	const EVENT_VISITED_FARAWAY_ISLAND

; Decorations
	const EVENT_DECO_BED_1
	const EVENT_DECO_BED_2
	const EVENT_DECO_BED_3
	const EVENT_DECO_BED_4
	const EVENT_DECO_CARPET_1
	const EVENT_DECO_CARPET_2
	const EVENT_DECO_CARPET_3
	const EVENT_DECO_CARPET_4
	const EVENT_DECO_PLANT_1
	const EVENT_DECO_PLANT_2
	const EVENT_DECO_PLANT_3
	const EVENT_DECO_POSTER_5
	const EVENT_DECO_POSTER_1
	const EVENT_DECO_POSTER_2
	const EVENT_DECO_POSTER_3
	const EVENT_DECO_POSTER_4
	const EVENT_DECO_SNES
	const EVENT_DECO_N64
	const EVENT_DECO_GAMECUBE
	const EVENT_DECO_WII
	const EVENT_DECO_PIKACHU_DOLL
	const EVENT_DECO_RAICHU_DOLL
	const EVENT_DECO_SURFING_PIKACHU_DOLL
	const EVENT_DECO_CLEFAIRY_DOLL
	const EVENT_DECO_JIGGLYPUFF_DOLL
	const EVENT_DECO_BULBASAUR_DOLL
	const EVENT_DECO_CHARMANDER_DOLL
	const EVENT_DECO_SQUIRTLE_DOLL
	const EVENT_DECO_CHIKORITA_DOLL
	const EVENT_DECO_CYNDAQUIL_DOLL
	const EVENT_DECO_TOTODILE_DOLL
	const EVENT_DECO_POLIWAG_DOLL
	const EVENT_DECO_MAREEP_DOLL
	const EVENT_DECO_TOGEPI_DOLL
	const EVENT_DECO_MAGIKARP_DOLL
	const EVENT_DECO_ODDISH_DOLL
	const EVENT_DECO_GENGAR_DOLL
	const EVENT_DECO_OCTILLERY_DOLL
	const EVENT_DECO_DITTO_DOLL
	const EVENT_DECO_VOLTORB_DOLL
	const EVENT_DECO_ABRA_DOLL
	const EVENT_DECO_UNOWN_DOLL
	const EVENT_DECO_GEODUDE_DOLL
	const EVENT_DECO_PINECO_DOLL
	const EVENT_DECO_MARILL_DOLL
	const EVENT_DECO_TEDDIURSA_DOLL
	const EVENT_DECO_MEOWTH_DOLL
	const EVENT_DECO_VULPIX_DOLL
	const EVENT_DECO_GROWLITHE_DOLL
	const EVENT_DECO_EEVEE_DOLL
	const EVENT_PLAYERS_ROOM_POSTER
	const EVENT_DECO_GOLD_TROPHY
	const EVENT_DECO_SILVER_TROPHY
	const EVENT_DECO_BIG_SNORLAX_DOLL
	const EVENT_DECO_BIG_ONIX_DOLL
	const EVENT_DECO_BIG_LAPRAS_DOLL

; More Johto story events
	const EVENT_FOUGHT_HO_OH
	const EVENT_FOUGHT_LUGIA
	const EVENT_BRED_AN_EGG

; More Crystal-exclusive events in Johto
	const EVENT_WELCOMING_TO_POKECOM_CENTER
	const EVENT_WELCOMED_TO_POKECOM_CENTER
	const EVENT_NURSE_SAW_TRAINER_STAR
	const EVENT_FOUGHT_SUICUNE
	const EVENT_GOT_GS_BALL_FROM_POKECOM_CENTER
	const EVENT_LYRA_GAVE_AWAY_EGG

; Trainer Flags
; Johto Gym Leaders
; Elite Four and Champion
; Kanto Gym Leaders
; Final bosses
	const EVENT_BEAT_LEAF
; Youngster
; Bug Catcher
; Camper
; Picnicker
; Twins
; Fisher
; Bird Keeper
; Hiker
; GruntM
; GruntF
; PokefanM
; PokefanF
; OfficerM
; OfficerF
; Nurse
; Pokemaniac
; Cosplayer
; Super Nerd
; Lass
; Beauty
; Bug Maniac
; Ruin Maniac
; Firebreather
; Juggler
; Schoolboy
; Schoolgirl
; Psychic
; Hex Maniac
; Sage
; Medium
; Kimono Girl
; Elder
; Sr. & Jr.
; Couple
; Gentleman
; Rich Boy
; Lady
; Breeder
; Baker
; Cowgirl
; Sailor
; SwimmerM
; Swimmer F
; Burglar
; PI
; Scientist
; Rocket Scientist
; Boarder
; Skier
; Blackbelt T
; Battle Girl
; Dragon Tamer
; Engineer
; Teacher
; GuitaristM
; GuitaristF
; Biker
; Roughneck
; Tamer
; Artist
; Aroma Lady
; SightseerM
; SightseerF
; Sightseers
; CooltrainerM
; CooltrainerF
; Ace Duo
; VeteranM
; VeteranF
; Proton
; Petrel
; Archer
; Ariana
; Prof Oak
; Prof Elm
; Prof Ivy
; Mysticalman
; Karate King
; TowerTycoon
	const EVENT_BEAT_PALMER
; FactoryHead
	const EVENT_BEAT_THORTON
; Lorelei
; Agatha
; Steven
	const EVENT_BEAT_STEVEN
; Cynthia
	const EVENT_BEAT_CYNTHIA
; Cheryl
; Riley
; Buck
; Marley
; Mira
; Anabel
; Darach
; Caitlin
; Candela
; Blanche
; Spark
; Flannery
	const EVENT_BEAT_FLANNERY
; Maylene
	const EVENT_BEAT_MAYLENE
; Marlon
	const EVENT_BEAT_MARLON_AGAIN
; Valerie
; Kukui
	const EVENT_BEAT_KUKUI
; Piers
	const EVENT_BEAT_PIERS_AGAIN
; Larry
	const EVENT_BEAT_LARRY
; Victor
; Bill
; Yellow
; Walker
; Imakuni
; Lawrence
	const EVENT_BEAT_LAWRENCE

; Johto people
	const EVENT_ROUTE_36_SUDOWOODO
	const EVENT_ELMS_AIDE_IN_VIOLET_POKEMON_CENTER
	const EVENT_ELMS_AIDE_IN_LAB
	const EVENT_TIN_TOWER_ROOF_HO_OH
	const EVENT_WHIRL_ISLAND_LUGIA_CHAMBER_LUGIA
	const EVENT_PLAYERS_HOUSE_2F_CONSOLE
	const EVENT_PLAYERS_HOUSE_2F_DOLL_1
	const EVENT_PLAYERS_HOUSE_2F_DOLL_2
	const EVENT_PLAYERS_HOUSE_2F_BIG_DOLL
	const EVENT_MURKY_SWAMP_BLOODMOON_URSALUNA
	const EVENT_MYSTRI_STAGE_CYNTHIA
	const EVENT_SINJOH_RUINS_HOUSE_CYNTHIA
	const EVENT_EMBEDDED_TOWER_STEVEN_1
	const EVENT_EMBEDDED_TOWER_STEVEN_2

; Kanto people
	const EVENT_SEAFOAM_ISLANDS_ARTICUNO
	const EVENT_ZAPDOS_GONE
	const EVENT_ROUTE_10_ZAPDOS
	const EVENT_CINNABAR_VOLCANO_MOLTRES
	const EVENT_CERULEAN_CAVE_MEWTWO
	const EVENT_FARAWAY_JUNGLE_MEW
	const EVENT_LUCKY_ISLAND_CIVILIANS

; New to Crystal
	const EVENT_GOT_MUSCLE_BAND_FROM_STEVEN
	const EVENT_GOT_WISE_GLASSES_FROM_CYNTHIA

INCLUDE "constants/yellow_event_flags.asm"

; Port-only flags: after the generated ones, so adding one moves nothing.
	const EVENT_PIKACHU_MET_CLEFAIRY ; Yellow's Fan Club script 1

	const_next $8ff
DEF NUM_EVENTS EQU const_value ; 2303
