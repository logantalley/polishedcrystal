MACRO engine_flag
; location, bit
; (all locations are in WRAM bank 1)
	dwb \1 + (\2 / 8), 1 << (\2 % 8)
ENDM

EngineFlags:
; entries correspond to ENGINE_* constants
	table_width 3

	; pokegear
	engine_flag wPokegearFlags, POKEGEAR_RADIO_CARD_F ; unused
	engine_flag wPokegearFlags, POKEGEAR_MAP_CARD_F
	engine_flag wPokegearFlags, POKEGEAR_PHONE_CARD_F ; unused
	engine_flag wPokegearFlags, POKEGEAR_EXPN_CARD_F ; unused
	engine_flag wPokegearFlags, POKEGEAR_OBTAINED_F

	;   wDayCareMan, DAYCAREMAN_ACTIVE_F ; daycare 1 on
	engine_flag wDayCareMan, DAYCAREMAN_HAS_EGG_F ; egg is ready
	;   wDayCareMan, DAYCAREMAN_MONS_COMPATIBLE_F ; monster 1 and 2 are compatible
	engine_flag wDayCareMan, DAYCAREMAN_HAS_MON_F ; monster 1 in daycare
	;   wDayCareLady, DAYCARELADY_ACTIVE_F = daycare 2 on
	engine_flag wDayCareLady, DAYCARELADY_HAS_MON_F ; monster 2 in daycare


	engine_flag wStatusFlags, STATUSFLAGS_POKEDEX_F
	engine_flag wStatusFlags, STATUSFLAGS_UNOWN_DEX_F ; unused
	engine_flag wStatusFlags, STATUSFLAGS_CAUGHT_POKERUS_F
	engine_flag wStatusFlags, STATUSFLAGS_ROCKET_SIGNAL_F
	engine_flag wStatusFlags, STATUSFLAGS_HALL_OF_FAME_F
	engine_flag wStatusFlags, 7 ; unused

	engine_flag wStatusFlags2, STATUSFLAGS2_ROCKETS_IN_RADIO_TOWER_F
	engine_flag wStatusFlags2, STATUSFLAGS2_SAFARI_GAME_F
	engine_flag wStatusFlags2, STATUSFLAGS2_BUG_CONTEST_TIMER_F
	engine_flag wStatusFlags2, STATUSFLAGS2_SEEN_SHAMOUTI_F ; unused
	engine_flag wStatusFlags2, STATUSFLAGS2_BIKE_SHOP_CALL_F ; unused
	engine_flag wStatusFlags2, 5 ; unused
	engine_flag wStatusFlags2, STATUSFLAGS2_EXORCISED_LAV_RADIO_F
	engine_flag wStatusFlags2, STATUSFLAGS2_ROCKETS_IN_MAHOGANY_F

	engine_flag wOWState, OWSTATE_STRENGTH
	engine_flag wOWState, OWSTATE_BIKING_FORCED
	engine_flag wOWState, OWSTATE_BIKING_DOWNHILL
	engine_flag wOWState, OWSTATE_SURF
	engine_flag wOWState, OWSTATE_ROCK_SMASH
	engine_flag wOWState, OWSTATE_HEADBUTT
	engine_flag wOWState, OWSTATE_WHIRLPOOL
	engine_flag wOWState, OWSTATE_WATERFALL
	engine_flag wOWState, OWSTATE_CUT


	engine_flag wKantoBadges, BOULDERBADGE
	engine_flag wKantoBadges, CASCADEBADGE
	engine_flag wKantoBadges, THUNDERBADGE
	engine_flag wKantoBadges, RAINBOWBADGE
	engine_flag wKantoBadges, SOULBADGE
	engine_flag wKantoBadges, MARSHBADGE
	engine_flag wKantoBadges, VOLCANOBADGE
	engine_flag wKantoBadges, EARTHBADGE

	; unown sets (see data/wild/unlocked_unowns.asm)

	; fly
	engine_flag wVisitedSpawns, SPAWN_HOME
	engine_flag wVisitedSpawns, SPAWN_PALLET
	engine_flag wVisitedSpawns, SPAWN_VIRIDIAN
	engine_flag wVisitedSpawns, SPAWN_PEWTER
	engine_flag wVisitedSpawns, SPAWN_MT_MOON
	engine_flag wVisitedSpawns, SPAWN_CERULEAN
	engine_flag wVisitedSpawns, SPAWN_ROCK_TUNNEL
	engine_flag wVisitedSpawns, SPAWN_VERMILION
	engine_flag wVisitedSpawns, SPAWN_LAVENDER
	engine_flag wVisitedSpawns, SPAWN_SAFFRON
	engine_flag wVisitedSpawns, SPAWN_CELADON
	engine_flag wVisitedSpawns, SPAWN_FUCHSIA
	engine_flag wVisitedSpawns, SPAWN_CINNABAR
	engine_flag wVisitedSpawns, SPAWN_INDIGO


	engine_flag wDailyFlags, DAILYFLAGS_KURT_MAKING_BALLS_F ; unused
	engine_flag wDailyFlags, DAILYFLAGS_DAILY_BUG_CONTEST_F ; unused
	engine_flag wDailyFlags, DAILYFLAGS_FISH_SWARM_F
	engine_flag wDailyFlags, DAILYFLAGS_VALERIE_MORNING_WALK_F ; unused
	engine_flag wDailyFlags, 4 ; unused
	engine_flag wDailyFlags, DAILYFLAGS_GOT_SHUCKIE_TODAY_F ; unused
	engine_flag wDailyFlags, DAILYFLAGS_GOLDENROD_UNDERGROUND_MERCHANT_CLOSED_F
	engine_flag wDailyFlags, DAILYFLAGS_FOUGHT_IN_TRAINER_HALL_TODAY_F ; unused

	engine_flag wDailyFlags2, DAILYFLAGS2_GYM_LEADER_REMATCH_1_F
	engine_flag wDailyFlags2, DAILYFLAGS2_GYM_LEADER_REMATCH_2_F
	engine_flag wDailyFlags2, DAILYFLAGS2_GYM_LEADER_REMATCH_3_F
	engine_flag wDailyFlags2, DAILYFLAGS2_DAILY_PHOTOGRAPH_F ; unused
	engine_flag wDailyFlags2, DAILYFLAGS2_DAILY_SHRINE_VISIT_F ; unused
	engine_flag wDailyFlags2, DAILYFLAGS2_DAILY_MYSTERY_GIFT_F ; unused
	engine_flag wDailyFlags2, DAILYFLAGS2_RED_IN_MOUNT_SILVER_F ; unused
	engine_flag wDailyFlags2, DAILYFLAGS2_LEAF_IN_NAVEL_ROCK_F ; unused

	engine_flag wDailyFlags3, DAILYFLAGS3_BOUGHT_LEFTOVERS_F ; unused
	engine_flag wDailyFlags3, DAILYFLAGS3_TOOK_HYPER_TEST_F ; unused
	engine_flag wDailyFlags3, DAILYFLAGS3_CHERYL_DONE_TODAY_F ; unused
	engine_flag wDailyFlags3, DAILYFLAGS3_RILEY_DONE_TODAY_F ; unused
	engine_flag wDailyFlags3, DAILYFLAGS3_BUCK_DONE_TODAY_F ; unused
	engine_flag wDailyFlags3, DAILYFLAGS3_MARLEY_DONE_TODAY_F ; unused
	engine_flag wDailyFlags3, DAILYFLAGS3_MIRA_DONE_TODAY_F ; unused
	engine_flag wDailyFlags3, DAILYFLAGS3_ANABEL_DONE_TODAY_F ; unused

	engine_flag wDailyFlags4, DAILYFLAGS4_SEASHORE_SHELL_BELL_F ; unused
	engine_flag wDailyFlags4, DAILYFLAGS4_SHAMOUTI_RESTAURANT_CHALLENGE_F ; unused
	engine_flag wDailyFlags4, DAILYFLAGS4_FOUGHT_PSYCHIC_INVER_F ; unused
	engine_flag wDailyFlags4, DAILYFLAGS4_BOUGHT_MOOMOO_MILK_F ; unused
	engine_flag wDailyFlags4, DAILYFLAGS4_CHANGED_TRENDY_PHRASE_F ; unused
	engine_flag wDailyFlags4, DAILYFLAGS4_ALL_HIDDEN_GROTTOES_F ; unused
	engine_flag wDailyFlags4, 6 ; unused
	engine_flag wDailyFlags4, 7 ; unused

	engine_flag wWeeklyFlags, WEEKLYFLAGS_MT_MOON_SQUARE_CLEFAIRY_F ; unused
	engine_flag wWeeklyFlags, WEEKLYFLAGS_UNION_CAVE_LAPRAS_F ; unused
	engine_flag wWeeklyFlags, WEEKLYFLAGS_GOLDENROD_UNDERGROUND_GOT_HAIRCUT_F ; unused
	engine_flag wWeeklyFlags, WEEKLYFLAGS_GOLDENROD_MALL_5F_HAPPINESS_EVENT_F ; unused
	engine_flag wWeeklyFlags, WEEKLYFLAGS_TEA_IN_BLUES_HOUSE_F
	engine_flag wWeeklyFlags, WEEKLYFLAGS_INDIGO_PLATEAU_RIVAL_FIGHT_F
	engine_flag wWeeklyFlags, WEEKLYFLAGS_INDIGO_PLATEAU_LYRA_FIGHT_F
	engine_flag wWeeklyFlags, WEEKLYFLAGS_BUENAS_PASSWORD_F ; unused



	; rematches




	engine_flag wPokemonJournals, FALKNER_JOURNAL
	engine_flag wPokemonJournals, BUGSY_JOURNAL
	engine_flag wPokemonJournals, WHITNEY_JOURNAL
	engine_flag wPokemonJournals, MORTY_JOURNAL
	engine_flag wPokemonJournals, CHUCK_JOURNAL
	engine_flag wPokemonJournals, JASMINE_JOURNAL
	engine_flag wPokemonJournals, PRYCE_JOURNAL
	engine_flag wPokemonJournals, CLAIR_JOURNAL
	engine_flag wPokemonJournals, BROCK_JOURNAL
	engine_flag wPokemonJournals, MISTY_JOURNAL
	engine_flag wPokemonJournals, LT_SURGE_JOURNAL
	engine_flag wPokemonJournals, ERIKA_JOURNAL
	engine_flag wPokemonJournals, JANINE_JOURNAL
	engine_flag wPokemonJournals, SABRINA_JOURNAL
	engine_flag wPokemonJournals, BLAINE_JOURNAL
	engine_flag wPokemonJournals, BLUE_JOURNAL
	engine_flag wPokemonJournals, WILL_JOURNAL
	engine_flag wPokemonJournals, KOGA_JOURNAL
	engine_flag wPokemonJournals, BRUNO_JOURNAL
	engine_flag wPokemonJournals, KAREN_JOURNAL
	engine_flag wPokemonJournals, LANCE_JOURNAL
	engine_flag wPokemonJournals, RED_JOURNAL
	engine_flag wPokemonJournals, GREEN_JOURNAL
	engine_flag wPokemonJournals, PROF_OAK_JOURNAL
	engine_flag wPokemonJournals, PROF_ELM_JOURNAL
	engine_flag wPokemonJournals, PROF_IVY_JOURNAL
	engine_flag wPokemonJournals, PROF_WESTWOOD_JOURNAL
	engine_flag wPokemonJournals, GIOVANNI_JOURNAL
	engine_flag wPokemonJournals, LORELEI_JOURNAL
	engine_flag wPokemonJournals, AGATHA_JOURNAL
	engine_flag wPokemonJournals, BILL_JOURNAL
	engine_flag wPokemonJournals, KURT_JOURNAL
	engine_flag wPokemonJournals, MR_FUJI_JOURNAL
	engine_flag wPokemonJournals, PROF_WILLOW_JOURNAL
	engine_flag wPokemonJournals, STEVEN_JOURNAL
	engine_flag wPokemonJournals, CYNTHIA_JOURNAL
	engine_flag wPokemonJournals, WALKER_JOURNAL
	engine_flag wPokemonJournals, KIYO_JOURNAL
	engine_flag wPokemonJournals, PALMER_JOURNAL
	engine_flag wPokemonJournals, THORTON_JOURNAL

	engine_flag wStatusFlags3, STATUSFLAGS3_JUDGE_MACHINE_F

	engine_flag wPlayerCaught, PLAYER_CAUGHT_HO_OH_F
	engine_flag wPlayerCaught, PLAYER_CAUGHT_LUGIA_F
	engine_flag wPlayerCaught, PLAYER_CAUGHT_RAIKOU_F
	engine_flag wPlayerCaught, PLAYER_CAUGHT_ENTEI_F
	engine_flag wPlayerCaught, PLAYER_CAUGHT_SUICUNE_F
	engine_flag wPlayerCaught, PLAYER_CAUGHT_ARTICUNO_F
	engine_flag wPlayerCaught, PLAYER_CAUGHT_ZAPDOS_F
	engine_flag wPlayerCaught, PLAYER_CAUGHT_MOLTRES_F

	engine_flag wPlayerCaught2, PLAYER_CAUGHT_MEW_F
	engine_flag wPlayerCaught2, PLAYER_CAUGHT_MEWTWO_F
	engine_flag wPlayerCaught2, PLAYER_CAUGHT_CELEBI_F
	engine_flag wPlayerCaught2, PLAYER_CAUGHT_SUDOWOODO_F
	engine_flag wPlayerCaught2, PLAYER_CAUGHT_GALARIAN_ARTICUNO_F
	engine_flag wPlayerCaught2, PLAYER_CAUGHT_GALARIAN_ZAPDOS_F
	engine_flag wPlayerCaught2, PLAYER_CAUGHT_GALARIAN_MOLTRES_F
	engine_flag wPlayerCaught2, PLAYER_CAUGHT_BLOODMOON_URSALUNA_F

	assert_table_length NUM_ENGINE_FLAGS
