; EngineFlags indexes (see data/events/engine_flags.asm)
	const_def
; wPokegearFlags
	const_skip ; unused
	const ENGINE_MAP_CARD
	const_skip ; unused
	const_skip ; unused
	const ENGINE_POKEGEAR
; wDayCareMan
	const ENGINE_DAY_CARE_MAN_HAS_EGG
	const ENGINE_DAY_CARE_MAN_HAS_MON
; wDayCareLady
	const ENGINE_DAY_CARE_LADY_HAS_MON
; wStatusFlags
	const ENGINE_POKEDEX
	const_skip ; unused
	const ENGINE_CAUGHT_POKERUS
	const ENGINE_ROCKET_SIGNAL_ON_CH20
	const ENGINE_CREDITS_SKIP
	const_skip ; unused
; wStatusFlags2
	const ENGINE_ROCKETS_IN_RADIO_TOWER
	const ENGINE_SAFARI_GAME
	const ENGINE_BUG_CONTEST_TIMER
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const ENGINE_EXORCISED_LAV_RADIO_TOWER
	const ENGINE_ROCKETS_IN_MAHOGANY
; wOWState
	const ENGINE_STRENGTH_ACTIVE
	const ENGINE_ALWAYS_ON_BIKE
	const ENGINE_DOWNHILL
	const ENGINE_AUTOSURF_ACTIVE
	const ENGINE_ROCK_SMASH_ACTIVE
	const ENGINE_HEADBUTT_ACTIVE
	const ENGINE_AUTOWHIRLPOOL_ACTIVE
	const ENGINE_AUTOWATERFALL_ACTIVE
	const ENGINE_AUTOCUT_ACTIVE
; wKantoBadges
DEF ENGINE_BADGES EQU const_value
	const ENGINE_BOULDERBADGE
	const ENGINE_CASCADEBADGE
	const ENGINE_THUNDERBADGE
	const ENGINE_RAINBOWBADGE
	const ENGINE_SOULBADGE
	const ENGINE_MARSHBADGE
	const ENGINE_VOLCANOBADGE
	const ENGINE_EARTHBADGE
; wVisitedSpawns
	const ENGINE_FLYPOINT_PLAYERS_HOUSE
	const ENGINE_FLYPOINT_PALLET
	const ENGINE_FLYPOINT_VIRIDIAN
	const ENGINE_FLYPOINT_PEWTER
	const ENGINE_FLYPOINT_MT_MOON
	const ENGINE_FLYPOINT_CERULEAN
	const ENGINE_FLYPOINT_ROCK_TUNNEL
	const ENGINE_FLYPOINT_VERMILION
	const ENGINE_FLYPOINT_LAVENDER
	const ENGINE_FLYPOINT_SAFFRON
	const ENGINE_FLYPOINT_CELADON
	const ENGINE_FLYPOINT_FUCHSIA
	const ENGINE_FLYPOINT_CINNABAR
	const ENGINE_FLYPOINT_INDIGO_PLATEAU
; wDailyFlags1
	const_skip ; unused
	const_skip ; unused
	const ENGINE_FISH_SWARM
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const ENGINE_GOLDENROD_UNDERGROUND_MERCHANT_CLOSED
	const_skip ; unused
; wDailyFlags2
	const ENGINE_GYM_LEADER_REMATCH_1
	const ENGINE_GYM_LEADER_REMATCH_2
	const ENGINE_GYM_LEADER_REMATCH_3
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
; wDailyFlags3
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
; wDailyFlags4
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const_skip 2 ; unused
; wWeeklyFlags
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const_skip ; unused
	const ENGINE_TEA_IN_BLUES_HOUSE
	const ENGINE_INDIGO_PLATEAU_RIVAL_FIGHT
	const ENGINE_INDIGO_PLATEAU_LYRA_FIGHT
	const_skip ; unused
; wPokemonJournals
; wStatusFlags3
	const ENGINE_JUDGE_MACHINE
; wPlayerCaught
	const ENGINE_PLAYER_CAUGHT_HO_OH
	const ENGINE_PLAYER_CAUGHT_LUGIA
	const ENGINE_PLAYER_CAUGHT_RAIKOU
	const ENGINE_PLAYER_CAUGHT_ENTEI
	const ENGINE_PLAYER_CAUGHT_SUICUNE
	const ENGINE_PLAYER_CAUGHT_ARTICUNO
	const ENGINE_PLAYER_CAUGHT_ZAPDOS
	const ENGINE_PLAYER_CAUGHT_MOLTRES
; wPlayerCaught2
	const ENGINE_PLAYER_CAUGHT_MEW
	const ENGINE_PLAYER_CAUGHT_MEWTWO
	const ENGINE_PLAYER_CAUGHT_CELEBI
	const ENGINE_PLAYER_CAUGHT_SUDOWOODO
	const ENGINE_PLAYER_CAUGHT_GALARIAN_ARTICUNO
	const ENGINE_PLAYER_CAUGHT_GALARIAN_ZAPDOS
	const ENGINE_PLAYER_CAUGHT_GALARIAN_MOLTRES
	const ENGINE_PLAYER_CAUGHT_BLOODMOON_URSALUNA
DEF NUM_ENGINE_FLAGS EQU const_value
