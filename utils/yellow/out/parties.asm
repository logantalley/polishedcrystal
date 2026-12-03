; STAGED by utils/yellow/convert_parties.py: Yellow parties. Do not edit by hand.
INCLUDE "data/trainers/party_pointers.asm"
INCLUDE "data/trainers/macros.asm"

; All trainers follow a basic structure (<> is mandatory, [] is optional):
	; def_trainer <TRAINER_CONSTANT>, <Name>
	; tr_mon <LEVEL>, [Nickname], <SPECIES/SPECIES @ ITEM>, [GENDER+FORM]
		; tr_extra [ABILITY], [NATURE], [SHINY]
		; tr_dvs <SPREAD>
		; tr_evs <SPREAD>
		; tr_moves <MOVE1>, [MOVE2], [MOVE3], [MOVE4]
	; end_trainer
	; def_trainer, tr_mon and end_trainer are required. Other fields are
	; optional and can be skipped. For full information about what each
	; parameter does, see data/trainers/macros.asm.

; TODO: boss trainers need better movesets, held items, natures, and abilities

	def_trainer_class TRAINER_NONE


SECTION "CalGroup", ROMX
CalGroup:

	def_trainer_class CAL
	def_trainer 1, "Cal"
	tr_mon 60, TYPHLOSION @ QUICK_CLAW
		tr_moves SUNNY_DAY, THUNDERPUNCH, FLAMETHROWER, SUBSTITUTE
	tr_mon 60, MEGANIUM @ SITRUS_BERRY
		tr_moves GIGA_DRAIN, PROTECT, LEECH_SEED, TOXIC
	tr_mon 60, FERALIGATR @ LUM_BERRY
		tr_moves SURF, CRUNCH, ICE_PUNCH, ROCK_SLIDE
	tr_mon 60, STEELIX @ CHESTO_BERRY
		tr_moves IRON_TAIL, ROCK_SLIDE, EARTHQUAKE, REST
	tr_mon 60, WEAVILE @ LEFTOVERS
		tr_moves ICE_PUNCH, SWORDS_DANCE, FEINT_ATTACK, PROTECT
	tr_mon 60, CLEFABLE @ FAIRYFEATHER
		tr_moves SING, HEALINGLIGHT, FLAMETHROWER, MOONBLAST
	end_trainer


SECTION "CarrieGroup", ROMX
CarrieGroup:

	def_trainer_class CARRIE
	def_trainer 1, "Carrie"
	tr_mon 60, MEGANIUM @ SITRUS_BERRY
		tr_moves GIGA_DRAIN, PROTECT, LEECH_SEED, TOXIC
	tr_mon 60, TYPHLOSION @ QUICK_CLAW
		tr_moves SUNNY_DAY, THUNDERPUNCH, FLAMETHROWER, SUBSTITUTE
	tr_mon 60, FERALIGATR @ LUM_BERRY
		tr_moves SURF, CRUNCH, ICE_PUNCH, ROCK_SLIDE
	tr_mon 60, SKARMORY @ ROCKY_HELMET
		tr_moves SPIKES, ROOST, DRILL_PECK, STEEL_WING
	tr_mon 60, HOUNDOOM @ POISON_BARB
		tr_moves NASTY_PLOT, FIRE_BLAST, DARK_PULSE, SLUDGE_BOMB
	tr_mon 60, WIGGLYTUFF @ CHESTO_BERRY
		tr_moves HYPER_VOICE, DAZZLINGLEAM, REST, FLAMETHROWER
	end_trainer


SECTION "JackyGroup", ROMX
JackyGroup:

	def_trainer_class JACKY
	def_trainer 1, "Jacky"
	tr_mon 60, FERALIGATR @ LUM_BERRY
		tr_moves SURF, CRUNCH, ICE_PUNCH, ROCK_SLIDE
	tr_mon 60, MEGANIUM @ SITRUS_BERRY
		tr_moves GIGA_DRAIN, PROTECT, LEECH_SEED, TOXIC
	tr_mon 60, TYPHLOSION @ QUICK_CLAW
		tr_moves SUNNY_DAY, THUNDERPUNCH, FLAMETHROWER, SUBSTITUTE
	tr_mon 60, MAGNETON @ EVIOLITE
		tr_moves THUNDERBOLT, FLASH_CANNON, THUNDER_WAVE, LIGHT_SCREEN
	tr_mon 60, OVERQWIL @ LEFTOVERS
		tr_moves EXPLOSION, POISON_JAB, TOXIC_SPIKES, CRUNCH
	tr_mon 60, TOGEKISS @ WIDE_LENS
		tr_moves DAZZLINGLEAM, AIR_SLASH, ANCIENTPOWER, FLAMETHROWER
	end_trainer


SECTION "EunaGroup", ROMX
EunaGroup:

	def_trainer_class EUNA
	def_trainer 1, "Euna"
	tr_mon 60, MEGANIUM @ SITRUS_BERRY
		tr_moves GIGA_DRAIN, PROTECT, LEECH_SEED, TOXIC
	tr_mon 60, TYPHLOSION @ QUICK_CLAW
		tr_moves SUNNY_DAY, THUNDERPUNCH, FLAMETHROWER, SUBSTITUTE
	tr_mon 60, FERALIGATR @ LUM_BERRY
		tr_moves SURF, CRUNCH, ICE_PUNCH, ROCK_SLIDE
	tr_mon 60, AMPHAROS @ FOCUS_BAND
		tr_moves THUNDER_WAVE, THUNDERBOLT, POWER_GEM, DRAGON_PULSE
	tr_mon 60, DONPHAN @ KINGS_ROCK
		tr_moves EARTHQUAKE, IRON_TAIL, ICE_SHARD, RAPID_SPIN
	tr_mon 60, SLOWKING @ LEFTOVERS
		tr_moves PSYCHIC_M, SCALD, FIRE_BLAST, NASTY_PLOT
	end_trainer


SECTION "FalknerGroup", ROMX
FalknerGroup:

	def_trainer_class FALKNER
	def_trainer 1, "Falkner"
	tr_mon 10, NATU, MALE
		tr_extra SYNCHRONIZE
		tr_evs 32 HP
		tr_moves PECK, LEER, NIGHT_SHADE, MUD_SLAP
	tr_mon 11, HOOTHOOT, MALE
		tr_extra INSOMNIA
		tr_evs 32 HP
		tr_moves TACKLE, HYPNOSIS, PECK, CONFUSION
	tr_mon 13, PIDGEOTTO @ PECHA_BERRY, MALE
		tr_extra KEEN_EYE
		tr_evs 32 HP
		tr_moves GUST, MUD_SLAP, QUICK_ATTACK, ROOST
	end_trainer

	def_trainer 2, "Falkner"
	tr_mon 73, NOCTOWL @ WIDE_LENS, MALE
		tr_extra TINTED_LENS, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
if DEF(FAITHFUL)
		tr_moves AIR_SLASH, HYPER_VOICE, HYPNOSIS, DREAM_EATER
else
		tr_moves AIR_SLASH, SHADOW_BALL, HYPNOSIS, DREAM_EATER
endc
	tr_mon 70, GLISCOR @ TOXIC_ORB, MALE
		tr_extra POISON_HEAL, DEF_UP_SATK_DOWN
		tr_evs 252 HP, 252 Def, 4 SDf
		tr_moves KNOCK_OFF, EARTHQUAKE, TOXIC, U_TURN
	tr_mon 72, DODRIO @ CHOICE_BAND, MALE
		tr_extra TANGLED_FEET, ATK_UP_SATK_DOWN
		tr_evs 4 HP, 252 Atk, 252 Spe
		tr_moves THRASH, HI_JUMP_KICK, PURSUIT, BRAVE_BIRD
	tr_mon 70, TOGEKISS @ LEFTOVERS, MALE
		tr_extra SERENE_GRACE, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 252 Def, 4 SDf
		tr_moves ANCIENTPOWER, AIR_SLASH, THUNDER_WAVE, ROOST
	tr_mon 72, HONCHKROW @ LIFE_ORB, MALE
		tr_extra MOXIE, ATK_UP_SATK_DOWN
		tr_evs 4 HP, 252 Atk, 252 Spe
		tr_moves BRAVE_BIRD, NIGHT_SLASH, SUCKER_PUNCH, ROOST
	tr_mon 75, PIDGEOT @ FOCUS_SASH, MALE
		tr_extra NO_GUARD, SPE_UP_ATK_DOWN
		tr_evs 4 HP, 252 SAt, 252 Spe
		tr_moves HURRICANE, HYPER_BEAM, FOCUS_BLAST, ROOST
	end_trainer


SECTION "BugsyGroup", ROMX
BugsyGroup:

	def_trainer_class BUGSY
	def_trainer 1, "Bugsy"
	tr_mon 17, SCYTHER, FEMALE
		tr_extra SWARM
		tr_evs 64 Atk
		tr_moves QUICK_ATTACK, LEER, PURSUIT, U_TURN
	tr_mon 14, BUTTERFREE, MALE
		tr_evs 32 SAt, 32 Spe
		tr_moves TACKLE, POISONPOWDER, SLEEP_POWDER, CONFUSION
	tr_mon 14, BEEDRILL, MALE
		tr_extra SNIPER
		tr_evs 32 Atk, 32 Spe
		tr_moves POISON_STING, STRING_SHOT, DEFENSE_CURL, FURY_STRIKES
	tr_mon 14, YANMA, FEMALE
		tr_extra SPEED_BOOST
		tr_evs 64 Atk
		tr_moves FORESIGHT, QUICK_ATTACK, DOUBLE_TEAM, SONIC_BOOM
	end_trainer

	def_trainer 2, "Bugsy"
	tr_mon 71, LEDIAN @ LIGHT_CLAY, FEMALE
		tr_extra IRON_FIST, DEF_UP_SATK_DOWN
		tr_evs 252 HP, 252 Def, 4 SDf
		tr_moves REFLECT, LIGHT_SCREEN, U_TURN, DRAIN_PUNCH
	tr_mon 73, HERACROSS @ CHOICE_SCARF, MALE
		tr_extra SKILL_LINK, ATK_UP_SATK_DOWN
		tr_evs 4 HP, 252 Atk, 252 Spe
		tr_moves PIN_MISSILE, CLOSE_COMBAT, EARTHQUAKE, ROCK_BLAST
	tr_mon 70, YANMEGA @ LIFE_ORB, FEMALE
		tr_extra SPEED_BOOST, SATK_UP_ATK_DOWN
		tr_evs 4 HP, 252 SAt, 252 Spe
if DEF(FAITHFUL)
		tr_moves BUG_BUZZ, AIR_SLASH, PROTECT, GIGA_DRAIN
else
		tr_moves BUG_BUZZ, DRAGON_PULSE, PROTECT, GIGA_DRAIN
endc
	tr_mon 72, PARASECT @ FOCUS_SASH, MALE
		tr_extra DRY_SKIN, SDEF_UP_SPE_DOWN
		tr_evs 252 HP, 4 Def, 252 SDf
		tr_moves SPORE, HEALINGLIGHT, LEECH_SEED, LEECH_LIFE
	tr_mon 75, PINSIR @ LEFTOVERS, MALE
		tr_extra MOXIE, SPE_UP_SATK_DOWN
		tr_evs 4 HP, 252 Atk, 252 Spe
		tr_moves MEGAHORN, SWORDS_DANCE, CLOSE_COMBAT, EARTHQUAKE
	tr_mon 75, SCYTHER @ EVIOLITE, FEMALE
		tr_extra TECHNICIAN, SPE_UP_SATK_DOWN
		tr_evs 4 HP, 252 Atk, 252 Spe
		tr_moves SWORDS_DANCE, CUT, BUG_BITE, AERIAL_ACE
	end_trainer


SECTION "WhitneyGroup", ROMX
WhitneyGroup:

	def_trainer_class WHITNEY
	def_trainer 1, "Whitney"
	tr_mon 19, CLEFAIRY, FEMALE
		tr_extra CUTE_CHARM
		tr_evs 96 HP
		tr_moves METRONOME, DISARM_VOICE, DOUBLE_SLAP, ATTRACT
	tr_mon 20, TEDDIURSA, FEMALE
		tr_extra PICKUP
		tr_evs 32 HP, 32 Atk, 32 Spe
		tr_moves SCRATCH, ATTRACT, LICK, FEINT_ATTACK
	tr_mon 19, MUNCHLAX, FEMALE
		tr_extra THICK_FAT
		tr_evs 64 Def, 32 SDf
		tr_moves ATTRACT, METRONOME, DEFENSE_CURL, ROLLOUT
	tr_mon 21, "Milky", MILTANK @ LUM_BERRY, FEMALE
		tr_extra SCRAPPY
		tr_evs 48 Atk, 48 Spe
		tr_moves DEFENSE_CURL, STOMP, FRESH_SNACK, ROLLOUT
	end_trainer

	def_trainer 2, "Whitney"
	tr_mon 71, LICKILICKY @ LEFTOVERS, FEMALE
		tr_extra OBLIVIOUS, DEF_UP_SATK_DOWN
		tr_evs 252 HP, 252 Def, 4 SDf
		tr_moves KNOCK_OFF, ATTRACT, BODY_SLAM, SWORDS_DANCE
	tr_mon 72, GRANBULL @ ASSAULT_VEST, FEMALE
		tr_extra INTIMIDATE, ATK_UP_SATK_DOWN
		tr_evs 132 HP, 252 Atk, 124 SDf
		tr_moves PLAY_ROUGH, EARTHQUAKE, STONE_EDGE, BODY_SLAM
	tr_mon 74, CLEFABLE @ LIFE_ORB, FEMALE
		tr_extra MAGIC_GUARD, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 252 Def, 4 SDf
		tr_moves CALM_MIND, MOONBLAST, FRESH_SNACK, THUNDER_WAVE
	tr_mon 70, CHANSEY @ EVIOLITE, FEMALE
		tr_extra NATURAL_CURE, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 252 Def, 4 SDf
		tr_moves TOXIC, SEISMIC_TOSS, FRESH_SNACK, PROTECT
	tr_mon 72, WIGGLYTUFF @ THROAT_SPRAY, FEMALE
		tr_extra COMPETITIVE, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves NASTY_PLOT, HYPER_VOICE, MOONBLAST, FIRE_BLAST
	tr_mon 75, MILTANK @ METRONOME_I, FEMALE
		tr_extra SCRAPPY, ATK_UP_SATK_DOWN
		tr_evs 4 HP, 252 Atk, 252 Spe
		tr_moves DEFENSE_CURL, ROLLOUT, FRESH_SNACK, BODY_SLAM
	end_trainer


SECTION "MortyGroup", ROMX
MortyGroup:

	def_trainer_class MORTY
	def_trainer 1, "Morty"
	tr_mon 24, HAUNTER, MALE
		tr_extra LEVITATE
		tr_evs 64 Atk, 64 Spe
		tr_moves HYPNOSIS, ICE_PUNCH, NIGHT_SHADE, SHADOW_CLAW
if DEF(FAITHFUL)
	tr_mon 24, HAUNTER, MALE
		tr_extra LEVITATE
		tr_evs 64 SAt, 64 Spe
		tr_moves HYPNOSIS, CONFUSE_RAY, DISABLE, SHADOW_BALL
else
	tr_mon 24, NOCTOWL, MALE
		tr_extra INSOMNIA
		tr_evs 64 HP, 64 Spe
		tr_moves HYPNOSIS, FORESIGHT, CONFUSION, HEX
endc
	tr_mon 25, MISDREAVUS, MALE
		tr_extra LEVITATE
		tr_evs 64 SAt, 64 Spe
		tr_moves DISARM_VOICE, DARK_PULSE, NASTY_PLOT, SHADOW_BALL
	tr_mon 26, GENGAR @ WIDE_LENS, MALE
if DEF(FAITHFUL)
		tr_extra CURSED_BODY
else
		tr_extra LEVITATE
endc
		tr_evs 64 SAt, 64 Spe
		tr_moves HYPNOSIS, THUNDERBOLT, SHADOW_BALL, DREAM_EATER
	end_trainer

	def_trainer 2, "Morty"
	tr_mon 70, CURSOLA @ EJECT_BUTTON, MALE
		tr_extra PERISH_BODY, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 252 Def, 4 SDf
		tr_moves SCALD, SHADOW_BALL, POWER_GEM, PERISH_SONG
	tr_mon 72, NINETALES @ LEFTOVERS, MALE
		tr_extra FLASH_FIRE, SPE_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 Spe
		tr_moves CONFUSE_RAY, WILL_O_WISP, HEX, FLAMETHROWER
	tr_mon 71, MAROWAK @ THICK_CLUB, MALE | ALOLAN_FORM
		tr_extra ROCK_HEAD, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 252 Atk, 4 SDf
		tr_moves BONEMERANG, FLARE_BLITZ, ICE_PUNCH, SHADOW_CLAW
	tr_mon 73, MISMAGIUS @ LIFE_ORB, MALE
		tr_extra LEVITATE, SPE_UP_ATK_DOWN
		tr_evs 4 HP, 252 SAt, 252 Spe
		tr_moves SHADOW_BALL, THUNDERBOLT, DAZZLINGLEAM, NASTY_PLOT
if DEF(FAITHFUL)
	tr_mon 74, HAUNTER @ FOCUS_SASH, MALE
		tr_extra LEVITATE, SPE_UP_ATK_DOWN
		tr_evs 4 HP, 252 SAt, 252 Spe
		tr_moves DISABLE, SHADOW_BALL, DESTINY_BOND, PAIN_SPLIT
else
	tr_mon 74, NOCTOWL @ CHOICE_SPECS, MALE
		tr_extra TINTED_LENS, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves MOONBLAST, AIR_SLASH, SHADOW_BALL, HURRICANE
endc
	tr_mon 75, GENGAR @ SPELL_TAG, MALE
		tr_extra SHADOW_TAG, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves DISABLE, SHADOW_BALL, SLUDGE_BOMB, DESTINY_BOND
	end_trainer


SECTION "ChuckGroup", ROMX
ChuckGroup:

	def_trainer_class CHUCK
	def_trainer 1, "Chuck"
	tr_mon 30, PRIMEAPE, MALE
		tr_extra DEFIANT
		tr_evs 160 Atk
		tr_moves KARATE_CHOP, SEISMIC_TOSS, FEINT_ATTACK, DYNAMICPUNCH
	tr_mon 29, FARFETCH_D, MALE | GALARIAN_FORM
		tr_extra STEADFAST
		tr_evs 160 Atk
if DEF(FAITHFUL)
		tr_moves ROCK_SMASH, BODY_SLAM, FEINT_ATTACK, SWORDS_DANCE
else
		tr_moves REVERSAL, BODY_SLAM, FEINT_ATTACK, SWORDS_DANCE
endc
	tr_mon 28, HITMONTOP, MALE
		tr_extra INTIMIDATE
		tr_evs 160 Atk
		tr_moves BULK_UP, SUCKER_PUNCH, DOUBLE_KICK, RAPID_SPIN
	tr_mon 31, POLIWRATH @ ZOOM_LENS, MALE
		tr_extra WATER_ABSORB
		tr_evs 160 Atk
		tr_moves ICE_PUNCH, HYPNOSIS, WATERFALL, DYNAMICPUNCH
	end_trainer

	def_trainer 2, "Chuck"
	tr_mon 71, ANNIHILAPE @ CHOICE_SCARF, MALE
if DEF(FAITHFUL)
		tr_extra DEFIANT, ATK_UP_SATK_DOWN
else
		tr_extra GORILLA_TACTICS, ATK_UP_SATK_DOWN
endc
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves SHADOW_CLAW, CLOSE_COMBAT, STONE_EDGE, U_TURN
	tr_mon 73, SIRFETCH_D @ LEEK, MALE
		tr_extra SCRAPPY, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 252 Atk, 4 SDf
		tr_moves CLOSE_COMBAT, BRAVE_BIRD, NIGHT_SLASH, POISON_JAB
	tr_mon 72, HITMONCHAN @ PUNCHINGLOVE, MALE
		tr_extra IRON_FIST, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 252 Atk, 4 Def
		tr_moves THUNDERPUNCH, ICE_PUNCH, FIRE_PUNCH, MACH_PUNCH
	tr_mon 72, HITMONLEE @ MIRROR_HERB, MALE
		tr_extra UNBURDEN, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 Spe
		tr_moves SWAGGER, EARTHQUAKE, KNOCK_OFF, HI_JUMP_KICK
	tr_mon 72, HITMONTOP @ FOCUS_SASH, MALE
		tr_extra INTIMIDATE, SPE_UP_SATK_DOWN
		tr_evs 4 HP, 252 Atk, 252 Spe
		tr_moves RAPID_SPIN, STONE_EDGE, CLOSE_COMBAT, SUCKER_PUNCH
	tr_mon 75, POLIWRATH @ LEFTOVERS, MALE
		tr_extra WATER_ABSORB, SDEF_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SDf
		tr_moves WATERFALL, BULK_UP, BULLDOZE, DRAIN_PUNCH
	end_trainer


SECTION "JasmineGroup", ROMX
JasmineGroup:

	def_trainer_class JASMINE
	def_trainer 1, "Jasmine"
	tr_mon 34, SKARMORY, FEMALE
		tr_extra STURDY
		tr_evs 192 HP
		tr_moves MUD_SLAP, DRILL_PECK, SPIKES, STEEL_WING
	tr_mon 33, MAGNETON
		tr_extra MAGNET_PULL
		tr_evs 192 HP
		tr_moves SUPERSONIC, THUNDER_WAVE, THUNDERBOLT, TRI_ATTACK
	tr_mon 34, FORRETRESS, FEMALE
		tr_extra STURDY
		tr_evs 192 HP
		tr_moves SPIKES, GYRO_BALL, DEFENSE_CURL, ROLLOUT
	tr_mon 33, SCIZOR, FEMALE
		tr_extra TECHNICIAN
		tr_evs 192 HP
		tr_moves PURSUIT, AERIAL_ACE, METAL_CLAW, SLASH
	tr_mon 37, STEELIX @ LEFTOVERS, FEMALE
		tr_extra STURDY
		tr_evs 192 HP
		tr_moves BODY_SLAM, BULLDOZE, ROCK_SLIDE, IRON_TAIL
	end_trainer

	def_trainer 2, "Jasmine"
	tr_mon 73, FORRETRESS @ LIGHT_CLAY, FEMALE
		tr_extra STURDY, DEF_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SDf
		tr_moves TOXIC_SPIKES, LIGHT_SCREEN, EXPLOSION, REFLECT
	tr_mon 74, SKARMORY @ LEFTOVERS, FEMALE
		tr_extra STURDY, DEF_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SDf
		tr_moves SPIKES, ROAR, ROOST, BRAVE_BIRD
	tr_mon 72, MAGNEZONE @ ASSAULT_VEST
		tr_extra ANALYTIC, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves THUNDERBOLT, HP_GRASS, FLASH_CANNON, VOLT_SWITCH
if DEF(FAITHFUL)
	tr_mon 72, DUGTRIO @ FOCUS_SASH, FEMALE | ALOLAN_FORM
		tr_extra TANGLING_HAIR, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves EARTHQUAKE, STONE_EDGE, IRON_HEAD, REVERSAL
else
	tr_mon 72, RHYPERIOR @ WEAK_POLICY, FEMALE
		tr_extra SOLID_ROCK, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 Atk
		tr_moves EARTHQUAKE, STONE_EDGE, MEGAHORN, IRON_HEAD
endc
	tr_mon 75, STEELIX @ LIFE_ORB, FEMALE
		tr_extra SHEER_FORCE, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves EARTHQUAKE, ROCK_SLIDE, CRUNCH, IRON_HEAD
	end_trainer


SECTION "PryceGroup", ROMX
PryceGroup:

	def_trainer_class PRYCE
	def_trainer 1, "Pryce"
	tr_mon 39, DEWGONG @ CHESTO_BERRY, MALE
		tr_extra HYDRATION
		tr_evs 224 HP
		tr_moves WATERFALL, REST, RAIN_DANCE, AURORA_BEAM
	tr_mon 38, SNEASEL, MALE
		tr_extra INNER_FOCUS
		tr_evs 224 Atk
		tr_moves SWORDS_DANCE, ICICLE_CRASH, SCREECH, SLASH
	tr_mon 38, CLOYSTER, MALE
		tr_extra SHELL_ARMOR
		tr_evs 224 HP
		tr_moves DEFENSE_CURL, SUPERSONIC, WATER_PULSE, ICE_SHARD
	tr_mon 40, LAPRAS, MALE
		tr_extra WATER_ABSORB
		tr_evs 224 HP
		tr_moves SING, CONFUSE_RAY, ANCIENTPOWER, ICE_BEAM
	tr_mon 42, MAMOSWINE @ SITRUS_BERRY, MALE
		tr_extra OBLIVIOUS
		tr_evs 224 Atk
		tr_moves MAGNITUDE, ANCIENTPOWER, AVALANCHE, FURY_STRIKES
	end_trainer

	def_trainer 2, "Pryce"
	tr_mon 73, NINETALES @ ICY_ROCK, MALE | ALOLAN_FORM
		tr_extra SNOW_WARNING, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves BLIZZARD, MOONBLAST, DARK_PULSE, NASTY_PLOT
	tr_mon 73, CLOYSTER @ WHITE_HERB, MALE
		tr_extra SKILL_LINK, SPE_UP_SDEF_DOWN
		tr_evs 252 Atk, 4 SAt, 252 Spe
		tr_moves SHELL_SMASH, ICICLE_SPEAR, ROCK_BLAST, SURF
	tr_mon 72, WEAVILE @ LIFE_ORB, MALE
if DEF(FAITHFUL)
		tr_extra PRESSURE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves SWORDS_DANCE, ICICLE_CRASH, ICE_SHARD, KNOCK_OFF
else
		tr_extra TECHNICIAN, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves SWORDS_DANCE, ICICLE_CRASH, ICE_SHARD, BITE
endc
	tr_mon 71, GLACEON @ ASSAULT_VEST, MALE
if DEF(FAITHFUL)
		tr_extra SNOW_CLOAK, SATK_UP_ATK_DOWN
else
		tr_extra SNOW_WARNING, SATK_UP_ATK_DOWN
endc
		tr_evs 252 HP, 4 SDf, 252 SAt
		tr_moves BLIZZARD, EARTH_POWER, SHADOW_BALL, MIRROR_COAT
	tr_mon 73, LAPRAS @ LEFTOVERS, MALE
		tr_extra WATER_ABSORB, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves SING, SURF, ICE_BEAM, DREAM_EATER
	tr_mon 75, MAMOSWINE @ FOCUS_SASH, MALE
		tr_extra THICK_FAT, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 Atk
		tr_moves EARTHQUAKE, AVALANCHE, STONE_EDGE, KNOCK_OFF
	end_trainer


SECTION "ClairGroup", ROMX
ClairGroup:

	def_trainer_class CLAIR
	def_trainer 1, "Clair"
	tr_mon 43, GYARADOS, FEMALE
		tr_extra INTIMIDATE
		tr_evs 4 Atk, 252 Spe
		tr_moves CRUNCH, THRASH, DRAGON_PULSE, AQUA_TAIL
	tr_mon 45, YANMEGA, FEMALE
		tr_extra SPEED_BOOST
		tr_evs 4 HP, 252 SAt
if DEF(FAITHFUL)
		tr_moves BUG_BUZZ, AIR_SLASH, ANCIENTPOWER, DOUBLE_TEAM
else
		tr_moves BUG_BUZZ, DRAGON_PULSE, ANCIENTPOWER, DOUBLE_TEAM
endc
	tr_mon 44, DRAGONAIR, FEMALE
		tr_extra SHED_SKIN
		tr_evs 128 HP, 128 Spe
		tr_moves THUNDER_WAVE, AQUA_TAIL, FLAMETHROWER, DRAGON_PULSE
	tr_mon 44, AMPHAROS, FEMALE
		tr_extra STATIC
		tr_evs 128 HP, 128 SAt
		tr_moves THUNDER_WAVE, POWER_GEM, THUNDERBOLT, DRAGON_PULSE
	tr_mon 44, DRAGONAIR, FEMALE
		tr_extra SHED_SKIN
		tr_evs 128 HP, 128 SAt
		tr_moves THUNDER_WAVE, THUNDERBOLT, ICE_BEAM, DRAGON_PULSE
	tr_mon 47, KINGDRA @ SHELL_BELL, FEMALE
		tr_extra SNIPER
		tr_evs 252 SAt, 4 Spe
		tr_moves SMOKESCREEN, HYPER_BEAM, DRAGON_PULSE, SURF
	end_trainer

	def_trainer 2, "Clair"
	tr_mon 72, GYARADOS @ LEFTOVERS, FEMALE
		tr_extra INTIMIDATE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves DRAGON_DANCE, WATERFALL, FLY, EARTHQUAKE
	tr_mon 74, EXEGGUTOR @ LUM_BERRY, FEMALE | ALOLAN_FORM
		tr_extra HARVEST, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves REST, SLEEP_POWDER, GIGA_DRAIN, DRAGON_PULSE
	tr_mon 73, DRAGONITE @ CHOICE_BAND, FEMALE
		tr_extra MULTISCALE, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves OUTRAGE, EXTREMESPEED, FIRE_PUNCH, IRON_HEAD
if DEF(FAITHFUL)
	tr_mon 73, DRAGONITE @ FOCUS_SASH, FEMALE
		tr_extra INNER_FOCUS, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves DRAGON_DANCE, DRAGON_CLAW, WATERFALL, WING_ATTACK
else
	tr_mon 73, AMPHAROS @ ASSAULT_VEST, FEMALE
		tr_extra MOLD_BREAKER, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves VOLT_SWITCH, POWER_GEM, THUNDERBOLT, DRAGON_PULSE
endc
	tr_mon 74, DRAGONAIR @ EVIOLITE, FEMALE
		tr_extra MARVEL_SCALE
		tr_evs 252 HP, 4 Def, 252 Atk
		tr_moves DRAGON_DANCE, EXTREMESPEED, OUTRAGE, AQUA_TAIL
	tr_mon 75, KINGDRA @ CHESTO_BERRY, FEMALE
		tr_extra SNIPER, SPE_UP_SATK_DOWN
		tr_evs 252 HP, 4 Atk, 252 Spe
		tr_moves DRAGON_DANCE, WATERFALL, OUTRAGE, REST
	end_trainer


SECTION "WillGroup", ROMX
WillGroup:

	def_trainer_class WILL
	def_trainer 1, "Will"
	tr_mon 48, WYRDEER @ TWISTEDSPOON, MALE
		tr_extra INTIMIDATE
		tr_evs 252 HP, 36 Spe
		tr_moves PSYCHIC_M, SHADOW_BALL, CALM_MIND, HYPNOSIS
	tr_mon 49, JYNX @ NEVERMELTICE, FEMALE
		tr_extra DRY_SKIN
		tr_evs 144 SAt, 144 Spe
		tr_moves NASTY_PLOT, DRAINING_KISS, ICE_BEAM, PSYCHIC_M
	tr_mon 50, EXEGGUTOR @ MIRACLE_SEED, MALE
		tr_extra CHLOROPHYLL
		tr_evs 144 HP, 144 SAt
		tr_moves REFLECT, LEECH_SEED, SEED_BOMB, PSYCHIC_M
	tr_mon 50, ALAKAZAM @ LUM_BERRY, MALE
		tr_extra SYNCHRONIZE
		tr_evs 144 HP, 144 SAt
		tr_moves CALM_MIND, RECOVER, SHADOW_BALL, PSYCHIC_M
	tr_mon 49, SLOWBRO @ SITRUS_BERRY, MALE
		tr_extra OWN_TEMPO
		tr_evs 144 HP, 144 SDf
		tr_moves SURF, CALM_MIND, FLAMETHROWER, PSYCHIC_M
	tr_mon 51, XATU @ LEFTOVERS, MALE
		tr_extra SYNCHRONIZE
		tr_evs 4 HP, 252 SAt
		tr_moves AIR_SLASH, CONFUSE_RAY, GIGA_DRAIN, FUTURE_SIGHT
	end_trainer

	def_trainer 2, "Will"
	tr_mon 67, WYRDEER @ ASSAULT_VEST, MALE
		tr_extra INTIMIDATE, SATK_UP_SPE_DOWN
		tr_evs 252 HP, 4 Atk, 252 SAt
		tr_moves SHADOW_BALL, MEGAHORN, EARTHQUAKE, PSYCHIC_M
	tr_mon 68, JYNX @ FOCUS_SASH, FEMALE
		tr_extra DRY_SKIN, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves NASTY_PLOT, DRAINING_KISS, ICE_BEAM, PSYCHIC_M
	tr_mon 68, EXEGGUTOR @ ROOM_SERVICE, MALE
		tr_extra HARVEST, SATK_UP_SPE_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves TRICK_ROOM, GIGA_DRAIN, SLEEP_POWDER, PSYCHIC_M
	tr_mon 69, ALAKAZAM @ LIFE_ORB, MALE
		tr_extra SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves HP_FIRE, FOCUS_BLAST, SHADOW_BALL, PSYCHIC_M
	tr_mon 69, SLOWBRO @ ROCKY_HELMET, MALE
		tr_extra DEF_UP_ATK_DOWN
		tr_evs 252 HP, 4 SAt, 252 Def
		tr_moves SURF, PSYCHIC_M, CALM_MIND, RECOVER
	tr_mon 70, XATU @ LEFTOVERS, MALE
		tr_extra SPE_UP_ATK_DOWN
		tr_evs 252 HP, 4 SAt, 252 Spe
		tr_moves RECOVER, FUTURE_SIGHT, DAZZLINGLEAM, CALM_MIND
	end_trainer


SECTION "KogaGroup", ROMX
KogaGroup:

	def_trainer_class KOGA

	; Yellow KOGA #1: FuchsiaGym
	def_trainer 1, "Koga"
	tr_mon 44, VENONAT
		tr_moves TOXIC, TACKLE, SLEEP_POWDER, PSYCHIC_M
	tr_mon 46, VENONAT
		tr_moves TOXIC, PSYBEAM, SUPERSONIC, PSYCHIC_M
	tr_mon 48, VENONAT
		tr_moves TOXIC, DOUBLE_EDGE, SLEEP_POWDER, PSYCHIC_M
	tr_mon 50, VENOMOTH @ SITRUS_BERRY
		tr_moves LEECH_LIFE, DOUBLE_TEAM, PSYCHIC_M, TOXIC
	end_trainer



SECTION "BrunoGroup", ROMX
BrunoGroup:

	def_trainer_class BRUNO

	; Yellow BRUNO #1: BrunosRoom
	def_trainer 1, "Bruno"
	tr_mon 53, ONIX @ HARD_STONE
		tr_moves ROCK_SLIDE, SCREECH, BODY_SLAM, DIG
	tr_mon 55, HITMONCHAN @ BLACK_BELT
		tr_moves ICE_PUNCH, THUNDERPUNCH, FIRE_PUNCH, DOUBLE_TEAM
	tr_mon 55, HITMONLEE @ BLACK_BELT
		tr_moves DOUBLE_KICK, HI_JUMP_KICK, DOUBLE_TEAM
	tr_mon 56, ONIX @ HARD_STONE
		tr_moves ROCK_SLIDE, SCREECH, BODY_SLAM, EARTHQUAKE
	tr_mon 58, MACHAMP @ LEFTOVERS
		tr_moves LEER, KARATE_CHOP, STRENGTH, CROSS_CHOP
	end_trainer



SECTION "KarenGroup", ROMX
KarenGroup:

	def_trainer_class KAREN
	def_trainer 1, "Karen"
	tr_mon 53, UMBREON @ LEFTOVERS, FEMALE
		tr_extra SYNCHRONIZE
		tr_evs 252 HP, 132 Def
		tr_moves MUD_SLAP, CONFUSE_RAY, FEINT_ATTACK, MEAN_LOOK
	tr_mon 53, PERSIAN @ FAIRYFEATHER, FEMALE | ALOLAN_FORM
		tr_extra TECHNICIAN
		tr_evs 252 HP, 132 Atk
		tr_moves NIGHT_SLASH, FEINT_ATTACK, SCREECH, PLAY_ROUGH
	tr_mon 54, WEAVILE @ KINGS_ROCK, FEMALE
		tr_extra PRESSURE
		tr_evs 252 Atk, 132 Spe
		tr_moves SWORDS_DANCE, SCREECH, NIGHT_SLASH, ICE_PUNCH
	tr_mon 55, GENGAR @ SPELL_TAG, FEMALE
		tr_extra CURSED_BODY
		tr_evs 252 SAt, 132 Spe
		tr_moves SHADOW_BALL, WILL_O_WISP, CURSE, DESTINY_BOND
	tr_mon 55, HONCHKROW @ BLACKGLASSES, FEMALE
		tr_extra SUPER_LUCK
		tr_evs 132 Atk, 252 Spe
		tr_moves DRILL_PECK, SUCKER_PUNCH, PURSUIT, BRAVE_BIRD
	tr_mon 57, HOUNDOOM @ CHARCOAL, FEMALE
		tr_extra FLASH_FIRE
		tr_evs 192 SAt, 192 Spe
		tr_moves ROAR, PURSUIT, FLAMETHROWER, DARK_PULSE
	end_trainer

	def_trainer 2, "Karen"
	tr_mon 71, UMBREON @ LEFTOVERS, FEMALE
if DEF(FAITHFUL)
		tr_extra SYNCHRONIZE, DEF_UP_ATK_DOWN
else
		tr_extra MAGIC_GUARD, DEF_UP_ATK_DOWN
endc
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves DARK_PULSE, CALM_MIND, HEALINGLIGHT, TOXIC
	tr_mon 72, WEAVILE @ NEVERMELTICE, FEMALE
if DEF(FAITHFUL)
		tr_extra PRESSURE, SPE_UP_ATK_DOWN
else
		tr_extra TECHNICIAN, SPE_UP_SATK_DOWN
endc
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves SWORDS_DANCE, ICE_SHARD, BITE, ICICLE_CRASH
	tr_mon 74, GENGAR @ BLACK_SLUDGE, FEMALE
if DEF(FAITHFUL)
		tr_extra CURSED_BODY, SPE_UP_ATK_DOWN
else
		tr_extra LEVITATE, SPE_UP_ATK_DOWN
endc
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves SHADOW_BALL, SLUDGE_BOMB, FOCUS_BLAST, DESTINY_BOND
	tr_mon 73, HONCHKROW @ BLACKGLASSES, FEMALE
		tr_extra MOXIE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves PURSUIT, SUCKER_PUNCH, NIGHT_SLASH, BRAVE_BIRD
	tr_mon 74, TYRANITAR @ ASSAULT_VEST, FEMALE
if DEF(FAITHFUL)
		tr_extra UNNERVE, ATK_UP_SATK_DOWN
else
		tr_extra BATTLE_ARMOR, ATK_UP_SATK_DOWN
endc
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves STONE_EDGE, CRUNCH, EARTHQUAKE, PURSUIT
	tr_mon 76, HOUNDOOM @ FOCUS_SASH, FEMALE
		tr_extra FLASH_FIRE, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves SLUDGE_BOMB, NASTY_PLOT, FIRE_BLAST, DARK_PULSE
	end_trainer


SECTION "ChampionGroup", ROMX
ChampionGroup:

	def_trainer_class CHAMPION

	; Yellow LANCE #1: LancesRoom
	def_trainer 1, "Lance"
	tr_mon 58, GYARADOS @ MYSTIC_WATER
		tr_moves DRAGON_RAGE, LEER, HYDRO_PUMP, HYPER_BEAM
	tr_mon 56, DRAGONAIR @ DRAGON_FANG
		tr_moves THUNDER_WAVE, BODY_SLAM, THUNDERBOLT, HYPER_BEAM
	tr_mon 56, DRAGONAIR @ DRAGON_FANG
		tr_moves BUBBLE_BEAM, WRAP, ICE_BEAM, HYPER_BEAM
	tr_mon 60, AERODACTYL @ HARD_STONE
		tr_moves WING_ATTACK, SWIFT, FLY, HYPER_BEAM
	tr_mon 62, DRAGONITE @ LEFTOVERS
		tr_moves BLIZZARD, FIRE_BLAST, THUNDER, HYPER_BEAM
	end_trainer



SECTION "BrockGroup", ROMX
BrockGroup:

	def_trainer_class BROCK

	; Yellow BROCK #1: PewterGym
	def_trainer 1, "Brock"
	tr_mon 10, GEODUDE
		tr_moves TACKLE
	tr_mon 12, ONIX @ ORAN_BERRY
		tr_moves TACKLE, SCREECH, WRAP, COUNTER
	end_trainer



SECTION "MistyGroup", ROMX
MistyGroup:

	def_trainer_class MISTY

	; Yellow MISTY #1: CeruleanGym
	def_trainer 1, "Misty"
	tr_mon 18, STARYU
		tr_moves TACKLE, WATER_GUN
	tr_mon 21, STARMIE @ SITRUS_BERRY
		tr_moves TACKLE, WATER_GUN, DEFENSE_CURL, BUBBLE_BEAM
	end_trainer



SECTION "LtSurgeGroup", ROMX
LtSurgeGroup:

	def_trainer_class LT_SURGE

	; Yellow LT_SURGE #1: VermilionGym
	def_trainer 1, "Surge"
	tr_mon 28, RAICHU @ SITRUS_BERRY
		tr_moves THUNDERBOLT, DRAIN_PUNCH, HI_JUMP_KICK, GROWL
	end_trainer



SECTION "ErikaGroup", ROMX
ErikaGroup:

	def_trainer_class ERIKA

	; Yellow ERIKA #1: CeladonGym
	def_trainer 1, "Erika"
	tr_mon 30, TANGELA
		tr_moves WRAP, MEGA_DRAIN, VINE_WHIP
	tr_mon 32, WEEPINBELL
		tr_moves RAZOR_LEAF, SLEEP_POWDER, STUN_SPORE, ACID
	tr_mon 32, GLOOM @ SITRUS_BERRY
		tr_moves PETAL_DANCE, STUN_SPORE, SLEEP_POWDER, ACID
	end_trainer



SECTION "JanineGroup", ROMX
JanineGroup:

	def_trainer_class JANINE
	def_trainer 1, "Janine"
	tr_mon 64, CROBAT, FEMALE
		tr_extra INNER_FOCUS
		tr_evs 252 Atk, 164 Spe
		tr_moves SCREECH, TOXIC, CONFUSE_RAY, AERIAL_ACE
	tr_mon 61, ARIADOS, FEMALE
		tr_extra SWARM
		tr_evs 252 Atk, 164 SAt
		tr_moves AGILITY, POISON_JAB, SUCKER_PUNCH, LEECH_LIFE
	tr_mon 62, QWILFISH, FEMALE
		tr_extra POISON_POINT
		tr_evs 252 HP, 164 Atk
		tr_moves AQUA_TAIL, POISON_JAB, SPIKES, MINIMIZE
	tr_mon 64, NIDOQUEEN, FEMALE
		tr_extra POISON_POINT
		tr_evs 208 SAt, 208 Spe
		tr_moves EARTH_POWER, HEALINGLIGHT, SLUDGE_BOMB, ICE_BEAM
	tr_mon 63, WEEZING, FEMALE
		tr_extra LEVITATE
		tr_evs 252 SAt, 164 HP
		tr_moves SLUDGE_BOMB, THUNDER, FIRE_BLAST, EXPLOSION
	tr_mon 66, VENOMOTH @ SITRUS_BERRY, FEMALE
		tr_extra TINTED_LENS
		tr_evs 208 SAt, 208 Spe
		tr_moves SLUDGE_BOMB, DOUBLE_TEAM, BUG_BUZZ, PSYCHIC_M
	end_trainer

	def_trainer 2, "Janine"
	tr_mon 73, CROBAT @ CHOICE_BAND, FEMALE
		tr_extra INNER_FOCUS, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves U_TURN, POISON_JAB, BRAVE_BIRD, CRUNCH
	tr_mon 72, ARIADOS @ FOCUS_SASH, FEMALE
		tr_extra SWARM, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves TOXIC_SPIKES, POISON_JAB, SUCKER_PUNCH, LEECH_LIFE
	tr_mon 72, QWILFISH @ LEFTOVERS, FEMALE
		tr_extra INTIMIDATE, SPE_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 Spe
		tr_moves AQUA_TAIL, POISON_JAB, SPIKES, EXPLOSION
	tr_mon 74, NIDOQUEEN @ LIFE_ORB, FEMALE
		tr_extra SHEER_FORCE, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves EARTH_POWER, HEALINGLIGHT, SLUDGE_BOMB, ICE_BEAM
	tr_mon 73, WEEZING @ ASSAULT_VEST, FEMALE
		tr_extra LEVITATE
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves SLUDGE_BOMB, FIRE_BLAST, THUNDERBOLT, EXPLOSION
	tr_mon 75, VENOMOTH @ BRIGHTPOWDER, FEMALE
		tr_extra TINTED_LENS, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves SLUDGE_BOMB, DOUBLE_TEAM, SLEEP_POWDER, BUG_BUZZ
	end_trainer


SECTION "SabrinaGroup", ROMX
SabrinaGroup:

	def_trainer_class SABRINA

	; Yellow SABRINA #1: SaffronGym
	def_trainer 1, "Sabrina"
	tr_mon 50, ABRA
		tr_moves FLASH
	tr_mon 50, KADABRA
		tr_moves CALM_MIND, RECOVER, PSYCHIC_M, PSYBEAM
	tr_mon 50, ALAKAZAM @ SITRUS_BERRY
		tr_moves PSYBEAM, RECOVER, PSYCHIC_M, REFLECT
	end_trainer



SECTION "BlaineGroup", ROMX
BlaineGroup:

	def_trainer_class BLAINE

	; Yellow BLAINE #1: CinnabarGym
	def_trainer 1, "Blaine"
	tr_mon 48, NINETALES
		tr_moves FLAMETHROWER, LEER, QUICK_ATTACK, CONFUSE_RAY
	tr_mon 50, RAPIDASH
		tr_moves STOMP, GROWL, FIRE_SPIN, TAKE_DOWN
	tr_mon 54, ARCANINE @ SITRUS_BERRY
		tr_moves FLAMETHROWER, FIRE_BLAST, REFLECT, TAKE_DOWN
	end_trainer



SECTION "BlueGroup", ROMX
BlueGroup:

	def_trainer_class BLUE
	def_trainer 1, "Blue"
	tr_mon 67, PIDGEOT @ FOCUS_SASH, MALE
		tr_extra NO_GUARD, SPE_UP_ATK_DOWN
		tr_evs 4 HP, 252 SAt, 252 Spe
		tr_moves HURRICANE, FOCUS_BLAST, U_TURN, ROOST
	tr_mon 69, UMBREON, MALE
if DEF(FAITHFUL)
		tr_extra SYNCHRONIZE
else
		tr_extra MAGIC_GUARD
endc
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves HEALINGLIGHT, TOXIC, FEINT_ATTACK, PROTECT
	tr_mon 66, EXEGGUTOR @ ROOM_SERVICE, MALE
		tr_extra HARVEST
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves PSYCHIC_M, SLUDGE_BOMB, TRICK_ROOM, GIGA_DRAIN
	tr_mon 68, RHYPERIOR @ ASSAULT_VEST, MALE
		tr_extra SOLID_ROCK, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves STONE_EDGE, EARTHQUAKE, MEGAHORN, AVALANCHE
	tr_mon 68, ARCANINE @ CHARCOAL, MALE
		tr_extra INTIMIDATE
		tr_evs 252 Atk, 4 SAt, 252 Spe
		tr_moves FLAMETHROWER, WILD_CHARGE, EXTREMESPEED, FLAME_CHARGE
	tr_mon 70, BLASTOISE @ MYSTIC_WATER, MALE
		tr_extra TORRENT
		tr_evs 252 HP, 4 Atk, 252 SAt
if DEF(FAITHFUL)
		tr_moves SURF, ICE_BEAM, BODY_SLAM, EARTHQUAKE
else
		tr_moves SURF, ICE_BEAM, FLASH_CANNON, EARTHQUAKE
endc
	end_trainer

	def_trainer 2, "Blue"
	tr_mon 73, PIDGEOT @ FOCUS_SASH, MALE
		tr_extra NO_GUARD, SPE_UP_ATK_DOWN
		tr_evs 4 HP, 252 SAt, 252 Spe
		tr_moves HURRICANE, FOCUS_BLAST, U_TURN, ROOST
	tr_mon 74, UMBREON @ LEFTOVERS, MALE
if DEF(FAITHFUL)
		tr_extra SYNCHRONIZE, DEF_UP_ATK_DOWN
else
		tr_extra MAGIC_GUARD
endc
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves DARK_PULSE, TOXIC, HEALINGLIGHT, PROTECT
	tr_mon 74, EXEGGUTOR @ CUSTAP_BERRY, MALE
		tr_extra HARVEST, SATK_UP_SPE_DOWN
		tr_evs 252 HP, 4 Atk, 252 SAt
		tr_moves PSYCHIC_M, LOW_KICK, ENERGY_BALL, ENDURE
	tr_mon 74, TYRANITAR @ ASSAULT_VEST, MALE
		tr_extra SAND_STREAM, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves STONE_EDGE, CRUNCH, EARTHQUAKE, AVALANCHE
	tr_mon 74, ARCANINE @ CHOICE_BAND, MALE
		tr_extra INTIMIDATE, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves CLOSE_COMBAT, OUTRAGE, FLARE_BLITZ, EXTREMESPEED
	tr_mon 75, BLASTOISE @ WHITE_HERB, MALE
		tr_extra MEGA_LAUNCHER, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 SDf, 252 Spe
		tr_moves WATER_PULSE, DRAGON_PULSE, FLASH_CANNON, SHELL_SMASH
	end_trainer


SECTION "RedGroup", ROMX
RedGroup:

	def_trainer_class RED
	def_trainer 1, "Red"
	tr_mon 86, LAPRAS @ WHITE_HERB, MALE
		tr_extra WATER_ABSORB, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves ICE_BEAM, THUNDERBOLT, SURF, SHELL_SMASH
	tr_mon 90, PIKACHU @ LIGHT_BALL, MALE | PIKACHU_RED_FORM
		tr_extra LIGHTNING_ROD, SPE_UP_SDEF_DOWN
		tr_evs 252 SAt, 4 Atk, 252 Spe
		tr_moves THUNDERBOLT, SURF, IRON_TAIL, EXTREMESPEED
	tr_mon 84, ESPEON @ LIFE_ORB, MALE
		tr_extra MAGIC_BOUNCE, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 SDf, 252 Spe
		tr_moves PSYCHIC_M, HEALINGLIGHT, DAZZLINGLEAM, SHADOW_BALL
	tr_mon 85, MACHAMP @ ASSAULT_VEST, MALE
		tr_extra NO_GUARD, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves DYNAMICPUNCH, EARTHQUAKE, STONE_EDGE, POISON_JAB
	tr_mon 87, SNORLAX @ LEFTOVERS, MALE
		tr_extra THICK_FAT, DEF_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves BODY_SLAM, CRUNCH, CURSE, REST
	tr_mon 88, CHARIZARD @ SAFE_GOGGLES, MALE
if DEF(FAITHFUL)
		tr_extra BLAZE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves FLARE_BLITZ, SWORDS_DANCE, EARTHQUAKE, AERIAL_ACE
else
		tr_extra TOUGH_CLAWS, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves FLARE_BLITZ, SWORDS_DANCE, EARTHQUAKE, DRAGON_CLAW
endc
	end_trainer


SECTION "LeafGroup", ROMX
LeafGroup:

	def_trainer_class LEAF
	def_trainer 1, "Green"
	tr_mon 96, GENGAR @ BLACK_SLUDGE, FEMALE
if DEF(FAITHFUL)
		tr_extra CURSED_BODY, SPE_UP_ATK_DOWN
else
		tr_extra LEVITATE, SPE_UP_ATK_DOWN
endc
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves SHADOW_BALL, SLUDGE_BOMB, THUNDERBOLT, WILL_O_WISP
	tr_mon 97, KANGASKHAN @ ASSAULT_VEST, FEMALE
if DEF(FAITHFUL)
		tr_extra SCRAPPY, ATK_UP_SATK_DOWN
else
		tr_extra PARENTAL_BOND, ATK_UP_SATK_DOWN
endc
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves BODY_SLAM, CRUNCH, EARTHQUAKE, ICE_PUNCH
if DEF(FAITHFUL)
	tr_mon 98, MOLTRES @ LIFE_ORB
		tr_extra FLAME_BODY, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves FIRE_BLAST, AIR_SLASH, HP_ICE, ROOST
else
	tr_mon 98, MOLTRES @ HEAT_ROCK
		tr_extra DROUGHT, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves FIRE_BLAST, AIR_SLASH, SOLAR_BEAM, SUNNY_DAY
endc
	tr_mon 100, VENUSAUR @ MIRACLE_SEED, FEMALE
if DEF(FAITHFUL)
		tr_extra THICK_FAT, SPE_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves GIGA_DRAIN, SLUDGE_BOMB, GROWTH, SLEEP_POWDER
else
		tr_extra CHLOROPHYLL, SPE_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves GIGA_DRAIN, SLUDGE_BOMB, GROWTH, HP_FIRE
endc
	tr_mon 95, SYLVEON @ CHESTO_BERRY, FEMALE
		tr_extra PIXILATE, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 4 SAt, 252 Def
		tr_moves EARTH_POWER, REST, CALM_MIND, HYPER_VOICE
	tr_mon 99, MEW @ LEFTOVERS, FEMALE
		tr_extra SPE_UP_ATK_DOWN
		tr_evs 252 HP, 4 SAt, 252 Spe
		tr_moves NASTY_PLOT, PSYCHIC_M, AURA_SPHERE, RECOVER
end_trainer


SECTION "Rival0Group", ROMX
Rival0Group:

	def_trainer_class RIVAL0
	def_trainer 1, "boy"
	tr_mon 4, RATTATA
	tr_mon 5, CHIKORITA @ ORAN_BERRY
	end_trainer

	def_trainer 2, "boy"
	tr_mon 4, RATTATA
	tr_mon 5, CYNDAQUIL @ ORAN_BERRY
	end_trainer

	def_trainer 3, "boy"
	tr_mon 4, RATTATA
	tr_mon 5, TOTODILE @ ORAN_BERRY
	end_trainer


SECTION "Rival1Group", ROMX
Rival1Group:

	; For EV spreads, keep continuity until pre-E4 (need Surf to lose EVs).
	def_trainer_class RIVAL1
	def_trainer RIVAL1_4, "<RIVAL>"
	tr_mon 14, GASTLY, MALE
		tr_extra LEVITATE
		tr_evs 72 Spe
		tr_moves LICK, DISABLE, MEAN_LOOK, CURSE
	tr_mon 16, ZUBAT, MALE
		tr_extra INNER_FOCUS
		tr_evs 72 Spe
		tr_moves GUST, BITE, ASTONISH, SUPERSONIC
	tr_mon 15, GEODUDE, MALE
		tr_extra STURDY
		tr_evs 72 HP
		tr_moves DEFENSE_CURL, ROLLOUT, MAGNITUDE, RAPID_SPIN
	tr_mon 18, BAYLEEF @ ORAN_BERRY, MALE
		tr_extra OVERGROW
		tr_evs 72 Atk
		tr_moves RAZOR_LEAF, POISONPOWDER, HEALINGLIGHT, REFLECT ; No Light Screen
	end_trainer

	def_trainer RIVAL1_5, "<RIVAL>"
	tr_mon 14, GASTLY, MALE
		tr_extra LEVITATE
		tr_evs 72 Spe
		tr_moves LICK, DISABLE, MEAN_LOOK, CURSE
	tr_mon 16, ZUBAT, MALE
		tr_extra INNER_FOCUS
		tr_evs 72 Spe
		tr_moves GUST, BITE, ASTONISH, SUPERSONIC
	tr_mon 15, GEODUDE, MALE
		tr_extra STURDY
		tr_evs 72 HP
		tr_moves DEFENSE_CURL, ROLLOUT, MAGNITUDE, RAPID_SPIN
	tr_mon 18, QUILAVA @ ORAN_BERRY, MALE
		tr_extra BLAZE
		tr_evs 72 SAt
		tr_moves QUICK_ATTACK, EMBER, SMOKESCREEN, LEER
	end_trainer

	def_trainer RIVAL1_6, "<RIVAL>"
	tr_mon 14, GASTLY, MALE
		tr_extra LEVITATE
		tr_evs 72 Spe
		tr_moves LICK, DISABLE, MEAN_LOOK, CURSE
	tr_mon 16, ZUBAT, MALE
		tr_extra INNER_FOCUS
		tr_evs 72 Spe
		tr_moves GUST, BITE, ASTONISH, SUPERSONIC
	tr_mon 15, GEODUDE, MALE
		tr_extra STURDY
		tr_evs 72 HP
		tr_moves DEFENSE_CURL, ROLLOUT, MAGNITUDE, RAPID_SPIN
	tr_mon 18, CROCONAW @ ORAN_BERRY, MALE
		tr_extra TORRENT
		tr_evs 72 Spe
		tr_moves WATER_GUN, RAGE, BITE, LEER
	end_trainer

	def_trainer RIVAL1_7, "<RIVAL>"
	tr_mon 20, HAUNTER, MALE
		tr_extra LEVITATE
		tr_evs 104 Spe
		tr_moves LICK, CONFUSE_RAY, MEAN_LOOK, CURSE
	tr_mon 18, MAGNEMITE
		tr_extra MAGNET_PULL
		tr_evs 104 Spe
		tr_moves TACKLE, THUNDERSHOCK, SUPERSONIC, SONIC_BOOM
	tr_mon 19, DROWZEE, MALE
		tr_extra INSOMNIA
		tr_evs 104 Spe
		tr_moves HYPNOSIS, CONFUSION, HEADBUTT, LOW_KICK
	tr_mon 20, ZUBAT, MALE
		tr_extra INNER_FOCUS
		tr_evs 104 Spe
		tr_moves ABSORB, SUPERSONIC, BITE, CONFUSE_RAY
	tr_mon 22, BAYLEEF @ ORAN_BERRY, MALE
		tr_extra OVERGROW
		tr_evs 72 Atk, 32 SAt
		tr_moves REFLECT, RAZOR_LEAF, POISONPOWDER, DISARM_VOICE
	end_trainer

	def_trainer RIVAL1_8, "<RIVAL>"
	tr_mon 20, HAUNTER, MALE
		tr_extra LEVITATE
		tr_evs 104 Spe
		tr_moves LICK, CONFUSE_RAY, MEAN_LOOK, CURSE
	tr_mon 18, MAGNEMITE
		tr_extra MAGNET_PULL
		tr_evs 104 Spe
		tr_moves TACKLE, THUNDERSHOCK, SUPERSONIC, SONIC_BOOM
	tr_mon 19, DROWZEE, MALE
		tr_extra INSOMNIA
		tr_evs 104 Spe
		tr_moves HYPNOSIS, CONFUSION, HEADBUTT, LOW_KICK
	tr_mon 20, ZUBAT, MALE
		tr_extra INNER_FOCUS
		tr_evs 104 Spe
		tr_moves ABSORB, SUPERSONIC, BITE, CONFUSE_RAY
	tr_mon 22, QUILAVA @ ORAN_BERRY, MALE
		tr_extra BLAZE
		tr_evs 72 SAt, 32 Spe
		tr_moves LEER, SMOKESCREEN, EMBER, QUICK_ATTACK
	end_trainer

	def_trainer RIVAL1_9, "<RIVAL>"
	tr_mon 20, HAUNTER, MALE
		tr_extra LEVITATE
		tr_evs 104 Spe
		tr_moves LICK, CONFUSE_RAY, MEAN_LOOK, CURSE
	tr_mon 18, MAGNEMITE
		tr_extra MAGNET_PULL
		tr_evs 104 Spe
		tr_moves TACKLE, THUNDERSHOCK, SUPERSONIC, SONIC_BOOM
	tr_mon 19, DROWZEE, MALE
		tr_extra INSOMNIA
		tr_evs 104 Spe
		tr_moves HYPNOSIS, CONFUSION, HEADBUTT, LOW_KICK
	tr_mon 20, ZUBAT, MALE
		tr_extra INNER_FOCUS
		tr_evs 104 Spe
		tr_moves ABSORB, SUPERSONIC, BITE, CONFUSE_RAY
	tr_mon 22, CROCONAW @ ORAN_BERRY, MALE
		tr_extra TORRENT
		tr_evs 32 Atk, 72 Spe
		tr_moves LEER, RAGE, WATER_GUN, BITE
	end_trainer

	def_trainer RIVAL1_10, "<RIVAL>"
	tr_mon 40, GOLBAT, MALE
		tr_extra INNER_FOCUS
		tr_evs 116 Atk, 116 Spe
		tr_moves LEECH_LIFE, BITE, CONFUSE_RAY, WING_ATTACK
	tr_mon 39, MAGNETON
		tr_extra MAGNET_PULL
		tr_evs 116 SAt, 116 Spe
		tr_moves TRI_ATTACK, THUNDERBOLT, FLASH_CANNON, THUNDER_WAVE
	tr_mon 39, HAUNTER, MALE
		tr_extra LEVITATE
		tr_evs 232 Spe
		tr_moves PAIN_SPLIT, MEAN_LOOK, CONFUSE_RAY, SHADOW_BALL
	tr_mon 41, SNEASEL, MALE
		tr_extra INNER_FOCUS
		tr_evs 232 Atk
		tr_moves SLASH, ICE_PUNCH, HONE_CLAWS, FEINT_ATTACK
	tr_mon 43, MEGANIUM @ SITRUS_BERRY, MALE
		tr_extra OVERGROW
		tr_evs 72 Atk, 160 SAt ; Still has some Atk EVs for continuity
		tr_moves REFLECT, LIGHT_SCREEN, PETAL_DANCE, ANCIENTPOWER
	end_trainer

	def_trainer RIVAL1_11, "<RIVAL>"
	tr_mon 40, GOLBAT, MALE
		tr_extra INNER_FOCUS
		tr_evs 116 Atk, 116 Spe
		tr_moves LEECH_LIFE, BITE, CONFUSE_RAY, WING_ATTACK
	tr_mon 39, MAGNETON
		tr_extra MAGNET_PULL
		tr_evs 116 SAt, 116 Spe
		tr_moves TRI_ATTACK, THUNDERBOLT, FLASH_CANNON, THUNDER_WAVE
	tr_mon 39, HAUNTER, MALE
		tr_extra LEVITATE
		tr_evs 232 Spe
		tr_moves PAIN_SPLIT, MEAN_LOOK, CONFUSE_RAY, SHADOW_BALL
	tr_mon 41, SNEASEL, MALE
		tr_extra INNER_FOCUS
		tr_evs 232 Atk
		tr_moves SLASH, ICE_PUNCH, HONE_CLAWS, FEINT_ATTACK
	tr_mon 43, TYPHLOSION @ SITRUS_BERRY, MALE
		tr_extra BLAZE
		tr_evs 88 Atk, 72 SAt, 72 Spe
		tr_moves SMOKESCREEN, FLAME_CHARGE, DIG, SWIFT
	end_trainer

	def_trainer RIVAL1_12, "<RIVAL>"
	tr_mon 40, GOLBAT, MALE
		tr_extra INNER_FOCUS
		tr_evs 116 Atk, 116 Spe
		tr_moves LEECH_LIFE, BITE, CONFUSE_RAY, WING_ATTACK
	tr_mon 39, MAGNETON
		tr_extra MAGNET_PULL
		tr_evs 116 SAt, 116 Spe
		tr_moves TRI_ATTACK, THUNDERBOLT, FLASH_CANNON, THUNDER_WAVE
	tr_mon 39, HAUNTER, MALE
		tr_extra LEVITATE
		tr_evs 232 Spe
		tr_moves PAIN_SPLIT, MEAN_LOOK, CONFUSE_RAY, SHADOW_BALL
	tr_mon 41, SNEASEL, MALE
		tr_extra INNER_FOCUS
		tr_evs 232 Atk
		tr_moves SLASH, ICE_PUNCH, HONE_CLAWS, FEINT_ATTACK
	tr_mon 43, FERALIGATR @ SITRUS_BERRY, MALE
		tr_extra TORRENT
		tr_evs 160 Atk, 72 Spe
		tr_moves SLASH, SURF, CRUNCH, NIGHT_SLASH
	end_trainer

	def_trainer RIVAL1_13, "<RIVAL>"
	tr_mon 45, WEAVILE @ KINGS_ROCK, MALE
		tr_extra PRESSURE
		tr_evs 144 Atk, 144 Spe
		tr_moves SWORDS_DANCE, ICE_PUNCH, NIGHT_SLASH, SCREECH
	tr_mon 47, GOLBAT @ EVIOLITE, MALE
		tr_extra INNER_FOCUS
		tr_evs 144 HP, 144 Spe
		tr_moves POISON_JAB, SUPER_FANG, CONFUSE_RAY, WING_ATTACK
	tr_mon 46, MAGNETON @ MAGNET
		tr_extra MAGNET_PULL
		tr_evs 144 HP, 144 SAt
		tr_moves THUNDERBOLT, TRI_ATTACK, THUNDER_WAVE, FLASH_CANNON
	tr_mon 46, GENGAR @ SPELL_TAG, MALE
		tr_extra CURSED_BODY
		tr_evs 144 SAt, 144 Spe
		tr_moves MEAN_LOOK, DARK_PULSE, SHADOW_BALL, CONFUSE_RAY
	tr_mon 46, ALAKAZAM @ TWISTEDSPOON, MALE
		tr_extra SYNCHRONIZE
		tr_evs 144 SAt, 144 Spe
		tr_moves DISABLE, PSYCHIC_M, RECOVER, SHADOW_BALL
	tr_mon 49, MEGANIUM @ SITRUS_BERRY, MALE
		tr_extra OVERGROW
		tr_evs 144 HP, 144 SAt
		tr_moves REFLECT, LIGHT_SCREEN, ENERGY_BALL, ANCIENTPOWER
	end_trainer

def_trainer RIVAL1_14, "<RIVAL>"
	tr_mon 45, WEAVILE @ KINGS_ROCK, MALE
		tr_extra PRESSURE
		tr_evs 144 Atk, 144 Spe
		tr_moves SWORDS_DANCE, ICE_PUNCH, NIGHT_SLASH, SCREECH
	tr_mon 47, GOLBAT @ EVIOLITE, MALE
		tr_extra INNER_FOCUS
		tr_evs 144 HP, 144 Spe
		tr_moves POISON_JAB, SUPER_FANG, CONFUSE_RAY, WING_ATTACK
	tr_mon 46, MAGNETON @ MAGNET
		tr_extra MAGNET_PULL
		tr_evs 144 HP, 144 SAt
		tr_moves THUNDERBOLT, TRI_ATTACK, THUNDER_WAVE, FLASH_CANNON
	tr_mon 46, GENGAR @ SPELL_TAG, MALE
		tr_extra CURSED_BODY
		tr_evs 144 SAt, 144 Spe
		tr_moves MEAN_LOOK, DARK_PULSE, SHADOW_BALL, CONFUSE_RAY
	tr_mon 46, ALAKAZAM @ TWISTEDSPOON, MALE
		tr_extra SYNCHRONIZE
		tr_evs 144 SAt, 144 Spe
		tr_moves DISABLE, PSYCHIC_M, RECOVER, SHADOW_BALL
	tr_mon 49, TYPHLOSION @ SITRUS_BERRY, MALE
		tr_extra BLAZE
		tr_evs 144 SAt, 144 Spe
		tr_moves SMOKESCREEN, REVERSAL, DIG, FLAMETHROWER
	end_trainer

def_trainer RIVAL1_15, "<RIVAL>"
	tr_mon 45, WEAVILE @ KINGS_ROCK, MALE
		tr_extra PRESSURE
		tr_evs 144 Atk, 144 Spe
		tr_moves SWORDS_DANCE, ICE_PUNCH, NIGHT_SLASH, SCREECH
	tr_mon 47, GOLBAT @ EVIOLITE, MALE
		tr_extra INNER_FOCUS
		tr_evs 144 HP, 144 Spe
		tr_moves POISON_JAB, SUPER_FANG, CONFUSE_RAY, WING_ATTACK
	tr_mon 46, MAGNETON @ MAGNET
		tr_extra MAGNET_PULL
		tr_evs 144 HP, 144 SAt
		tr_moves THUNDERBOLT, TRI_ATTACK, THUNDER_WAVE, FLASH_CANNON
	tr_mon 46, GENGAR @ SPELL_TAG, MALE
		tr_extra CURSED_BODY
		tr_evs 144 SAt, 144 Spe
		tr_moves MEAN_LOOK, DARK_PULSE, SHADOW_BALL, CONFUSE_RAY
	tr_mon 46, ALAKAZAM @ TWISTEDSPOON, MALE
		tr_extra SYNCHRONIZE
		tr_evs 144 SAt, 144 Spe
		tr_moves DISABLE, PSYCHIC_M, RECOVER, SHADOW_BALL
	tr_mon 49, FERALIGATR @ SITRUS_BERRY, MALE
		tr_extra TORRENT
		tr_evs 144 Atk, 144 Spe
		tr_moves CRUNCH, SURF, SLASH, REVERSAL
	end_trainer


SECTION "Rival2Group", ROMX
Rival2Group:

	def_trainer_class RIVAL2
	def_trainer 1, "<RIVAL>"
	tr_mon 61, WEAVILE @ KINGS_ROCK, MALE
		tr_extra PRESSURE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 204 Spe
		tr_moves SWORDS_DANCE, ICE_PUNCH, SLASH, CRUNCH
	tr_mon 62, GOLBAT @ EVIOLITE, MALE
		tr_extra INNER_FOCUS, SPE_UP_SATK_DOWN
		tr_evs 252 HP, 204 Atk
		tr_moves POISON_JAB, SUPER_FANG, CONFUSE_RAY, AERIAL_ACE
	tr_mon 61, MAGNEZONE @ MAGNET
if DEF(FAITHFUL)
		tr_extra STURDY, SATK_UP_ATK_DOWN
else
		tr_extra LEVITATE, SATK_UP_ATK_DOWN
endc
		tr_evs 252 SAt, 204 HP
		tr_moves TRI_ATTACK, THUNDERBOLT, THUNDER_WAVE, FLASH_CANNON
	tr_mon 63, GENGAR @ SPELL_TAG, MALE
		tr_extra CURSED_BODY, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 204 Spe
		tr_moves MEAN_LOOK, CURSE, SHADOW_BALL, SLUDGE_BOMB
	tr_mon 63, ALAKAZAM @ TWISTEDSPOON, MALE
		tr_extra SATK_UP_ATK_DOWN
		tr_evs 252 SAt, 204 Spe
		tr_moves DISABLE, RECOVER, SHADOW_BALL, PSYCHIC_M
	tr_mon 65, MEGANIUM @ MIRACLE_SEED, MALE
		tr_extra ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 204 Spe
		tr_moves SEED_BOMB, EARTHQUAKE, BODY_SLAM, LIGHT_SCREEN
	end_trainer

	def_trainer 2, "<RIVAL>"
	tr_mon 61, WEAVILE @ KINGS_ROCK, MALE
		tr_extra PRESSURE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 204 Spe
		tr_moves SWORDS_DANCE, ICE_PUNCH, SLASH, CRUNCH
	tr_mon 62, GOLBAT @ EVIOLITE, MALE
		tr_extra INNER_FOCUS, SPE_UP_SATK_DOWN
		tr_evs 252 HP, 204 Atk
		tr_moves POISON_JAB, SUPER_FANG, CONFUSE_RAY, AERIAL_ACE
	tr_mon 61, MAGNEZONE @ MAGNET
if DEF(FAITHFUL)
		tr_extra STURDY, SATK_UP_ATK_DOWN
else
		tr_extra LEVITATE, SATK_UP_ATK_DOWN
endc
		tr_evs 252 SAt, 204 HP
		tr_moves TRI_ATTACK, THUNDERBOLT, THUNDER_WAVE, FLASH_CANNON
	tr_mon 63, GENGAR @ SPELL_TAG, MALE
		tr_extra CURSED_BODY, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 204 Spe
		tr_moves MEAN_LOOK, CURSE, SHADOW_BALL, SLUDGE_BOMB
	tr_mon 63, ALAKAZAM @ TWISTEDSPOON, MALE
		tr_extra SATK_UP_ATK_DOWN
		tr_evs 252 SAt, 204 Spe
		tr_moves DISABLE, RECOVER, SHADOW_BALL, PSYCHIC_M
	tr_mon 65, TYPHLOSION @ CHARCOAL, MALE
		tr_extra SPE_UP_ATK_DOWN
		tr_evs 204 Atk, 252 SAt
		tr_moves FLAMETHROWER, EARTH_POWER, THUNDERPUNCH, SMOKESCREEN
	end_trainer

	def_trainer 3, "<RIVAL>"
	tr_mon 61, WEAVILE @ KINGS_ROCK, MALE
		tr_extra PRESSURE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 204 Spe
		tr_moves SWORDS_DANCE, ICE_PUNCH, SLASH, CRUNCH
	tr_mon 62, GOLBAT @ EVIOLITE, MALE
		tr_extra INNER_FOCUS, SPE_UP_SATK_DOWN
		tr_evs 252 HP, 204 Atk
		tr_moves POISON_JAB, SUPER_FANG, CONFUSE_RAY, AERIAL_ACE
	tr_mon 61, MAGNEZONE @ MAGNET
if DEF(FAITHFUL)
		tr_extra STURDY, SATK_UP_ATK_DOWN
else
		tr_extra LEVITATE, SATK_UP_ATK_DOWN
endc
		tr_evs 252 SAt, 204 HP
		tr_moves TRI_ATTACK, THUNDERBOLT, THUNDER_WAVE, FLASH_CANNON
	tr_mon 63, GENGAR @ SPELL_TAG, MALE
		tr_extra CURSED_BODY, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 204 Spe
		tr_moves MEAN_LOOK, CURSE, SHADOW_BALL, SLUDGE_BOMB
	tr_mon 63, ALAKAZAM @ TWISTEDSPOON, MALE
		tr_extra SATK_UP_ATK_DOWN
		tr_evs 252 SAt, 204 Spe
		tr_moves DISABLE, RECOVER, SHADOW_BALL, PSYCHIC_M
	tr_mon 65, FERALIGATR @ MYSTIC_WATER, MALE
		tr_extra SPE_UP_SATK_DOWN
		tr_evs 204 Atk, 252 Spe
		tr_moves WATERFALL, CRUNCH, SLASH, REVERSAL
	end_trainer

	def_trainer 4, "<RIVAL>"
	tr_mon 68, WEAVILE @ FOCUS_SASH, MALE
		tr_extra PICKPOCKET, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves SWORDS_DANCE, ICICLE_CRASH, ICE_SHARD, CRUNCH
	tr_mon 69, CROBAT @ CHOICE_BAND, MALE
		tr_extra ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves POISON_JAB, CRUNCH, BRAVE_BIRD, U_TURN
	tr_mon 68, MAGNEZONE @ ASSAULT_VEST
if DEF(FAITHFUL)
		tr_extra STURDY, SATK_UP_ATK_DOWN
else
		tr_extra LEVITATE, SATK_UP_ATK_DOWN
endc
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves VOLT_SWITCH, THUNDERBOLT, FLASH_CANNON, TRI_ATTACK
	tr_mon 70, GENGAR @ EXPERT_BELT, MALE
if DEF(FAITHFUL)
		tr_extra CURSED_BODY, SPE_UP_ATK_DOWN
else
		tr_extra LEVITATE, SPE_UP_ATK_DOWN
endc
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves SHADOW_BALL, SLUDGE_BOMB, THUNDERBOLT, FOCUS_BLAST
	tr_mon 70, ALAKAZAM @ LIFE_ORB, MALE
		tr_extra MAGIC_GUARD, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves PSYCHIC_M, TRI_ATTACK, FOCUS_BLAST, RECOVER
	tr_mon 72, MEGANIUM @ LEFTOVERS, MALE, MALE
if DEF(FAITHFUL)
		tr_extra LEAF_GUARD, ATK_UP_SATK_DOWN
else
		tr_extra NATURAL_CURE, ATK_UP_SATK_DOWN
endc
		tr_evs 252 HP, 4 SDf, 252 Spe
		tr_moves SEED_BOMB, PLAY_ROUGH, EARTHQUAKE, SWORDS_DANCE
	end_trainer

	def_trainer 5, "<RIVAL>"
	tr_mon 68, WEAVILE @ FOCUS_SASH, MALE
		tr_extra PICKPOCKET, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves SWORDS_DANCE, ICICLE_CRASH, ICE_SHARD, CRUNCH
	tr_mon 69, CROBAT @ CHOICE_BAND, MALE
		tr_extra ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves POISON_JAB, CRUNCH, BRAVE_BIRD, U_TURN
	tr_mon 68, MAGNEZONE @ ASSAULT_VEST
if DEF(FAITHFUL)
		tr_extra STURDY, SATK_UP_ATK_DOWN
else
		tr_extra LEVITATE, SATK_UP_ATK_DOWN
endc
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves VOLT_SWITCH, THUNDERBOLT, FLASH_CANNON, TRI_ATTACK
	tr_mon 70, GENGAR @ EXPERT_BELT, MALE
if DEF(FAITHFUL)
		tr_extra CURSED_BODY, SPE_UP_ATK_DOWN
else
		tr_extra LEVITATE, SPE_UP_ATK_DOWN
endc
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves SHADOW_BALL, SLUDGE_BOMB, THUNDERBOLT, FOCUS_BLAST
	tr_mon 70, ALAKAZAM @ LIFE_ORB, MALE
		tr_extra MAGIC_GUARD, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves PSYCHIC_M, TRI_ATTACK, FOCUS_BLAST, RECOVER
	tr_mon 72, TYPHLOSION @ LEFTOVERS
		tr_extra FLASH_FIRE, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 SDf, 252 Spe
		tr_moves FIRE_BLAST, SOLAR_BEAM, EARTH_POWER, SUNNY_DAY
	end_trainer

def_trainer 6, "<RIVAL>"
	tr_mon 68, WEAVILE @ FOCUS_SASH, MALE
		tr_extra PICKPOCKET, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves SWORDS_DANCE, ICICLE_CRASH, ICE_SHARD, CRUNCH
	tr_mon 69, CROBAT @ CHOICE_BAND, MALE
		tr_extra ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves POISON_JAB, CRUNCH, BRAVE_BIRD, U_TURN
	tr_mon 68, MAGNEZONE @ ASSAULT_VEST
if DEF(FAITHFUL)
		tr_extra STURDY, SATK_UP_ATK_DOWN
else
		tr_extra LEVITATE, SATK_UP_ATK_DOWN
endc
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves VOLT_SWITCH, THUNDERBOLT, FLASH_CANNON, TRI_ATTACK
	tr_mon 70, GENGAR @ EXPERT_BELT, MALE
if DEF(FAITHFUL)
		tr_extra CURSED_BODY, SPE_UP_ATK_DOWN
else
		tr_extra LEVITATE, SPE_UP_ATK_DOWN
endc
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves SHADOW_BALL, SLUDGE_BOMB, THUNDERBOLT, FOCUS_BLAST
	tr_mon 70, ALAKAZAM @ LIFE_ORB, MALE
		tr_extra MAGIC_GUARD, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves PSYCHIC_M, TRI_ATTACK, FOCUS_BLAST, RECOVER
	tr_mon 72, FERALIGATR @ LEFTOVERS, MALE
		tr_extra SHEER_FORCE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves WATERFALL, CRUNCH, ICE_PUNCH, DRAGON_DANCE
	end_trainer


SECTION "Lyra1Group", ROMX
Lyra1Group:

	def_trainer_class LYRA1
	def_trainer LYRA1_1, "Lyra"
	tr_mon 5, "Chicory", CHIKORITA
	end_trainer

	def_trainer LYRA1_2, "Lyra"
	tr_mon 5, "Cinder", CYNDAQUIL
	end_trainer

	def_trainer LYRA1_3, "Lyra"
	tr_mon 5, "Toto", TOTODILE
	end_trainer

	def_trainer LYRA1_4, "Lyra"
	tr_mon 16, PIDGEY
		tr_evs 36 HP, 36 Spe
		tr_moves TACKLE, GUST, MUD_SLAP, QUICK_ATTACK ; default for level
	tr_mon 17, MARILL
		tr_evs 72 Atk
		tr_moves DEFENSE_CURL, ROLLOUT, BUBBLE_BEAM, DIZZY_PUNCH ; default for level
	tr_mon 15, MAREEP
		tr_evs 36 HP, 36 SAt
		tr_moves THUNDER_WAVE, THUNDERSHOCK, MUD_SLAP, SPARK ; default for level
	tr_mon 18, "Chicory", BAYLEEF @ ORAN_BERRY
		tr_evs 72 HP
		tr_moves RAZOR_LEAF, POISONPOWDER, HEALINGLIGHT, REFLECT ; No Light Screen
	end_trainer

	def_trainer LYRA1_5, "Lyra"
	tr_mon 16, PIDGEY
		tr_evs 36 HP, 36 Spe
	tr_mon 17, SUNKERN
		tr_evs 36 SAt, 36 Spe
	tr_mon 15, MAREEP
		tr_evs 36 HP, 36 SAt
	tr_mon 18, "Cinder", QUILAVA @ ORAN_BERRY
		tr_evs 72 Spe
	end_trainer

	def_trainer LYRA1_6, "Lyra"
	tr_mon 16, PIDGEY
		tr_evs 36 HP, 36 Spe
	tr_mon 17, GROWLITHE
		tr_evs 36 HP, 36 Atk
	tr_mon 15, MAREEP
		tr_evs 36 HP, 36 SAt
	tr_mon 18, "Toto", CROCONAW @ ORAN_BERRY
		tr_evs 72 Atk
	end_trainer

	def_trainer LYRA1_7, "Lyra"
	tr_mon 33, PIDGEOTTO
		tr_evs 100 HP, 100 Spe
	tr_mon 34, GROWLITHE
		tr_evs 100 HP, 100 Atk
	tr_mon 34, AZUMARILL
		tr_evs 200 Atk
	tr_mon 32, FLAAFFY
		tr_evs 100 HP, 100 SAt
	tr_mon 37, "Chicory", BAYLEEF @ ORAN_BERRY
		tr_evs 200 HP
	end_trainer

	def_trainer LYRA1_8, "Lyra"
	tr_mon 33, PIDGEOTTO
		tr_evs 100 HP, 100 Spe
	tr_mon 34, SUNFLORA
		tr_evs 100 SAt, 100 Spe
	tr_mon 34, AZUMARILL
		tr_evs 200 Atk
	tr_mon 32, FLAAFFY
		tr_evs 100 HP, 100 SAt
	tr_mon 37, "Cinder", QUILAVA @ ORAN_BERRY
		tr_evs 200 Spe
	end_trainer

	def_trainer LYRA1_9, "Lyra"
	tr_mon 33, PIDGEOTTO
		tr_evs 100 HP, 100 Spe
	tr_mon 34, SUNFLORA
		tr_evs 100 SAt, 100 Spe
	tr_mon 34, GROWLITHE
		tr_evs 100 HP, 100 Atk
	tr_mon 32, FLAAFFY
		tr_evs 100 HP, 100 SAt
	tr_mon 37, "Toto", CROCONAW @ ORAN_BERRY
		tr_evs 200 Atk
	end_trainer

	def_trainer LYRA1_10, "Lyra"
	tr_mon 44, PIDGEOT
		tr_evs 132 HP, 132 Spe
	tr_mon 43, GIRAFARIG
		tr_evs 132 Atk, 132 Spe
	tr_mon 45, ARCANINE
		tr_evs 132 HP, 132 Atk
	tr_mon 45, AZUMARILL
		tr_evs 252 Atk, 12 Spe
	tr_mon 46, AMPHAROS
		tr_evs 132 HP, 132 SAt
	tr_mon 47, "Chicory", MEGANIUM @ SITRUS_BERRY
		tr_evs 252 HP, 12 SAt
	end_trainer

	def_trainer LYRA1_11, "Lyra"
	tr_mon 44, PIDGEOT
		tr_evs 132 HP, 132 Spe
	tr_mon 43, GIRAFARIG
		tr_evs 132 Atk, 132 Spe
	tr_mon 45, SUNFLORA
		tr_evs 132 SAt, 132 Spe
	tr_mon 45, AZUMARILL
		tr_evs 252 Atk, 12 Spe
	tr_mon 46, AMPHAROS
		tr_evs 132 HP, 132 SAt
	tr_mon 47, "Cinder", TYPHLOSION @ SITRUS_BERRY
		tr_evs 12 Atk, 252 Spe
	end_trainer

	def_trainer LYRA1_12, "Lyra"
	tr_mon 44, PIDGEOT
		tr_evs 132 HP, 132 Spe
	tr_mon 43, GIRAFARIG
		tr_evs 132 Atk, 132 Spe
	tr_mon 45, SUNFLORA
		tr_evs 132 SAt, 132 Spe
	tr_mon 45, ARCANINE
		tr_evs 132 HP, 132 Atk
	tr_mon 46, AMPHAROS
		tr_evs 132 HP, 132 SAt
	tr_mon 47, "Toto", FERALIGATR @ SITRUS_BERRY
		tr_evs 252 Atk, 12 Spe
	end_trainer


SECTION "Lyra2Group", ROMX
Lyra2Group:

	def_trainer_class LYRA2
	def_trainer 1, "Lyra"
	tr_mon 69, PIDGEOT @ SHARP_BEAK, FEMALE
		tr_extra NO_GUARD, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves HURRICANE, FOCUS_BLAST, U_TURN, ROOST
	tr_mon 70, ARCANINE @ EXPERT_BELT, FEMALE
		tr_extra INTIMIDATE, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves FLARE_BLITZ, EXTREMESPEED, CRUNCH, WILD_CHARGE
	tr_mon 70, AZUMARILL @ WHITE_HERB, FEMALE
		tr_extra HUGE_POWER, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves AQUA_TAIL, AQUA_JET, PLAY_ROUGH, CLOSE_COMBAT
	tr_mon 71, AMPHAROS @ ASSAULT_VEST, FEMALE
		tr_extra MOLD_BREAKER, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 SAt
		tr_moves VOLT_SWITCH, THUNDERBOLT, DRAGON_PULSE, VOLT_SWITCH
	tr_mon 68, FARIGIRAF @ SITRUS_BERRY, FEMALE
		tr_extra CUD_CHEW, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves PSYCHIC_M, DARK_PULSE, THUNDER_WAVE, SUBSTITUTE
	tr_mon 72, "Chicory", MEGANIUM @ LEFTOVERS, FEMALE
if DEF(FAITHFUL)
		tr_extra LEAF_GUARD, SATK_UP_ATK_DOWN
else
		tr_extra NATURAL_CURE, SATK_UP_ATK_DOWN
endc
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves GIGA_DRAIN, MOONBLAST, EARTH_POWER, HEALINGLIGHT
	end_trainer

	def_trainer 2, "Lyra"
	tr_mon 69, PIDGEOT @ SHARP_BEAK, FEMALE
		tr_extra NO_GUARD, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves HURRICANE, FOCUS_BLAST, U_TURN, ROOST
	tr_mon 70, SUNFLORA @ LEFTOVERS, FEMALE
		tr_extra EARLY_BIRD
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves GIGA_DRAIN, EARTH_POWER, LEECH_SEED, REST
	tr_mon 70, AZUMARILL @ WHITE_HERB, FEMALE
		tr_extra HUGE_POWER, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves AQUA_TAIL, AQUA_JET, PLAY_ROUGH, CLOSE_COMBAT
	tr_mon 71, AMPHAROS @ ASSAULT_VEST, FEMALE
		tr_extra MOLD_BREAKER, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 SAt
		tr_moves VOLT_SWITCH, THUNDERBOLT, DRAGON_PULSE, VOLT_SWITCH
	tr_mon 68, FARIGIRAF @ SITRUS_BERRY, FEMALE
		tr_extra CUD_CHEW, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves PSYCHIC_M, DARK_PULSE, THUNDER_WAVE, SUBSTITUTE
	tr_mon 72, "Cinder", TYPHLOSION @ HEAT_ROCK, FEMALE
		tr_extra FLASH_FIRE, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 SDf, 252 SAt
		tr_moves FLAMETHROWER, SOLAR_BEAM, EARTH_POWER, SUNNY_DAY
	end_trainer

	def_trainer 3, "Lyra"
	tr_mon 69, PIDGEOT @ SHARP_BEAK, FEMALE
		tr_extra NO_GUARD, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves HURRICANE, FOCUS_BLAST, U_TURN, ROOST
	tr_mon 70, SUNFLORA @ LEFTOVERS, FEMALE
		tr_extra EARLY_BIRD
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves GIGA_DRAIN, EARTH_POWER, LEECH_SEED, REST
	tr_mon 70, ARCANINE @ EXPERT_BELT, FEMALE
		tr_extra INTIMIDATE, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves FLARE_BLITZ, EXTREMESPEED, CRUNCH, WILD_CHARGE
	tr_mon 71, AMPHAROS @ ASSAULT_VEST, FEMALE
		tr_extra MOLD_BREAKER, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 SAt
		tr_moves VOLT_SWITCH, THUNDERBOLT, DRAGON_PULSE, VOLT_SWITCH
	tr_mon 68, FARIGIRAF @ SITRUS_BERRY, FEMALE
		tr_extra CUD_CHEW, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves PSYCHIC_M, DARK_PULSE, THUNDER_WAVE, SUBSTITUTE
	tr_mon 72, "Toto", FERALIGATR @ LIFE_ORB, FEMALE
		tr_extra SHEER_FORCE, SPE_UP_ATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves WATERFALL, CRUNCH, ICE_PUNCH, SWORDS_DANCE
	end_trainer


SECTION "YoungsterGroup", ROMX
YoungsterGroup:

	def_trainer_class YOUNGSTER

	; Yellow YOUNGSTER #1: Route 3
	def_trainer REGIS, "Regis"
	tr_mon 11, RATTATA
	tr_mon 11, EKANS
	end_trainer

	; Yellow YOUNGSTER #2: Route 3
	def_trainer JIMMY, "Jimmy"
	tr_mon 14, SPEAROW
	end_trainer

	; Yellow YOUNGSTER #3: Mt. Moon 1F
	def_trainer YOUNGSTER_ROBBY, "Robby"
	tr_mon 10, RATTATA
	tr_mon 10, RATTATA
	tr_mon 10, ZUBAT
	end_trainer

	; Yellow YOUNGSTER #4: Route 24
	def_trainer GENE, "Gene"
	tr_mon 14, RATTATA
	tr_mon 14, EKANS
	tr_mon 14, ZUBAT
	end_trainer

	; Yellow YOUNGSTER #5: Route 25
	def_trainer ANDY, "Andy"
	tr_mon 15, RATTATA
	tr_mon 15, SPEAROW
	end_trainer

	; Yellow YOUNGSTER #6: Route 25
	def_trainer BRENT, "Brent"
	tr_mon 17, SLOWPOKE
	end_trainer

	; Yellow YOUNGSTER #7: Route 25
	def_trainer CHAD, "Chad"
	tr_mon 14, EKANS
	tr_mon 14, SANDSHREW
	end_trainer

	; Yellow YOUNGSTER #8: SS Anne 1F Rooms
	def_trainer COREY, "Corey"
	tr_mon 21, NIDORAN_M
	end_trainer

	; Yellow YOUNGSTER #9: Route 11
	def_trainer OWEN, "Owen"
	tr_mon 21, EKANS
	end_trainer

	; Yellow YOUNGSTER #10: Route 11
	def_trainer JASON, "Jason"
	tr_mon 19, SANDSHREW
	tr_mon 19, ZUBAT
	end_trainer

	; Yellow YOUNGSTER #11: Route 11
	def_trainer ALFIE, "Alfie"
	tr_mon 17, RATTATA
	tr_mon 17, RATTATA
	tr_mon 17, RATICATE
	end_trainer

	; Yellow YOUNGSTER #12: Route 11
	def_trainer DALE, "Dale"
	tr_mon 18, NIDORAN_M
	tr_mon 18, NIDORINO
	end_trainer

	; Yellow YOUNGSTER #13: Unused
	def_trainer DEREK, "Derek"
	tr_mon 17, SPEAROW
	tr_mon 17, RATTATA
	tr_mon 17, RATTATA
	tr_mon 17, SPEAROW
	end_trainer

	; Yellow YOUNGSTER #14: Route 9
	def_trainer DREW, "Drew"
	tr_mon 24, SANDSHREW
		tr_moves SCRATCH, MUD_SLAP, SLASH, EARTHQUAKE
	end_trainer


SECTION "BugCatcherGroup", ROMX
BugCatcherGroup:

	def_trainer_class BUG_CATCHER

	; Yellow BUG_CATCHER #1: Viridian Forest
	def_trainer BUG_CATCHER_TROY, "Troy"
	tr_mon 7, CATERPIE
	tr_mon 7, CATERPIE
	end_trainer

	; Yellow BUG_CATCHER #2: Viridian Forest
	def_trainer VERN, "Vern"
	tr_mon 6, METAPOD
	tr_mon 6, CATERPIE
	tr_mon 6, METAPOD
	end_trainer

	; Yellow BUG_CATCHER #3: Viridian Forest
	def_trainer WYATT, "Wyatt"
	tr_mon 10, CATERPIE
	end_trainer

	; Yellow BUG_CATCHER #4: Route 3
	def_trainer BEN, "Ben"
	tr_mon 10, CATERPIE
	tr_mon 10, WEEDLE
	tr_mon 10, CATERPIE
	end_trainer

	; Yellow BUG_CATCHER #5: Route 3
	def_trainer CALVIN, "Calvin"
	tr_mon 9, WEEDLE
	tr_mon 9, KAKUNA
	tr_mon 9, CATERPIE
	tr_mon 9, METAPOD
	end_trainer

	; Yellow BUG_CATCHER #6: Route 3
	def_trainer DAN, "Dan"
	tr_mon 11, CATERPIE
	tr_mon 11, METAPOD
	end_trainer

	; Yellow BUG_CATCHER #7: Mt. Moon 1F
	def_trainer JOEY, "Joey"
	tr_mon 11, WEEDLE
	tr_mon 11, KAKUNA
	end_trainer

	; Yellow BUG_CATCHER #8: Mt. Moon 1F
	def_trainer DILLON, "Dillon"
	tr_mon 10, CATERPIE
	tr_mon 10, METAPOD
	tr_mon 10, CATERPIE
	end_trainer

	; Yellow BUG_CATCHER #9: Route 24
	def_trainer EDDIE, "Eddie"
	tr_mon 14, CATERPIE
	tr_mon 14, WEEDLE
	end_trainer

	; Yellow BUG_CATCHER #10: Route 6
	def_trainer GREG, "Greg"
	tr_mon 16, WEEDLE
	tr_mon 16, CATERPIE
	tr_mon 16, WEEDLE
	end_trainer

	; Yellow BUG_CATCHER #11: Route 6
	def_trainer JOSH, "Josh"
	tr_mon 20, BUTTERFREE
	end_trainer

	; Yellow BUG_CATCHER #12: Unused
	def_trainer KENT, "Kent"
	tr_mon 18, METAPOD
	tr_mon 18, CATERPIE
	tr_mon 18, VENONAT
	end_trainer

	; Yellow BUG_CATCHER #13: Route 9
	def_trainer RICK, "Rick"
	tr_mon 19, BEEDRILL
	tr_mon 19, BEEDRILL
	end_trainer

	; Yellow BUG_CATCHER #14: Route 9
	def_trainer BUG_CATCHER_DOUG, "Doug"
	tr_mon 20, CATERPIE
	tr_mon 20, WEEDLE
	tr_mon 20, VENONAT
	end_trainer

	; Yellow BUG_CATCHER #15: Viridian Forest
	def_trainer SAMMY, "Sammy"
	tr_mon 8, CATERPIE
		tr_moves TACKLE, STRING_SHOT
	tr_mon 8, METAPOD
		tr_moves DEFENSE_CURL, TACKLE, STRING_SHOT
	end_trainer



SECTION "CamperGroup", ROMX
CamperGroup:

	def_trainer_class CAMPER
	def_trainer TODD1, "Todd"
	tr_mon 14, PSYDUCK
	end_trainer

	def_trainer TODD2, "Todd"
	tr_mon 17, GEODUDE
	tr_mon 17, GEODUDE
	tr_mon 23, PSYDUCK
	end_trainer

	def_trainer TODD3, "Todd"
	tr_mon 23, GEODUDE
	tr_mon 23, GEODUDE
	tr_mon 26, PSYDUCK
	end_trainer

	def_trainer TODD4, "Todd"
	tr_mon 30, GRAVELER
	tr_mon 30, GRAVELER
	tr_mon 30, SLUGMA
	tr_mon 32, PSYDUCK
	end_trainer

	def_trainer TODD5, "Todd"
	tr_mon 34, GRAVELER
		tr_moves MUD_SLAP, BULLDOZE, SANDSTORM, ROCK_SLIDE
	tr_mon 34, GRAVELER
		tr_moves DEFENSE_CURL, ROLLOUT, MAGNITUDE, ROCK_SLIDE
	tr_mon 36, MAGCARGO
		tr_moves ROCK_THROW, DEFENSE_CURL, CALM_MIND, FLAMETHROWER
	tr_mon 34, GOLDUCK
		tr_moves DISABLE, PSYCHIC_M, SURF, CALM_MIND
	end_trainer

	def_trainer ROLAND, "Roland"
	tr_mon 10, NIDORAN_M
	end_trainer

	def_trainer IVAN, "Ivan"
	tr_mon 11, DIGLETT
	tr_mon 11, ZUBAT
	tr_mon 15, DIGLETT
	end_trainer

	def_trainer BARRY, "Barry"
	tr_mon 60, NIDOKING
	end_trainer

	def_trainer LLOYD, "Lloyd"
	tr_mon 56, NIDOKING
	end_trainer

	def_trainer DEAN, "Dean"
	tr_mon 54, GOLDUCK
	tr_mon 52, SANDSLASH
	end_trainer

	def_trainer SID, "Sid"
	tr_mon 53, DUGTRIO
	tr_mon 51, PRIMEAPE
	tr_mon 51, POLIWRATH
	end_trainer

	def_trainer TED, "Ted"
	tr_mon 18, MANKEY
	end_trainer

	def_trainer JOHN, "John"
	tr_mon 33, GRAVELER
	tr_mon 36, GRAVELER
	tr_mon 40, GOLBAT
	tr_mon 42, GOLDUCK
	end_trainer

	def_trainer JERRY, "Jerry"
	tr_mon 62, RHYDON
	end_trainer

	def_trainer SPENCER, "Spencer"
	tr_mon 28, SANDSHREW
	tr_mon 29, SANDSLASH
	tr_mon 30, GOLBAT
	end_trainer

	def_trainer QUENTIN, "Quentin"
	tr_mon 30, FEAROW
	tr_mon 30, PRIMEAPE
	tr_mon 30, TAUROS
	end_trainer

	def_trainer GRANT, "Grant"
	tr_mon LEVEL_FROM_BADGES + 1, SUNFLORA
	tr_mon LEVEL_FROM_BADGES + 1, MARILL
	end_trainer

	def_trainer CRAIG, "Craig"
	tr_mon LEVEL_FROM_BADGES + 5, PIDGEOTTO
	tr_mon LEVEL_FROM_BADGES + 5, MANKEY
	tr_mon LEVEL_FROM_BADGES + 6, SANDSLASH
	end_trainer

	def_trainer FELIX, "Felix"
	tr_mon LEVEL_FROM_BADGES + 8, CHARMELEON
	end_trainer

	def_trainer TANNER, "Tanner"
	tr_mon 58, SUDOWOODO
	end_trainer

	def_trainer CLARK, "Clark"
	tr_mon 56, "Campfire", QUILAVA
	end_trainer

	def_trainer PEDRO, "Pedro"
	tr_mon 62, FURRET
	end_trainer

	def_trainer AMOS, "Amos"
	tr_mon LEVEL_FROM_BADGES + 8, DODRIO
	tr_mon LEVEL_FROM_BADGES + 7, NIDORINO
	tr_mon LEVEL_FROM_BADGES + 7, NIDORINA
	tr_mon LEVEL_FROM_BADGES + 9, TAUROS
	end_trainer


SECTION "PicnickerGroup", ROMX
PicnickerGroup:

	def_trainer_class PICNICKER
	def_trainer LIZ1, "Liz"
	tr_mon 10, NIDORAN_F
	end_trainer

	def_trainer LIZ2, "Liz"
	tr_mon 15, WEEPINBELL
	tr_mon 15, NIDORINA
	end_trainer

	def_trainer LIZ3, "Liz"
	tr_mon 19, WEEPINBELL
	tr_mon 19, NIDORINO
	tr_mon 21, NIDOQUEEN
	end_trainer

	def_trainer LIZ4, "Liz"
	tr_mon 24, WEEPINBELL
	tr_mon 26, NIDORINO
	tr_mon 26, NIDOQUEEN
	end_trainer

	def_trainer LIZ5, "Liz"
	tr_mon 30, WEEPINBELL
		tr_moves SLEEP_POWDER, POISONPOWDER, STUN_SPORE, SLUDGE_BOMB
	tr_mon 32, NIDOKING
		tr_moves EARTHQUAKE, DOUBLE_KICK, POISON_STING, IRON_TAIL
	tr_mon 32, NIDOQUEEN
		tr_moves EARTHQUAKE, DOUBLE_KICK, LEER, BODY_SLAM
	end_trainer

	def_trainer GINA1, "Gina"
	tr_mon 9, SUNKERN
	tr_mon 9, HOPPIP
	tr_mon 12, BULBASAUR
	end_trainer

	def_trainer GINA2, "Gina"
	tr_mon 14, SUNKERN
	tr_mon 14, HOPPIP
	tr_mon 17, IVYSAUR
	end_trainer

	def_trainer GINA3, "Gina"
	tr_mon 26, SUNFLORA
	tr_mon 27, SKIPLOOM
	tr_mon 29, IVYSAUR
	end_trainer

	def_trainer GINA4, "Gina"
	tr_mon 30, SUNFLORA
	tr_mon 31, JUMPLUFF
	tr_mon 32, IVYSAUR
	end_trainer

	def_trainer GINA5, "Gina"
	tr_mon 33, SUNFLORA
if DEF(FAITHFUL)
		tr_moves LEECH_SEED, GIGA_DRAIN, SUNNY_DAY, EARTH_POWER
else
		tr_moves LEECH_SEED, GIGA_DRAIN, SUNNY_DAY, FLAMETHROWER
endc
	tr_mon 34, JUMPLUFF
		tr_moves ACROBATICS, SLEEP_POWDER, STUN_SPORE, MEGA_DRAIN
	tr_mon 38, VENUSAUR
		tr_moves SOLAR_BEAM, RAZOR_LEAF, HEADBUTT, MUD_SLAP
	end_trainer

	def_trainer ERIN1, "Erin"
	tr_mon 18, PONYTA
	tr_mon 16, ODDISH
	end_trainer

	def_trainer ERIN2, "Erin"
	tr_mon 32, PONYTA
	tr_mon 32, GLOOM
	end_trainer

	def_trainer ERIN3, "Erin"
	tr_mon 36, RAPIDASH
		tr_moves DOUBLE_TEAM, STOMP, FIRE_SPIN, SUNNY_DAY
	tr_mon 34, RAICHU
		tr_moves SWIFT, MUD_SLAP, QUICK_ATTACK, THUNDERBOLT
	tr_mon 36, VILEPLUME
		tr_moves SLEEP_POWDER, ACID, HEALINGLIGHT, PETAL_DANCE
	end_trainer

	def_trainer TIFFANY1, "Tiffany"
	tr_mon 31, CLEFAIRY
		tr_moves ENCORE, SING, TRI_ATTACK, MINIMIZE
	end_trainer

	def_trainer TIFFANY2, "Tiffany"
	tr_mon 40, CLEFAIRY
		tr_moves REFLECT, TRI_ATTACK, MINIMIZE, METRONOME
	end_trainer

	def_trainer TIFFANY3, "Tiffany"
	tr_mon 44, CLEFABLE
		tr_moves METRONOME, ENCORE, HEALINGLIGHT, MINIMIZE
	end_trainer

	def_trainer TIFFANY4, "Tiffany"
	tr_mon 49, CLEFABLE
		tr_moves HEALINGLIGHT, TRI_ATTACK, MINIMIZE, METRONOME
	end_trainer

	def_trainer KIM, "Kim"
	tr_mon 17, VULPIX
	end_trainer

	def_trainer CINDY, "Cindy"
	tr_mon 61, NIDOQUEEN
	end_trainer

	def_trainer HOPE, "Hope"
	tr_mon 62, FLAAFFY
	end_trainer

	def_trainer SHARON, "Sharon"
	tr_mon 50, FURRET
	tr_mon 52, RAPIDASH
	end_trainer

	def_trainer DEBRA, "Debra"
	tr_mon 50, SEAKING
	end_trainer

	def_trainer HEIDI, "Heidi"
	tr_mon 53, JUMPLUFF
	tr_mon 53, JUMPLUFF
	end_trainer

	def_trainer EDNA, "Edna"
	tr_mon 51, NIDORINA
	tr_mon 55, RAICHU
	end_trainer

	def_trainer TANYA, "Tanya"
	tr_mon 61, EXEGGUTOR
	end_trainer

	def_trainer LILY, "Lily"
	tr_mon LEVEL_FROM_BADGES + 4, NIDORINA
	tr_mon LEVEL_FROM_BADGES + 2, BELLSPROUT
	tr_mon LEVEL_FROM_BADGES + 6, WEEPINBELL
	end_trainer

	def_trainer PIPER, "Piper"
	tr_mon 55, HYPNO
	end_trainer

	def_trainer GINGER, "Ginger"
	tr_mon 54, MUNCHLAX
	end_trainer

	def_trainer CHEYENNE, "Cheyenne"
	tr_mon 62, RAICHU
	end_trainer

	def_trainer ADRIAN, "Adrian"
	tr_mon 62, PARASECT
	end_trainer

	def_trainer ZANE, "Zane"
	tr_mon 54, JOLTEON
	tr_mon 53, RAICHU
	tr_mon 55, ELECTIVIRE
	end_trainer

SECTION "TwinsGroup", ROMX
TwinsGroup:

	def_trainer_class TWINS
	def_trainer AMYANDMIMI1, "Amy & Mimi"
	tr_mon 13, SPINARAK
	tr_mon 13, LEDYBA
	end_trainer

	def_trainer AMYANDMIMI2, "Amy & Mimi"
	tr_mon 13, LEDYBA
	tr_mon 13, SPINARAK
	end_trainer

	def_trainer ANNANDANNE1, "Tori & Til"
	tr_mon 16, MARILL
		tr_moves DEFENSE_CURL, ROLLOUT, BUBBLE_BEAM, DIZZY_PUNCH
	tr_mon 16, MAREEP
		tr_moves GROWL, THUNDER_WAVE, THUNDERSHOCK, MUD_SLAP
	end_trainer

	def_trainer ANNANDANNE2, "Tori & Til"
	tr_mon 16, MAREEP
		tr_moves GROWL, THUNDER_WAVE, THUNDERSHOCK, MUD_SLAP
	tr_mon 16, MARILL
		tr_moves DEFENSE_CURL, ROLLOUT, BUBBLE_BEAM, DIZZY_PUNCH
	end_trainer

	def_trainer JOANDZOE1, "Lo & Zoe"
	tr_mon 59, VICTREEBEL
	tr_mon 59, VILEPLUME
	end_trainer

	def_trainer JOANDZOE2, "Lo & Zoe"
	tr_mon 59, VILEPLUME
	tr_mon 59, VICTREEBEL
	end_trainer

	def_trainer MEGANDPEG1, "Meg & Peg"
	tr_mon 45, TEDDIURSA
	tr_mon 45, PHANPY
	end_trainer

	def_trainer MEGANDPEG2, "Meg & Peg"
	tr_mon 45, PHANPY
	tr_mon 45, TEDDIURSA
	end_trainer

	def_trainer LEAANDPIA1, "Lea & Pia"
	tr_mon 38, DRATINI
		tr_moves THUNDER_WAVE, DRAGON_PULSE, FLAMETHROWER, HEADBUTT
	tr_mon 38, DRATINI
		tr_moves THUNDER_WAVE, DRAGON_PULSE, ICE_BEAM, HEADBUTT
	end_trainer

	def_trainer LEAANDPIA2, "Lea & Pia"
	tr_mon 38, DRATINI
		tr_moves THUNDER_WAVE, DRAGON_PULSE, ICE_BEAM, HEADBUTT
	tr_mon 38, DRATINI
		tr_moves THUNDER_WAVE, DRAGON_PULSE, FLAMETHROWER, HEADBUTT
	end_trainer

	def_trainer DAYANDDANI1, "Day & Dani"
	tr_mon 51, PIKACHU
	tr_mon 51, PIKACHU
	end_trainer

	def_trainer DAYANDDANI2, "Day & Dani"
	tr_mon 51, PIKACHU
	tr_mon 51, PIKACHU
	end_trainer

	def_trainer KAYANDTIA1, "Kay & Tia"
	tr_mon 56, QUAGSIRE
	tr_mon 56, CLODSIRE
	end_trainer

	def_trainer KAYANDTIA2, "Kay & Tia"
	tr_mon 56, CLODSIRE
	tr_mon 56, QUAGSIRE
	end_trainer


SECTION "FisherGroup", ROMX
FisherGroup:

	def_trainer_class FISHER

	; Yellow FISHER #1: SS Anne 2F Rooms
	def_trainer YURI, "Yuri"
	tr_mon 17, GOLDEEN
	tr_mon 17, TENTACOOL
	tr_mon 17, GOLDEEN
	end_trainer

	; Yellow FISHER #2: SS Anne B1F Rooms
	def_trainer ZEKE, "Zeke"
	tr_mon 17, TENTACOOL
	tr_mon 17, STARYU
	tr_mon 17, SHELLDER
	end_trainer

	; Yellow FISHER #3: Route 12
	def_trainer KYLE, "Kyle"
	tr_mon 22, GOLDEEN
	tr_mon 22, POLIWAG
	tr_mon 22, GOLDEEN
	end_trainer

	; Yellow FISHER #4: Route 12
	def_trainer MARTIN, "Martin"
	tr_mon 24, TENTACOOL
	tr_mon 24, GOLDEEN
	end_trainer

	; Yellow FISHER #5: Route 12
	def_trainer STEPHEN, "Stephen"
	tr_mon 27, GOLDEEN
	end_trainer

	; Yellow FISHER #6: Route 12
	def_trainer BARNEY, "Barney"
	tr_mon 21, POLIWAG
	tr_mon 21, SHELLDER
	tr_mon 21, GOLDEEN
	tr_mon 21, HORSEA
	end_trainer

	; Yellow FISHER #7: Route 21
	def_trainer MURPHY, "Murphy"
	tr_mon 28, SEAKING
	tr_mon 28, GOLDEEN
	tr_mon 28, SEAKING
	tr_mon 28, SEAKING
	end_trainer

	; Yellow FISHER #8: Route 21
	def_trainer LIAM, "Liam"
	tr_mon 31, SHELLDER
	tr_mon 31, CLOYSTER
	end_trainer

	; Yellow FISHER #9: Route 21
	def_trainer ARNOLD, "Arnold"
	tr_mon 27, MAGIKARP
	tr_mon 27, MAGIKARP
	tr_mon 27, MAGIKARP
	tr_mon 27, MAGIKARP
	tr_mon 27, MAGIKARP
	tr_mon 27, MAGIKARP
	end_trainer

	; Yellow FISHER #10: Route 21
	def_trainer GIDEON, "Gideon"
	tr_mon 33, SEAKING
	tr_mon 33, GOLDEEN
	end_trainer

	; Yellow FISHER #11: Route 12
	def_trainer KYLER, "Kyler"
	tr_mon 24, MAGIKARP
	tr_mon 24, MAGIKARP
	end_trainer



SECTION "BirdKeeperGroup", ROMX
BirdKeeperGroup:

	def_trainer_class BIRD_KEEPER

	; Yellow BIRD_KEEPER #1: Route 13
	def_trainer PERRY, "Perry"
	tr_mon 29, PIDGEY
	tr_mon 29, PIDGEOTTO
	end_trainer

	; Yellow BIRD_KEEPER #2: Route 13
	def_trainer BRET, "Bret"
	tr_mon 25, SPEAROW
	tr_mon 25, PIDGEY
	tr_mon 25, PIDGEY
	tr_mon 25, SPEAROW
	tr_mon 25, SPEAROW
	end_trainer

	; Yellow BIRD_KEEPER #3: Route 13
	def_trainer BIRD_KEEPER_DAN, "Dan"
	tr_mon 26, PIDGEY
	tr_mon 26, PIDGEOTTO
	tr_mon 26, SPEAROW
	tr_mon 26, FEAROW
	end_trainer

	; Yellow BIRD_KEEPER #4: Route 14
	def_trainer BIRD_KEEPER_JOEY, "Joey"
	tr_mon 33, FARFETCH_D
	end_trainer

	; Yellow BIRD_KEEPER #5: Route 14
	def_trainer BIRD_KEEPER_DILLON, "Dillon"
	tr_mon 29, SPEAROW
	tr_mon 29, FEAROW
	end_trainer

	; Yellow BIRD_KEEPER #6: Route 15
	def_trainer BIRD_KEEPER_EDDIE, "Eddie"
	tr_mon 26, PIDGEOTTO
	tr_mon 26, FARFETCH_D
	tr_mon 26, DODUO
	tr_mon 26, PIDGEY
	end_trainer

	; Yellow BIRD_KEEPER #7: Route 15
	def_trainer BIRD_KEEPER_GREG, "Greg"
	tr_mon 28, DODRIO
	tr_mon 28, DODUO
	tr_mon 28, DODUO
	end_trainer

	; Yellow BIRD_KEEPER #8: Route 18
	def_trainer BORIS, "Boris"
	tr_mon 29, SPEAROW
	tr_mon 29, FEAROW
	end_trainer

	; Yellow BIRD_KEEPER #9: Route 18
	def_trainer BOB, "Bob"
	tr_mon 34, DODRIO
	end_trainer

	; Yellow BIRD_KEEPER #10: Route 18
	def_trainer BIRD_KEEPER_KENT, "Kent"
	tr_mon 26, SPEAROW
	tr_mon 26, SPEAROW
	tr_mon 26, FEAROW
	tr_mon 26, SPEAROW
	end_trainer

	; Yellow BIRD_KEEPER #11: Route 20
	def_trainer BERT, "Bert"
	tr_mon 30, FEAROW
	tr_mon 30, FEAROW
	tr_mon 30, PIDGEOTTO
	end_trainer

	; Yellow BIRD_KEEPER #12: Unused
	def_trainer BIRD_KEEPER_RICK, "Rick"
	tr_mon 39, PIDGEOTTO
	tr_mon 39, PIDGEOTTO
	tr_mon 39, PIDGEY
	tr_mon 39, PIDGEOTTO
	end_trainer

	; Yellow BIRD_KEEPER #13: Unused
	def_trainer BIRD_KEEPER_DOUG, "Doug"
	tr_mon 42, FARFETCH_D
	tr_mon 42, FEAROW
	end_trainer

	; Yellow BIRD_KEEPER #14: Route 14
	def_trainer ROY, "Roy"
	tr_mon 28, PIDGEY
	tr_mon 28, DODUO
	tr_mon 28, PIDGEOTTO
	end_trainer

	; Yellow BIRD_KEEPER #15: Route 14
	def_trainer BIRD_KEEPER_JOSH, "Josh"
	tr_mon 26, PIDGEY
	tr_mon 26, SPEAROW
	tr_mon 26, PIDGEY
	tr_mon 26, FEAROW
	end_trainer

	; Yellow BIRD_KEEPER #16: Route 14
	def_trainer BIRD_KEEPER_SAMMY, "Sammy"
	tr_mon 29, PIDGEOTTO
	tr_mon 29, FEAROW
	end_trainer

	; Yellow BIRD_KEEPER #17: Route 14
	def_trainer BIRD_KEEPER_ROBBY, "Robby"
	tr_mon 28, SPEAROW
	tr_mon 28, DODUO
	tr_mon 28, FEAROW
	end_trainer



SECTION "HikerGroup", ROMX
HikerGroup:

	def_trainer_class HIKER

	; Yellow HIKER #1: Mt. Moon 1F
	def_trainer MARCOS, "Marcos"
	tr_mon 10, GEODUDE
	tr_mon 10, GEODUDE
	tr_mon 10, ONIX
	end_trainer

	; Yellow HIKER #2: Route 25
	def_trainer HIKER_COREY, "Corey"
	tr_mon 15, MACHOP
	tr_mon 15, GEODUDE
	end_trainer

	; Yellow HIKER #3: Route 25
	def_trainer HIKER_DALE, "Dale"
	tr_mon 13, GEODUDE
	tr_mon 13, GEODUDE
	tr_mon 13, MACHOP
	tr_mon 13, GEODUDE
	end_trainer

	; Yellow HIKER #4: Route 25
	def_trainer HIKER_DEREK, "Derek"
	tr_mon 17, ONIX
	end_trainer

	; Yellow HIKER #5: Route 9
	def_trainer HIKER_DREW, "Drew"
	tr_mon 21, GEODUDE
	tr_mon 21, ONIX
	end_trainer

	; Yellow HIKER #6: Route 9
	def_trainer CLARKE, "Clarke"
	tr_mon 20, GEODUDE
	tr_mon 20, MACHOP
	tr_mon 20, GEODUDE
	end_trainer

	; Yellow HIKER #7: Route 10
	def_trainer JIM, "Jim"
	tr_mon 21, GEODUDE
	tr_mon 21, ONIX
	end_trainer

	; Yellow HIKER #8: Route 10
	def_trainer EARL, "Earl"
	tr_mon 19, ONIX
	tr_mon 19, GRAVELER
	end_trainer

	; Yellow HIKER #9: Rock Tunnel B1F
	def_trainer FLOYD, "Floyd"
	tr_mon 21, GEODUDE
	tr_mon 21, GEODUDE
	tr_mon 21, GRAVELER
	end_trainer

	; Yellow HIKER #10: Rock Tunnel B1F
	def_trainer GLEN, "Glen"
	tr_mon 25, GEODUDE
	end_trainer

	; Yellow HIKER #11: Route 9/Rock Tunnel B1F
	def_trainer EOIN, "Eoin"
	tr_mon 20, MACHOP
	tr_mon 20, ONIX
	end_trainer

	; Yellow HIKER #12: Rock Tunnel 1F
	def_trainer SEAMUS, "Seamus"
	tr_mon 19, GEODUDE
	tr_mon 19, MACHOP
	tr_mon 19, GEODUDE
	tr_mon 19, GEODUDE
	end_trainer

	; Yellow HIKER #13: Rock Tunnel 1F
	def_trainer HANK, "Hank"
	tr_mon 20, ONIX
	tr_mon 20, ONIX
	tr_mon 20, GEODUDE
	end_trainer

	; Yellow HIKER #14: Rock Tunnel 1F
	def_trainer IRA, "Ira"
	tr_mon 21, GEODUDE
	tr_mon 21, GRAVELER
	end_trainer



SECTION "GruntMGroup", ROMX
GruntMGroup:

	; unused
	def_trainer_class GRUNTM

	; Yellow ROCKET #1: Mt. Moon B2F
	def_trainer GRUNTM_EDDIE, "Eddie"
	tr_mon 13, RATTATA
	tr_mon 13, ZUBAT
	end_trainer

	; Yellow ROCKET #2: Mt. Moon B2F
	def_trainer GRUNTM_GREG, "Greg"
	tr_mon 11, SANDSHREW
	tr_mon 11, RATTATA
	tr_mon 11, ZUBAT
	end_trainer

	; Yellow ROCKET #3: Mt. Moon B2F
	def_trainer GRUNTM_JOSH, "Josh"
	tr_mon 12, ZUBAT
	tr_mon 12, EKANS
	end_trainer

	; Yellow ROCKET #4: Unused
	def_trainer GRUNTM_KENT, "Kent"
	tr_mon 16, RATICATE
	end_trainer

	; Yellow ROCKET #5: Cerulean City
	def_trainer GRUNTM_RICK, "Rick"
	tr_mon 17, MACHOP
	tr_mon 17, DROWZEE
	end_trainer

	; Yellow ROCKET #6: Route 24
	def_trainer GRUNT, "Grunt"
	tr_mon 15, EKANS
	tr_mon 15, ZUBAT
	end_trainer

	; Yellow ROCKET #7: Game Corner
	def_trainer GRUNTM_DOUG, "Doug"
	tr_mon 20, RATICATE
	tr_mon 20, ZUBAT
	end_trainer

	; Yellow ROCKET #8: Rocket Hideout B1F
	def_trainer GRUNTM_SAMMY, "Sammy"
	tr_mon 21, DROWZEE
	tr_mon 21, MACHOP
	end_trainer

	; Yellow ROCKET #9: Rocket Hideout B1F
	def_trainer GRUNTM_ROBBY, "Robby"
	tr_mon 21, RATICATE
	tr_mon 21, RATICATE
	end_trainer

	; Yellow ROCKET #10: Rocket Hideout B1F
	def_trainer GRUNTM_GENE, "Gene"
	tr_mon 20, GRIMER
	tr_mon 20, KOFFING
	tr_mon 20, KOFFING
	end_trainer

	; Yellow ROCKET #11: Rocket Hideout B1F
	def_trainer GRUNTM_ANDY, "Andy"
	tr_mon 19, RATTATA
	tr_mon 19, RATICATE
	tr_mon 19, RATICATE
	tr_mon 19, RATTATA
	end_trainer

	; Yellow ROCKET #12: Rocket Hideout B1F
	def_trainer GRUNTM_BRENT, "Brent"
	tr_mon 22, GRIMER
	tr_mon 22, KOFFING
	end_trainer

	; Yellow ROCKET #13: Rocket Hideout B2F
	def_trainer GRUNTM_CHAD, "Chad"
	tr_mon 17, ZUBAT
	tr_mon 17, KOFFING
	tr_mon 17, GRIMER
	tr_mon 17, ZUBAT
	tr_mon 17, RATICATE
	end_trainer

	; Yellow ROCKET #14: Rocket Hideout B3F
	def_trainer GRUNTM_COREY, "Corey"
	tr_mon 20, RATTATA
	tr_mon 20, RATICATE
	tr_mon 20, DROWZEE
	end_trainer

	; Yellow ROCKET #15: Rocket Hideout B3F
	def_trainer GRUNTM_DALE, "Dale"
	tr_mon 21, MACHOP
	tr_mon 21, MACHOP
	end_trainer

	; Yellow ROCKET #16: Unused
	def_trainer GRUNTM_DEREK, "Derek"
	tr_mon 23, SANDSHREW
	tr_mon 23, EKANS
	tr_mon 23, SANDSLASH
	end_trainer

	; Yellow ROCKET #17: Unused
	def_trainer GRUNTM_DREW, "Drew"
	tr_mon 23, EKANS
	tr_mon 23, SANDSHREW
	tr_mon 23, ARBOK
	end_trainer

	; Yellow ROCKET #18: Rocket Hideout B4F
	def_trainer GRUNTM_EARL, "Earl"
	tr_mon 21, KOFFING
	tr_mon 21, ZUBAT
	end_trainer

	; Yellow ROCKET #19: Unused
	def_trainer GRUNTM_FLOYD, "Floyd"
	tr_mon 25, ZUBAT
	tr_mon 25, ZUBAT
	tr_mon 25, GOLBAT
	end_trainer

	; Yellow ROCKET #20: Unused
	def_trainer GRUNTM_GLEN, "Glen"
	tr_mon 26, KOFFING
	tr_mon 26, DROWZEE
	end_trainer

	; Yellow ROCKET #21: Unused
	def_trainer GRUNTM_HANK, "Hank"
	tr_mon 23, ZUBAT
	tr_mon 23, RATTATA
	tr_mon 23, RATICATE
	tr_mon 23, ZUBAT
	end_trainer

	; Yellow ROCKET #22: Unused
	def_trainer GRUNTM_IRA, "Ira"
	tr_mon 26, DROWZEE
	tr_mon 26, KOFFING
	end_trainer

	; Yellow ROCKET #23: Silph Co. 2F
	def_trainer JACK, "Jack"
	tr_mon 29, CUBONE
	tr_mon 29, ZUBAT
	end_trainer

	; Yellow ROCKET #24: Silph Co. 2F
	def_trainer JEFF, "Jeff"
	tr_mon 25, GOLBAT
	tr_mon 25, ZUBAT
	tr_mon 25, ZUBAT
	tr_mon 25, RATICATE
	tr_mon 25, ZUBAT
	end_trainer

	; Yellow ROCKET #25: Silph Co. 3F
	def_trainer KIRK, "Kirk"
	tr_mon 28, RATICATE
	tr_mon 28, HYPNO
	tr_mon 28, RATICATE
	end_trainer

	; Yellow ROCKET #26: Silph Co. 4F
	def_trainer LANE, "Lane"
	tr_mon 29, MACHOP
	tr_mon 29, DROWZEE
	end_trainer

	; Yellow ROCKET #27: Silph Co. 4F
	def_trainer GRUNTM_LOU, "Lou"
	tr_mon 28, EKANS
	tr_mon 28, ZUBAT
	tr_mon 28, CUBONE
	end_trainer

	; Yellow ROCKET #28: Silph Co. 5F
	def_trainer MARCO, "Marco"
	tr_mon 33, ARBOK
	end_trainer

	; Yellow ROCKET #29: Silph Co. 5F
	def_trainer MILO, "Milo"
	tr_mon 33, HYPNO
	end_trainer

	; Yellow ROCKET #30: Silph Co. 6F
	def_trainer GRUNTM_NED, "Ned"
	tr_mon 29, MACHOP
	tr_mon 29, MACHOKE
	end_trainer

	; Yellow ROCKET #31: Silph Co. 6F
	def_trainer GRUNTM_NOLAN, "Nolan"
	tr_mon 28, ZUBAT
	tr_mon 28, ZUBAT
	tr_mon 28, GOLBAT
	end_trainer

	; Yellow ROCKET #32: Silph Co. 7F
	def_trainer OTTO, "Otto"
	tr_mon 26, RATICATE
	tr_mon 26, ARBOK
	tr_mon 26, KOFFING
	tr_mon 26, GOLBAT
	end_trainer

	; Yellow ROCKET #33: Silph Co. 7F
	def_trainer GRUNTM_PAUL, "Paul"
	tr_mon 29, CUBONE
	tr_mon 29, CUBONE
	end_trainer

	; Yellow ROCKET #34: Silph Co. 7F
	def_trainer QUINN, "Quinn"
	tr_mon 29, SANDSHREW
	tr_mon 29, SANDSLASH
	end_trainer

	; Yellow ROCKET #35: Silph Co. 8F
	def_trainer GRUNTM_RAY, "Ray"
	tr_mon 26, RATICATE
	tr_mon 26, ZUBAT
	tr_mon 26, GOLBAT
	tr_mon 26, RATTATA
	end_trainer

	; Yellow ROCKET #36: Silph Co. 8F
	def_trainer REED, "Reed"
	tr_mon 28, WEEZING
	tr_mon 28, GOLBAT
	tr_mon 28, KOFFING
	end_trainer

	; Yellow ROCKET #37: Silph Co. 9F
	def_trainer ROD, "Rod"
	tr_mon 28, DROWZEE
	tr_mon 28, GRIMER
	tr_mon 28, MACHOP
	end_trainer

	; Yellow ROCKET #38: Silph Co. 9F
	def_trainer GRUNTM_ROSS, "Ross"
	tr_mon 28, GOLBAT
	tr_mon 28, DROWZEE
	tr_mon 28, HYPNO
	end_trainer

	; Yellow ROCKET #39: Silph Co. 10F
	def_trainer RUSS, "Russ"
	tr_mon 33, MACHOKE
	end_trainer

	; Yellow ROCKET #40: Silph Co. 11F
	def_trainer SETH, "Seth"
	tr_mon 25, RATTATA
	tr_mon 25, RATTATA
	tr_mon 25, ZUBAT
	tr_mon 25, RATTATA
	tr_mon 25, EKANS
	end_trainer

	; Yellow ROCKET #41: Unused
	def_trainer SHANE, "Shane"
	tr_mon 32, CUBONE
	tr_mon 32, DROWZEE
	tr_mon 32, MAROWAK
	end_trainer

	; Yellow ROCKET #46: Unused
	def_trainer STAN, "Stan"
	tr_mon 16, KOFFING
	end_trainer

	; Yellow ROCKET #47: Unused
	def_trainer GRUNTM_TED, "Ted"
	tr_mon 27, KOFFING
	end_trainer

	; Yellow ROCKET #48: Unused
	def_trainer TIM, "Tim"
	tr_mon 29, WEEZING
	end_trainer

	; Yellow ROCKET #49: Unused
	def_trainer TONY, "Tony"
	tr_mon 33, WEEZING
	end_trainer



SECTION "GruntFGroup", ROMX
GruntFGroup:

	def_trainer_class GRUNTF
	def_trainer 1, "Grunt"
	tr_mon 10, ZUBAT
	tr_mon 12, EKANS
	end_trainer

	def_trainer 2, "Grunt"
	tr_mon 35, ARBOK
	end_trainer

	def_trainer 3, "Grunt"
	tr_mon 36, UMBREON
	tr_mon 35, GLOOM
	end_trainer

	def_trainer 4, "Grunt"
	tr_mon 33, EKANS
	tr_mon 34, ODDISH
	tr_mon 35, ARBOK
	tr_mon 36, GLOOM
	end_trainer

	def_trainer 5, "Grunt"
	tr_mon 29, ARBOK
		tr_moves GLARE, SCREECH, ACID, CRUNCH
	tr_mon 28, QWILFISH
		tr_moves DEFENSE_CURL, MINIMIZE, WATER_GUN, ROLLOUT
	tr_mon 28, GLOOM
		tr_moves GROWTH, STUN_SPORE, SLEEP_POWDER, MEGA_DRAIN
	end_trainer

	def_trainer 6, "Grunt"
	tr_mon 22, EKANS
	tr_mon 23, ARBOK
	tr_mon 23, GLOOM
	end_trainer


SECTION "PokefanMGroup", ROMX
PokefanMGroup:

	def_trainer_class POKEFANM
	def_trainer DEREK1, "Derek"
	tr_mon 18, PIKACHU @ ORAN_BERRY
	end_trainer

	def_trainer DEREK2, "Derek"
	tr_mon 19, PIKACHU @ ORAN_BERRY
	end_trainer

	def_trainer DEREK3, "Derek"
	tr_mon 36, PIKACHU @ SITRUS_BERRY
	end_trainer

	def_trainer WILLIAM, "William"
	tr_mon 16, RAICHU @ ORAN_BERRY
	end_trainer

	def_trainer ROBERT, "Robert"
	tr_mon 56, QUAGSIRE @ SITRUS_BERRY
	end_trainer

	def_trainer JOSHUA, "Joshua"
	tr_mon 54, PIKACHU @ SITRUS_BERRY
	tr_mon 54, PIKACHU @ SITRUS_BERRY
	tr_mon 54, PIKACHU @ SITRUS_BERRY
	tr_mon 54, PIKACHU @ SITRUS_BERRY
	tr_mon 54, PIKACHU @ SITRUS_BERRY
	tr_mon 54, PIKACHU @ SITRUS_BERRY
	end_trainer

	def_trainer CARTER, "Carter"
	tr_mon 59, BULBASAUR @ SITRUS_BERRY
	tr_mon 59, CHARMANDER @ SITRUS_BERRY
	tr_mon 59, SQUIRTLE @ SITRUS_BERRY
	end_trainer

	def_trainer TREVOR, "Trevor"
	tr_mon 57, PSYDUCK @ SITRUS_BERRY
	end_trainer

	def_trainer BRANDON, "Brandon"
	tr_mon 13, SNUBBULL @ ORAN_BERRY
	tr_mon 13, MAREEP
	end_trainer

	def_trainer JEREMY, "Jeremy"
	tr_mon 44, MEOWTH @ SITRUS_BERRY
	tr_mon 45, PERSIAN @ SITRUS_BERRY
	tr_mon 44, MEOWTH @ SITRUS_BERRY
	end_trainer

	def_trainer COLIN, "Colin"
	tr_mon 49, DELIBIRD @ SITRUS_BERRY
	end_trainer

	def_trainer ALEX, "Alex"
	tr_mon 56, NIDOKING @ KINGS_ROCK
	tr_mon 56, SLOWKING @ KINGS_ROCK
	tr_mon 56, SEAKING @ KINGS_ROCK
	end_trainer

	def_trainer REX, "Rex"
	tr_mon 53, PHANPY @ SITRUS_BERRY
	end_trainer

	def_trainer ALLAN, "Allan"
	tr_mon 53, TEDDIURSA @ SITRUS_BERRY
	end_trainer


SECTION "PokefanFGroup", ROMX
PokefanFGroup:

	def_trainer_class POKEFANF
	def_trainer BEVERLY1, "Beverly"
	tr_mon 16, SNUBBULL @ ORAN_BERRY
	end_trainer

	def_trainer BEVERLY2, "Beverly"
	tr_mon 18, SNUBBULL @ ORAN_BERRY
	end_trainer

	def_trainer BEVERLY3, "Beverly"
	tr_mon 30, GRANBULL @ SITRUS_BERRY
	end_trainer

	def_trainer RUTH, "Ruth"
	tr_mon 20, PIKACHU @ ORAN_BERRY
	end_trainer

	def_trainer GEORGIA, "Georgia"
	tr_mon 44, SENTRET @ ORAN_BERRY
	tr_mon 44, SENTRET @ ORAN_BERRY
	tr_mon 44, SENTRET @ ORAN_BERRY
	tr_mon 46, FURRET @ SITRUS_BERRY
	tr_mon 44, SENTRET @ ORAN_BERRY
	end_trainer

	def_trainer JAIME, "Jaime"
	tr_mon 16, MEOWTH @ ORAN_BERRY
	end_trainer

	def_trainer BOONE, "Boone"
	tr_mon 57, PERSIAN @ SITRUS_BERRY
	tr_mon 55, WIGGLYTUFF @ SITRUS_BERRY
	end_trainer

	def_trainer ELEANOR, "Eleanor"
	tr_mon 57, GRANBULL @ SITRUS_BERRY
	tr_mon 55, CLEFABLE @ SITRUS_BERRY
	end_trainer


SECTION "OfficerMGroup", ROMX
OfficerMGroup:

	def_trainer_class OFFICERM
	def_trainer KEITH, "Keith"
	tr_mon 15, GROWLITHE
	tr_mon 15, GROWLITHE
	end_trainer

	def_trainer DIRK, "Dirk"
	tr_mon 15, GROWLITHE
	tr_mon 15, MACHOP
	end_trainer


SECTION "OfficerFGroup", ROMX
OfficerFGroup:

	def_trainer_class OFFICERF
	def_trainer JAMIE, "Jamie"
	tr_mon 54, GROWLITHE
	tr_mon 58, ARCANINE
	tr_mon 57, BLASTOISE
	end_trainer

	def_trainer MARA, "Mara"
	tr_mon 17, GROWLITHE
	end_trainer

	def_trainer JENNY, "Jenny"
	tr_mon 53, SQUIRTLE
	tr_mon 53, SQUIRTLE
	tr_mon 53, SQUIRTLE
	tr_mon 53, SQUIRTLE
	end_trainer


SECTION "NurseGroup", ROMX
NurseGroup:

	def_trainer_class NURSE
	def_trainer BEATRICE, "Beatrice"
	tr_mon LEVEL_FROM_BADGES + 5, CHANSEY
	end_trainer

	def_trainer KEIKO, "Keiko"
	tr_mon LEVEL_FROM_BADGES + 0, HAPPINY
	tr_mon LEVEL_FROM_BADGES + 5, CHANSEY
	end_trainer

	def_trainer JOY, "Joy"
	tr_mon LEVEL_FROM_BADGES + 6, CHANSEY
	end_trainer

	def_trainer WINIFRED, "Winifred"
	tr_mon LEVEL_FROM_BADGES + 6, BLISSEY
	end_trainer


SECTION "PokemaniacGroup", ROMX
PokemaniacGroup:

	def_trainer_class POKEMANIAC

	; Yellow POKEMANIAC #1: Route 10
	def_trainer POKEMANIAC_DREW, "Drew"
	tr_mon 30, RHYHORN
	tr_mon 30, LICKITUNG
	end_trainer

	; Yellow POKEMANIAC #2: Route 10
	def_trainer POKEMANIAC_EARL, "Earl"
	tr_mon 20, CUBONE
	tr_mon 20, SLOWPOKE
	end_trainer

	; Yellow POKEMANIAC #3: Rock Tunnel B1F
	def_trainer POKEMANIAC_FLOYD, "Floyd"
	tr_mon 20, SLOWPOKE
	tr_mon 20, SLOWPOKE
	tr_mon 20, SLOWPOKE
	end_trainer

	; Yellow POKEMANIAC #4: Rock Tunnel B1F
	def_trainer POKEMANIAC_GLEN, "Glen"
	tr_mon 22, CHARMANDER
	tr_mon 22, CUBONE
	end_trainer

	; Yellow POKEMANIAC #5: Rock Tunnel B1F
	def_trainer POKEMANIAC_HANK, "Hank"
	tr_mon 25, SLOWPOKE
	end_trainer

	; Yellow POKEMANIAC #6: Victory Road 2F
	def_trainer POKEMANIAC_IRA, "Ira"
	tr_mon 40, CHARMELEON
	tr_mon 40, LAPRAS
	tr_mon 40, LICKITUNG
	end_trainer

	; Yellow POKEMANIAC #7: Rock Tunnel 1F
	def_trainer POKEMANIAC_JACK, "Jack"
	tr_mon 23, CUBONE
	tr_mon 23, SLOWPOKE
	end_trainer



SECTION "CosplayerGroup", ROMX
CosplayerGroup:

	def_trainer_class COSPLAYER
	def_trainer CLARA, "Clara"
	tr_mon 14, VULPIX
	tr_mon 14, VULPIX
	end_trainer

	def_trainer CHLOE, "Chloe"
	tr_mon LEVEL_FROM_BADGES + 5, VULPIX
	tr_mon LEVEL_FROM_BADGES + 5, PIKACHU
	tr_mon LEVEL_FROM_BADGES + 5, VULPIX
	end_trainer

	def_trainer BROOKE, "Brooke"
	tr_mon 62, NINETALES
	tr_mon 60, VULPIX
	end_trainer

	def_trainer KUROKO, "Kuroko"
	tr_mon 60, VULPIX @ EVIOLITE
	tr_mon 62, NINETALES @ CHARCOAL
	end_trainer

	def_trainer LYRIC, "Lyric"
	tr_mon 54, LANTURN
	tr_mon 53, MAGNEZONE
	tr_mon 55, ELECTRODE
	end_trainer


SECTION "SuperNerdGroup", ROMX
SuperNerdGroup:

	def_trainer_class SUPER_NERD

	; Yellow SUPER_NERD #1: Mt. Moon 1F
	def_trainer JOVAN, "Jovan"
	tr_mon 11, MAGNEMITE
	tr_mon 11, VOLTORB
	end_trainer

	; Yellow SUPER_NERD #2: Mt. Moon B2F
	def_trainer MIGUEL, "Miguel"
	tr_mon 12, GRIMER
	tr_mon 12, VOLTORB
	tr_mon 12, KOFFING
	end_trainer

	; Yellow SUPER_NERD #3: Route 8
	def_trainer SAM, "Sam"
	tr_mon 20, VOLTORB
	tr_mon 20, KOFFING
	tr_mon 20, VOLTORB
	tr_mon 20, MAGNEMITE
	end_trainer

	; Yellow SUPER_NERD #4: Route 8
	def_trainer TYRONE, "Tyrone"
	tr_mon 22, GRIMER
	tr_mon 22, MUK
	tr_mon 22, GRIMER
	end_trainer

	; Yellow SUPER_NERD #5: Route 8
	def_trainer KARL, "Karl"
	tr_mon 26, KOFFING
	end_trainer

	; Yellow SUPER_NERD #6: Unused
	def_trainer SUPER_NERD_LYLE, "Lyle"
	tr_mon 22, KOFFING
	tr_mon 22, MAGNEMITE
	tr_mon 22, WEEZING
	end_trainer

	; Yellow SUPER_NERD #7: Unused
	def_trainer SUPER_NERD_MITCH, "Mitch"
	tr_mon 20, MAGNEMITE
	tr_mon 20, MAGNEMITE
	tr_mon 20, KOFFING
	tr_mon 20, MAGNEMITE
	end_trainer

	; Yellow SUPER_NERD #8: Unused
	def_trainer NEIL, "Neil"
	tr_mon 24, MAGNEMITE
	tr_mon 24, VOLTORB
	end_trainer

	; Yellow SUPER_NERD #9: Cinnabar Gym
	def_trainer ORSON, "Orson"
	tr_mon 36, VULPIX
	tr_mon 36, VULPIX
	tr_mon 36, NINETALES
	end_trainer

	; Yellow SUPER_NERD #10: Cinnabar Gym
	def_trainer PHIL, "Phil"
	tr_mon 34, PONYTA
	tr_mon 34, CHARMANDER
	tr_mon 34, VULPIX
	tr_mon 34, GROWLITHE
	end_trainer

	; Yellow SUPER_NERD #11: Cinnabar Gym
	def_trainer SUPER_NERD_ROY, "Roy"
	tr_mon 41, RAPIDASH
	end_trainer

	; Yellow SUPER_NERD #12: Cinnabar Gym
	def_trainer TAD, "Tad"
	tr_mon 37, GROWLITHE
	tr_mon 37, VULPIX
	end_trainer



SECTION "LassGroup", ROMX
LassGroup:

	def_trainer_class LASS

	; Yellow LASS #1: Route 3
	def_trainer FERN, "Fern"
	tr_mon 9, PIDGEY
	tr_mon 9, PIDGEY
	end_trainer

	; Yellow LASS #2: Route 3
	def_trainer GWEN, "Gwen"
	tr_mon 10, RATTATA
	tr_mon 10, NIDORAN_M
	end_trainer

	; Yellow LASS #3: Route 3
	def_trainer LASS_HOLLY, "Holly"
	tr_mon 14, JIGGLYPUFF
	end_trainer

	; Yellow LASS #4: Route 4
	def_trainer JENNIFER, "Jennifer"
	tr_mon 31, PARAS
	tr_mon 31, PARAS
	tr_mon 31, PARASECT
	end_trainer

	; Yellow LASS #5: Mt. Moon 1F
	def_trainer MIRIAM, "Miriam"
	tr_mon 11, ODDISH
	tr_mon 11, BELLSPROUT
	end_trainer

	; Yellow LASS #6: Mt. Moon 1F
	def_trainer IRIS, "Iris"
	tr_mon 14, CLEFAIRY
	end_trainer

	; Yellow LASS #7: Route 24
	def_trainer IDA, "Ida"
	tr_mon 16, PIDGEY
	tr_mon 16, NIDORAN_F
	end_trainer

	; Yellow LASS #8: Route 24
	def_trainer LASS_JOY, "Joy"
	tr_mon 14, PIDGEY
	tr_mon 14, NIDORAN_F
	end_trainer

	; Yellow LASS #9: Route 25
	def_trainer ELLEN, "Ellen"
	tr_mon 15, NIDORAN_M
	tr_mon 15, NIDORAN_F
	end_trainer

	; Yellow LASS #10: Route 25
	def_trainer LAURA, "Laura"
	tr_mon 13, ODDISH
	tr_mon 13, PIDGEY
	tr_mon 13, ODDISH
	end_trainer

	; Yellow LASS #11: SS Anne 1F Rooms
	def_trainer KATE, "Kate"
	tr_mon 18, PIDGEY
	tr_mon 18, NIDORAN_F
	end_trainer

	; Yellow LASS #12: SS Anne 2F Rooms
	def_trainer LASS_LILY, "Lily"
	tr_mon 20, JIGGLYPUFF
	end_trainer

	; Yellow LASS #13: Route 8
	def_trainer MEADOW, "Meadow"
	tr_mon 23, NIDORAN_F
	tr_mon 23, NIDORINA
	end_trainer

	; Yellow LASS #14: Route 8
	def_trainer MONA, "Mona"
	tr_mon 24, MEOWTH
	tr_mon 24, MEOWTH
	tr_mon 24, MEOWTH
	end_trainer

	; Yellow LASS #15: Route 8
	def_trainer NORA, "Nora"
	tr_mon 19, PIDGEY
	tr_mon 19, RATTATA
	tr_mon 19, NIDORAN_F
	tr_mon 19, MEOWTH
	tr_mon 19, NIDORAN_M
	end_trainer

	; Yellow LASS #16: Route 8
	def_trainer ORA, "Ora"
	tr_mon 22, CLEFAIRY
	tr_mon 22, CLEFAIRY
	end_trainer

	; Yellow LASS #17: Celadon Gym
	def_trainer MICHELLE, "Michelle"
	tr_mon 23, BELLSPROUT
	tr_mon 23, WEEPINBELL
	end_trainer

	; Yellow LASS #18: Celadon Gym
	def_trainer PIA, "Pia"
	tr_mon 23, ODDISH
	tr_mon 23, GLOOM
	end_trainer

	; Yellow LASS #19: Viridian Forest
	def_trainer ROSE, "Rose"
	tr_mon 6, NIDORAN_F
	tr_mon 6, NIDORAN_M
	end_trainer



SECTION "BeautyGroup", ROMX
BeautyGroup:

	def_trainer_class BEAUTY

	; Yellow BEAUTY #1: Celadon Gym
	def_trainer JULIA, "Julia"
	tr_mon 21, ODDISH
	tr_mon 21, BELLSPROUT
	tr_mon 21, ODDISH
	tr_mon 21, BELLSPROUT
	end_trainer

	; Yellow BEAUTY #2: Celadon Gym
	def_trainer DEE, "Dee"
	tr_mon 24, BELLSPROUT
	tr_mon 24, BELLSPROUT
	end_trainer

	; Yellow BEAUTY #3: Celadon Gym
	def_trainer BEAUTY_EVE, "Eve"
	tr_mon 26, EXEGGCUTE
	end_trainer

	; Yellow BEAUTY #4: Route 13
	def_trainer FAYE, "Faye"
	tr_mon 27, RATTATA
	tr_mon 27, VULPIX
	tr_mon 27, RATTATA
	end_trainer

	; Yellow BEAUTY #5: Route 13
	def_trainer GAIL, "Gail"
	tr_mon 29, CLEFAIRY
	tr_mon 29, MEOWTH
	end_trainer

	; Yellow BEAUTY #6: Route 20
	def_trainer BEAUTY_HOPE, "Hope"
	tr_mon 35, SEAKING
	end_trainer

	; Yellow BEAUTY #7: Route 20
	def_trainer IVY, "Ivy"
	tr_mon 30, SHELLDER
	tr_mon 30, SHELLDER
	tr_mon 30, CLOYSTER
	end_trainer

	; Yellow BEAUTY #8: Route 20
	def_trainer BEAUTY_JILL, "Jill"
	tr_mon 31, POLIWAG
	tr_mon 31, SEAKING
	end_trainer

	; Yellow BEAUTY #9: Route 15
	def_trainer BEAUTY_KIM, "Kim"
	tr_mon 29, PIDGEOTTO
	tr_mon 29, WIGGLYTUFF
	end_trainer

	; Yellow BEAUTY #10: Route 15
	def_trainer LOLA, "Lola"
	tr_mon 29, BULBASAUR
	tr_mon 29, IVYSAUR
	end_trainer

	; Yellow BEAUTY #11: Unused
	def_trainer MAE, "Mae"
	tr_mon 33, WEEPINBELL
	tr_mon 33, BELLSPROUT
	tr_mon 33, WEEPINBELL
	end_trainer

	; Yellow BEAUTY #12: Route 19
	def_trainer NELL, "Nell"
	tr_mon 27, POLIWAG
	tr_mon 27, GOLDEEN
	tr_mon 27, SEAKING
	tr_mon 27, GOLDEEN
	tr_mon 27, POLIWAG
	end_trainer

	; Yellow BEAUTY #13: Route 19
	def_trainer OPAL, "Opal"
	tr_mon 30, GOLDEEN
	tr_mon 30, SEAKING
	end_trainer

	; Yellow BEAUTY #14: Route 19
	def_trainer PEG, "Peg"
	tr_mon 29, STARYU
	tr_mon 29, STARYU
	tr_mon 29, STARYU
	end_trainer

	; Yellow BEAUTY #15: Route 20
	def_trainer RAE, "Rae"
	tr_mon 30, SEADRA
	tr_mon 30, HORSEA
	tr_mon 30, SEADRA
	end_trainer



SECTION "BugManiacGroup", ROMX
BugManiacGroup:

	def_trainer_class BUG_MANIAC
	def_trainer LOU, "Lou"
	tr_mon 19, YANMA
		tr_moves BUG_BITE, QUICK_ATTACK, DOUBLE_TEAM, SONIC_BOOM
	end_trainer

	def_trainer ROB, "Rob"
	tr_mon 60, BEEDRILL
	tr_mon 59, BUTTERFREE
	end_trainer

	def_trainer ED, "Ed"
	tr_mon 61, YANMA
	tr_mon 62, BEEDRILL
	tr_mon 62, BUTTERFREE
	end_trainer

	def_trainer DOUG, "Doug"
	tr_mon 59, BUTTERFREE
	tr_mon 57, ARIADOS
	end_trainer

	def_trainer DANE, "Dane"
	tr_mon 59, BEEDRILL
	tr_mon 61, BUTTERFREE
	end_trainer

	def_trainer DION, "Dion"
	tr_mon 63, ARIADOS
	end_trainer

	def_trainer STACEY, "Stacey"
	tr_mon 60, METAPOD
	tr_mon 62, METAPOD
	tr_mon 64, METAPOD
	end_trainer

	def_trainer ELLIS, "Ellis"
	tr_mon 58, WEEDLE
	tr_mon 60, KAKUNA
	tr_mon 62, BEEDRILL
	end_trainer

	def_trainer ABNER, "Abner"
	tr_mon 59, BUTTERFREE
	tr_mon 59, BEEDRILL
	tr_mon 59, PIKACHU
	end_trainer

	def_trainer KENTA, "Kenta"
	tr_mon 60, BEEDRILL
	tr_mon 60, BEEDRILL
	tr_mon 60, PARASECT
	end_trainer

	def_trainer ROBBY, "Robby"
	tr_mon 60, BUTTERFREE
	tr_mon 60, BUTTERFREE
	tr_mon 60, PARASECT
	end_trainer

	def_trainer PIERRE, "Pierre"
	tr_mon 54, YANMA
	tr_mon 54, YANMA
	tr_mon 56, YANMEGA
	end_trainer

	def_trainer DYLAN, "Dylan"
	tr_mon 55, LEDIAN
	tr_mon 55, BUTTERFREE
	end_trainer

	def_trainer KAI, "Kai"
	tr_mon LEVEL_FROM_BADGES + 7, VENONAT
	tr_mon LEVEL_FROM_BADGES + 9, VENOMOTH
	end_trainer


SECTION "RuinManiacGroup", ROMX
RuinManiacGroup:

	def_trainer_class RUIN_MANIAC
	def_trainer JONES, "Jones"
	tr_mon 8, OMANYTE
	tr_mon 8, KABUTO
	end_trainer

	def_trainer LELAND, "Leland"
	tr_mon 23, DUNSPARCE
	tr_mon 25, AERODACTYL
	end_trainer

	def_trainer PETRY, "Petry"
	tr_mon 23, OMANYTE
	tr_mon 23, KABUTO
	tr_mon 25, AERODACTYL
	end_trainer

	def_trainer GLYN, "Glyn"
	tr_mon 25, OMASTAR
	tr_mon 25, KABUTOPS
	end_trainer

	def_trainer SMILTE, "Smilte"
	tr_mon 54, SANDSLASH
	tr_mon 54, DUGTRIO
	tr_mon 56, AERODACTYL
	end_trainer


SECTION "FirebreatherGroup", ROMX
FirebreatherGroup:

	def_trainer_class FIREBREATHER
	def_trainer OTIS, "Otis"
	tr_mon 59, MAGMAR
	tr_mon 58, WEEZING
	tr_mon 61, MAGMAR
	end_trainer

	def_trainer DICK, "Dick"
	tr_mon 17, CHARMELEON
	end_trainer

	def_trainer NED, "Ned"
	tr_mon 16, KOFFING
	tr_mon 17, GROWLITHE
	tr_mon 16, KOFFING
	end_trainer

	def_trainer BURT, "Burt"
	tr_mon 59, WEEZING
	tr_mon 61, MAGCARGO
	end_trainer

	def_trainer BILL, "Bill"
	tr_mon 8, KOFFING
	tr_mon 8, KOFFING
	end_trainer

	def_trainer WALT, "Walt"
	tr_mon 11, MAGMAR
	tr_mon 16, MAGMAR
	end_trainer

	def_trainer RAY, "Ray"
	tr_mon 11, VULPIX
	end_trainer

	def_trainer LYLE, "Lyle"
	tr_mon 44, KOFFING
	tr_mon 46, FLAREON
	tr_mon 45, WEEZING
	end_trainer

	def_trainer JAY, "Jay"
	tr_mon 26, MAGMAR
	end_trainer

	def_trainer OLEG, "Oleg"
	tr_mon LEVEL_FROM_BADGES + 6, WEEZING
	end_trainer

	def_trainer TALA, "Tala"
	tr_mon 61, WEEZING
	tr_mon 62, MAGMORTAR
	end_trainer

	def_trainer CYD, "Cyd"
	tr_mon 53, CHARMANDER
	tr_mon 55, CHARMELEON
	tr_mon 57, CHARIZARD
	end_trainer


SECTION "JugglerGroup", ROMX
JugglerGroup:

	def_trainer_class JUGGLER

	; Yellow JUGGLER #1: Silph Co. 5F
	def_trainer DAVE, "Dave"
	tr_mon 29, KADABRA
	tr_mon 29, MR__MIME
	end_trainer

	; Yellow JUGGLER #2: Victory Road 2F
	def_trainer ERNIE, "Ernie"
	tr_mon 41, DROWZEE
	tr_mon 41, HYPNO
	tr_mon 41, KADABRA
	tr_mon 41, KADABRA
	end_trainer

	; Yellow JUGGLER #3: Fuchsia Gym
	def_trainer FRED, "Fred"
	tr_mon 31, DROWZEE
	tr_mon 31, DROWZEE
	tr_mon 31, KADABRA
	tr_mon 31, DROWZEE
	end_trainer

	; Yellow JUGGLER #4: Fuchsia Gym
	def_trainer GIL, "Gil"
	tr_mon 34, DROWZEE
	tr_mon 34, HYPNO
	end_trainer

	; Yellow JUGGLER #5: Victory Road 2F
	def_trainer HAL, "Hal"
	tr_mon 48, MR__MIME
	end_trainer

	; Yellow JUGGLER #6: Unused
	def_trainer JUGGLER_IVAN, "Ivan"
	tr_mon 33, HYPNO
	end_trainer

	; Yellow JUGGLER #7: Fuchsia Gym
	def_trainer JUGGLER_JAY, "Jay"
	tr_mon 38, HYPNO
	end_trainer

	; Yellow JUGGLER #8: Fuchsia Gym
	def_trainer KEN, "Ken"
	tr_mon 34, DROWZEE
	tr_mon 34, KADABRA
	end_trainer



SECTION "SchoolboyGroup", ROMX
SchoolboyGroup:

	def_trainer_class SCHOOLBOY
	def_trainer JACK1, "Jack"
	tr_mon 12, ODDISH
	tr_mon 15, VOLTORB
	end_trainer

	def_trainer JACK2, "Jack"
	tr_mon 14, ODDISH
	tr_mon 17, VOLTORB
	end_trainer

	def_trainer JACK3, "Jack"
	tr_mon 28, GLOOM
	tr_mon 31, ELECTRODE
	end_trainer

	def_trainer JACK4, "Jack"
	tr_mon 30, GLOOM
	tr_mon 33, GROWLITHE
	tr_mon 33, ELECTRODE
	end_trainer

	def_trainer JACK5, "Jack"
	tr_mon 35, ELECTRODE
		tr_moves SCREECH, SONIC_BOOM, ROLLOUT, LIGHT_SCREEN
	tr_mon 35, GROWLITHE
		tr_moves SUNNY_DAY, LEER, TAKE_DOWN, FLAME_CHARGE
	tr_mon 37, VILEPLUME
		tr_moves SOLAR_BEAM, SLEEP_POWDER, ACID, HEALINGLIGHT
	end_trainer

	def_trainer ALAN1, "Alan"
	tr_mon 17, TANGELA
	end_trainer

	def_trainer ALAN2, "Alan"
	tr_mon 17, TANGELA
	tr_mon 17, YANMA
	end_trainer

	def_trainer ALAN3, "Alan"
	tr_mon 20, NATU
	tr_mon 22, TANGELA
	tr_mon 20, QUAGSIRE
	tr_mon 25, YANMA
	end_trainer

	def_trainer ALAN4, "Alan"
	tr_mon 27, NATU
	tr_mon 27, TANGELA
	tr_mon 30, QUAGSIRE
	tr_mon 30, YANMA
	end_trainer

	def_trainer ALAN5, "Alan"
	tr_mon 35, XATU
		tr_moves PECK, NIGHT_SHADE, SWIFT, FUTURE_SIGHT
	tr_mon 38, TANGROWTH
		tr_moves ANCIENTPOWER, POISONPOWDER, VINE_WHIP, MEGA_DRAIN
	tr_mon 37, YANMA
		tr_moves QUICK_ATTACK, DOUBLE_TEAM, DRAGON_RAGE, WING_ATTACK
	tr_mon 35, QUAGSIRE
		tr_moves LEER, HEADBUTT, AMNESIA, EARTHQUAKE
	end_trainer

	def_trainer CHAD1, "Chad"
	tr_mon 20, MR__MIME
	end_trainer

	def_trainer CHAD2, "Chad"
	tr_mon 20, MR__MIME
	tr_mon 20, MAGNEMITE
	end_trainer

	def_trainer CHAD3, "Chad"
	tr_mon 27, MR__MIME
	tr_mon 31, MAGNETON
	end_trainer

	def_trainer CHAD4, "Chad"
	tr_mon 30, MR__MIME
	tr_mon 34, MAGNETON
	end_trainer

	def_trainer CHAD5, "Chad"
	tr_mon 34, MR__MIME
		tr_moves PSYCHIC_M, LIGHT_SCREEN, REFLECT, ENCORE
	tr_mon 38, MAGNETON
		tr_moves ZAP_CANNON, THUNDER_WAVE, SUPERSONIC, SWIFT
	end_trainer

	def_trainer KIPP, "Kipp"
	tr_mon 55, VOLTORB
	tr_mon 58, VOLTORB
	tr_mon 55, MAGNEMITE
	tr_mon 58, MAGNETON
	end_trainer

	def_trainer JOHNNY, "Johnny"
	tr_mon 18, "Gold", BELLSPROUT @ GOLD_LEAF
	tr_mon 16, "Spin", SPINARAK
	tr_mon 17, "Rat", RATTATA @ ORAN_BERRY
	end_trainer

	def_trainer DANNY, "Danny"
	tr_mon 61, JYNX
	tr_mon 61, ELECTABUZZ
	tr_mon 61, MAGMAR
	end_trainer

	def_trainer TOMMY, "Tommy"
	tr_mon 56, XATU
	tr_mon 57, ALAKAZAM
	end_trainer

	def_trainer DUDLEY, "Dudley"
	tr_mon 55, ODDISH @ SITRUS_BERRY
	end_trainer

	def_trainer JOE, "Joe"
	tr_mon 54, TANGROWTH @ SITRUS_BERRY
	tr_mon 54, VAPOREON
	end_trainer

	def_trainer BILLY, "Billy"
	tr_mon 57, PARAS
	tr_mon 59, PARASECT
	tr_mon 57, POLIWHIRL
	tr_mon 55, DITTO
	end_trainer

	def_trainer NATE, "Nate"
	tr_mon 46, LEDIAN
	tr_mon 48, EXEGGUTOR
	end_trainer

	def_trainer RICKY, "Ricky"
	tr_mon 44, AIPOM
	tr_mon 46, DITTO
	end_trainer

	def_trainer SHERMAN, "Sherman"
	tr_mon 59, FURRET
	tr_mon 61, PIDGEOT
	end_trainer

	def_trainer SCHOOLBOY_CONNOR, "Connor"
	tr_mon 59, SENTRET
	end_trainer

	def_trainer TORIN, "Torin"
	tr_mon 58, SANDSLASH
	tr_mon 55, GOLBAT
	end_trainer

	def_trainer TRAVIS, "Travis"
	tr_mon 59, ODDISH
	end_trainer


SECTION "SchoolgirlGroup", ROMX
SchoolgirlGroup:

	def_trainer_class SCHOOLGIRL
	def_trainer MOLLY, "Molly"
	tr_mon 7, "Teddy", TEDDIURSA
	tr_mon 6, PHANPY
	end_trainer

	def_trainer ELIZA, "Eliza"
	tr_mon 18, "Silver", ODDISH @ SILVER_LEAF
	tr_mon 16, "Lady", LEDYBA
	tr_mon 17, "Tret", SENTRET @ ORAN_BERRY
	end_trainer

	def_trainer FAITH, "Faith"
	tr_mon 57, BELLSPROUT
	tr_mon 58, WEEPINBELL
	tr_mon 59, "Audrey", VICTREEBEL
	end_trainer

	def_trainer SARAH, "Sarah"
	tr_mon LEVEL_FROM_BADGES + 2, "Charmer", CHARMANDER
	tr_mon LEVEL_FROM_BADGES + 0, SENTRET
	tr_mon LEVEL_FROM_BADGES + 1, MARILL
	end_trainer

	def_trainer ISABEL, "Isabel"
	tr_mon LEVEL_FROM_BADGES + 2, "Turtle", SQUIRTLE
	tr_mon LEVEL_FROM_BADGES + 0, PIDGEY
	tr_mon LEVEL_FROM_BADGES + 1, PIKACHU
	end_trainer

	def_trainer IMOGEN, "Imogen"
	tr_mon 13, "Garlic", BULBASAUR
	tr_mon 11, POLIWAG
	end_trainer


SECTION "PsychicGroup", ROMX
PsychicGroup:

	def_trainer_class PSYCHIC_T

	; Yellow PSYCHIC_TR #1: Saffron Gym
	def_trainer LEON, "Leon"
	tr_mon 31, KADABRA
	tr_mon 31, SLOWPOKE
	tr_mon 31, MR__MIME
	tr_mon 31, KADABRA
	end_trainer

	; Yellow PSYCHIC_TR #2: Saffron Gym
	def_trainer JARED, "Jared"
	tr_mon 34, MR__MIME
	tr_mon 34, KADABRA
	end_trainer

	; Yellow PSYCHIC_TR #3: Saffron Gym
	def_trainer FRANKLIN, "Franklin"
	tr_mon 33, SLOWPOKE
	tr_mon 33, SLOWPOKE
	tr_mon 33, SLOWBRO
	end_trainer

	; Yellow PSYCHIC_TR #4: Saffron Gym
	def_trainer PSYCHIC_T_DAN, "Dan"
	tr_mon 38, SLOWBRO
	end_trainer



SECTION "HexManiacGroup", ROMX
HexManiacGroup:

	def_trainer_class HEX_MANIAC
	def_trainer TAMARA, "Tamara"
	tr_mon 16, GASTLY
	tr_mon 18, MISDREAVUS
	end_trainer

	def_trainer ASHLEY, "Ashley"
	tr_mon LEVEL_FROM_BADGES + 5, HAUNTER
	tr_mon LEVEL_FROM_BADGES + 6, MISMAGIUS
	end_trainer

	def_trainer AMY, "Amy"
	tr_mon 53, MISDREAVUS
	tr_mon 56, GENGAR
	tr_mon 53, HAUNTER
	tr_mon 56, MISMAGIUS
	end_trainer

	def_trainer LUNA, "Luna"
	tr_mon 54, KADABRA
		tr_moves PSYCHIC_M, SHADOW_BALL, CONFUSE_RAY, FUTURE_SIGHT
	tr_mon 56, NINETALES
		tr_moves PSYCHIC_M, SHADOW_BALL, CONFUSE_RAY, FLAMETHROWER
	end_trainer

	def_trainer NATALIE, "Natalie"
	tr_mon 54, DROWZEE
	tr_mon 54, DROWZEE
	tr_mon 56, HYPNO
	end_trainer

	def_trainer VIVIAN, "Vivian"
	tr_mon 54, HAUNTER
	tr_mon 52, HAUNTER
	tr_mon 54, HAUNTER
	tr_mon 56, ALAKAZAM
	end_trainer

	def_trainer ESTHER, "Esther"
	tr_mon 62, MISMAGIUS
	tr_mon 62, MISMAGIUS
	end_trainer

	def_trainer MATILDA, "Matilda"
	tr_mon LEVEL_FROM_BADGES + 3, DROWZEE
	tr_mon LEVEL_FROM_BADGES + 4, MISDREAVUS
	tr_mon LEVEL_FROM_BADGES + 5, HYPNO
	end_trainer

	def_trainer BETHANY, "Bethany"
	tr_mon 53, HAUNTER
	tr_mon 55, GENGAR
	tr_mon 54, MISDREAVUS
	end_trainer

	def_trainer CORYN, "Coryn"
	tr_mon 53, MISMAGIUS
	tr_mon 52, ESPEON
	tr_mon 55, GENGAR
	end_trainer


SECTION "SageGroup", ROMX
SageGroup:

	def_trainer_class SAGE
	def_trainer CHOW, "Chow"
	tr_mon 3, BELLSPROUT
	tr_mon 3, BELLSPROUT
	tr_mon 3, BELLSPROUT
	end_trainer

	def_trainer NICO, "Nico"
	tr_mon 3, BELLSPROUT
	tr_mon 3, BELLSPROUT
	tr_mon 3, HOOTHOOT
	end_trainer

	def_trainer JIN, "Jin"
	tr_mon 7, BELLSPROUT
	end_trainer

	def_trainer TROY, "Troy"
	tr_mon 7, BELLSPROUT
	tr_mon 7, GASTLY
	end_trainer

	def_trainer JEFFREY, "Jeffrey"
	tr_mon 22, HAUNTER
	tr_mon 21, VULPIX
	end_trainer

	def_trainer PING, "Ping"
	tr_mon 17, GASTLY
	tr_mon 17, HOOTHOOT
	tr_mon 18, GASTLY
	tr_mon 18, NOCTOWL
	end_trainer

	def_trainer EDMOND, "Edmond"
	tr_mon 3, BELLSPROUT
	tr_mon 3, HOOTHOOT
	tr_mon 3, BELLSPROUT
	end_trainer

	def_trainer NEAL, "Neal"
	tr_mon 6, BELLSPROUT
	tr_mon 6, HOOTHOOT
	end_trainer


SECTION "MediumGroup", ROMX
MediumGroup:

	def_trainer_class MEDIUM
	def_trainer MARTHA, "Martha"
	tr_mon 18, GASTLY
	tr_mon 20, HAUNTER
	tr_mon 20, MISDREAVUS
	end_trainer

	def_trainer GRACE, "Grace"
	tr_mon 20, HAUNTER
	tr_mon 20, MISDREAVUS
	end_trainer

	def_trainer REBECCA, "Rebecca"
	tr_mon 54, DROWZEE
	tr_mon 54, HYPNO
	end_trainer

	def_trainer DORIS, "Doris"
	tr_mon 53, SLOWPOKE
	tr_mon 55, SLOWBRO
	end_trainer


SECTION "KimonoGirlGroup", ROMX
KimonoGirlGroup:

	def_trainer_class KIMONO_GIRL
	def_trainer NAOKO, "Naoko"
	tr_mon 20, FLAREON @ LUM_BERRY
	end_trainer

	def_trainer SAYO, "Sayo"
	tr_mon 20, ESPEON @ LUM_BERRY
	end_trainer

	def_trainer ZUKI, "Zuki"
	tr_mon 20, UMBREON @ LUM_BERRY
	end_trainer

	def_trainer KUNI, "Kuni"
	tr_mon 20, VAPOREON @ LUM_BERRY
	end_trainer

	def_trainer MIKI, "Miki"
	tr_mon 20, JOLTEON @ LUM_BERRY
	end_trainer

	def_trainer MAKO, "Mako"
	tr_mon LEVEL_FROM_BADGES + 10, LEAFEON @ LUM_BERRY
	end_trainer

	def_trainer AMI, "Ami"
	tr_mon LEVEL_FROM_BADGES + 10, GLACEON @ LUM_BERRY
	end_trainer

	def_trainer MINA, "Mina"
	tr_mon LEVEL_FROM_BADGES + 10, SYLVEON @ LUM_BERRY
	end_trainer


SECTION "ElderGroup", ROMX
ElderGroup:

	def_trainer_class ELDER
	def_trainer LI, "Li"
	tr_mon 7, HOOTHOOT
	tr_mon 7, GASTLY
	tr_mon 10, BELLSPROUT
	end_trainer

	def_trainer GAKU, "Gaku"
	tr_mon 37, NOCTOWL
	tr_mon 38, FLAREON
	tr_mon 38, WEEPINBELL
	end_trainer

	def_trainer MASA, "Masa"
	tr_mon 37, NOCTOWL
	tr_mon 38, JOLTEON
	tr_mon 38, WARTORTLE
	end_trainer

	def_trainer KOJI, "Koji"
	tr_mon 37, NOCTOWL
	tr_mon 38, VAPOREON
	tr_mon 38, NINETALES
	end_trainer


SECTION "SrAndJrGroup", ROMX
SrAndJrGroup:

	def_trainer_class SR_AND_JR
	def_trainer JOANDCATH1, "Jo & Cath"
	tr_mon 18, TEDDIURSA
	tr_mon 16, JIGGLYPUFF
	end_trainer

	def_trainer JOANDCATH2, "Jo & Cath"
	tr_mon 16, JIGGLYPUFF
	tr_mon 18, TEDDIURSA
	end_trainer

	def_trainer IVYANDAMY1, "Ivy & Amy"
	tr_mon 30, FLAAFFY
	tr_mon 28, GLOOM
	end_trainer

	def_trainer IVYANDAMY2, "Ivy & Amy"
	tr_mon 28, GLOOM
	tr_mon 30, FLAAFFY
	end_trainer

	def_trainer BEAANDMAY1, "Bea & May"
	tr_mon LEVEL_FROM_BADGES + 4, IVYSAUR
	tr_mon LEVEL_FROM_BADGES + 0, BULBASAUR
	end_trainer

	def_trainer BEAANDMAY2, "Bea & May"
	tr_mon LEVEL_FROM_BADGES + 0, BULBASAUR
	tr_mon LEVEL_FROM_BADGES + 4, IVYSAUR
	end_trainer


SECTION "CoupleGroup", ROMX
CoupleGroup:

	def_trainer_class COUPLE
	def_trainer GAILANDELI1, "Gail & Eli"
	tr_mon 13, SANDSHREW, MALE
	tr_mon 15, MARILL, MALE
	tr_mon 15, PIKACHU, FEMALE
	tr_mon 13, POLIWAG, FEMALE
	end_trainer

	def_trainer GAILANDELI2, "Gail & Eli"
	tr_mon 15, PIKACHU, FEMALE
	tr_mon 13, POLIWAG, FEMALE
	tr_mon 13, SANDSHREW, MALE
	tr_mon 15, MARILL, MALE
	end_trainer

	def_trainer DUFFANDEDA1, "Duff & Eda"
	tr_mon LEVEL_FROM_BADGES + 2, CLOYSTER, FEMALE
	tr_mon LEVEL_FROM_BADGES + 2, ONIX, MALE
	end_trainer

	def_trainer DUFFANDEDA2, "Duff & Eda"
	tr_mon LEVEL_FROM_BADGES + 2, ONIX, MALE
	tr_mon LEVEL_FROM_BADGES + 2, CLOYSTER, FEMALE
	end_trainer

	def_trainer FOXANDRAE1, "Fox & Rae"
	tr_mon LEVEL_FROM_BADGES + 6, FLAREON, MALE
	tr_mon LEVEL_FROM_BADGES + 6, GLACEON, FEMALE
	end_trainer

	def_trainer FOXANDRAE2, "Fox & Rae"
	tr_mon LEVEL_FROM_BADGES + 6, GLACEON, FEMALE
	tr_mon LEVEL_FROM_BADGES + 6, FLAREON, MALE
	end_trainer

	def_trainer MOEANDLULU1, "Moe & Lulu"
	tr_mon 53, GLOOM, MALE
	tr_mon 53, WEEPINBELL, FEMALE
	end_trainer

	def_trainer MOEANDLULU2, "Moe & Lulu"
	tr_mon 53, WEEPINBELL, FEMALE
	tr_mon 53, GLOOM, MALE
	end_trainer

	def_trainer VICANDTARA1, "Vic & Tara"
	tr_mon 54, MAGMAR, MALE
	tr_mon 53, SUNKERN, FEMALE
	end_trainer

	def_trainer VICANDTARA2, "Vic & Tara"
	tr_mon 53, SUNKERN, FEMALE
	tr_mon 54, MAGMAR, MALE
	end_trainer

	def_trainer TIMANDSUE1, "Tim & Sue"
	tr_mon 53, KADABRA, MALE
	tr_mon 57, GOLDUCK, FEMALE
	end_trainer

	def_trainer TIMANDSUE2, "Tim & Sue"
	tr_mon 57, GOLDUCK, FEMALE
	tr_mon 53, KADABRA, MALE
	end_trainer

	def_trainer JOEANDJO1, "Joe & Jo"
	tr_mon 56, ALAKAZAM, MALE
	tr_mon 52, BUTTERFREE, FEMALE
	end_trainer

	def_trainer JOEANDJO2, "Joe & Jo"
	tr_mon 52, BUTTERFREE, FEMALE
	tr_mon 56, ALAKAZAM, MALE
	end_trainer

	def_trainer ERIKANDSARA1, "Erik&Sara"
	tr_mon LEVEL_FROM_BADGES + 5, SCYTHER, MALE
	tr_mon LEVEL_FROM_BADGES + 5, CHANSEY, FEMALE
	end_trainer

	def_trainer ERIKANDSARA2, "Sara&Erik"
	tr_mon LEVEL_FROM_BADGES + 5, CHANSEY, FEMALE
	tr_mon LEVEL_FROM_BADGES + 5, SCYTHER, MALE
	end_trainer


SECTION "GentlemanGroup", ROMX
GentlemanGroup:

	def_trainer_class GENTLEMAN

	; Yellow GENTLEMAN #1: SS Anne 1F Rooms
	def_trainer GENTLEMAN_DEAN, "Dean"
	tr_mon 18, GROWLITHE
	tr_mon 18, GROWLITHE
	end_trainer

	; Yellow GENTLEMAN #2: SS Anne 1F Rooms
	def_trainer ELI, "Eli"
	tr_mon 19, NIDORAN_M
	tr_mon 19, NIDORAN_F
	end_trainer

	; Yellow GENTLEMAN #3: SS Anne 2F Rooms/Vermilion Gym
	def_trainer GREGORY, "Gregory"
	tr_mon 22, VOLTORB
	tr_mon 22, MAGNEMITE
	end_trainer

	; Yellow GENTLEMAN #4: Unused
	def_trainer GENTLEMAN_FRITZ, "Fritz"
	tr_mon 48, PRIMEAPE
	end_trainer

	; Yellow GENTLEMAN #5: SS Anne 2F Rooms
	def_trainer GUS, "Gus"
	tr_mon 17, GROWLITHE
	tr_mon 17, PONYTA
	end_trainer



SECTION "RichBoyGroup", ROMX
RichBoyGroup:

	def_trainer_class RICH_BOY
	def_trainer WINSTON, "Winston"
	tr_mon 46, PIDGEOT
	tr_mon 44, FURRET
	tr_mon 45, AMPHAROS
	end_trainer

	def_trainer GERALD, "Gerald"
	tr_mon 42, AZUMARILL @ NUGGET
	tr_mon 40, BLISSEY @ NUGGET
	end_trainer

	def_trainer IRVING, "Irving"
	tr_mon LEVEL_FROM_BADGES + 4, TOGETIC @ KINGS_ROCK , MALE
		tr_extra SERENE_GRACE
		tr_dvs 14 All
		tr_moves HEADBUTT, METRONOME, SWEET_KISS, DISARM_VOICE
	tr_mon LEVEL_FROM_BADGES + 4, CHANSEY @ KINGS_ROCK, FEMALE
		tr_extra SERENE_GRACE
		tr_dvs 14 All
		tr_moves HEADBUTT, FRESH_SNACK, SWEET_KISS, ZEN_HEADBUTT
	tr_mon LEVEL_FROM_BADGES + 5, SYLVEON @ KINGS_ROCK, FEMALE
if DEF(FAITHFUL)
		tr_extra CUTE_CHARM
else
		tr_extra SERENE_GRACE
endc
		tr_dvs 14 All
		tr_moves HEADBUTT, ATTRACT, MUD_SLAP, DISARM_VOICE
	end_trainer

	def_trainer TOBIN, "Tobin"
	tr_mon 53, MAGMAR
	tr_mon 54, GOLEM
	tr_mon 55, MACHOKE
	end_trainer


SECTION "LadyGroup", ROMX
LadyGroup:

	def_trainer_class LADY
	def_trainer JESSICA, "Jessica"
	tr_mon 55, BLISSEY @ NUGGET
	tr_mon 54, FURRET @ NUGGET
	end_trainer


SECTION "BreederGroup", ROMX
BreederGroup:

	def_trainer_class BREEDER
	def_trainer JULIE, "Julie"
	tr_mon 7, PICHU @ EVIOLITE
	tr_mon 10, DITTO @ METAL_POWDER
	tr_mon 8, TOGEPI @ EVIOLITE
	end_trainer

	def_trainer THERESA, "Theresa"
	tr_mon 15, MAGBY @ EVIOLITE, FEMALE
	tr_mon 16, ELEKID @ EVIOLITE, FEMALE
		tr_extra SHINY
	end_trainer

	def_trainer JODY, "Jody"
	tr_mon 27, TYROGUE @ EVIOLITE
		tr_moves TACKLE, RAGE, FORESIGHT, HI_JUMP_KICK
	tr_mon 28, MUNCHLAX @ EVIOLITE
		tr_moves METRONOME, BODY_SLAM, SCREECH, GUNK_SHOT
	tr_mon 29, DITTO @ METAL_POWDER
		tr_moves TRANSFORM
	end_trainer

	def_trainer CARLENE, "Carlene"
	tr_mon 58, SMEARGLE @ WISE_GLASSES, FEMALE
		tr_moves SPORE, NASTY_PLOT, HYPER_VOICE, PSYCHIC_M
	tr_mon 58, SMEARGLE @ MUSCLE_BAND, FEMALE
		tr_moves SPORE, SWORDS_DANCE, BODY_SLAM, EARTHQUAKE
	tr_mon 62, DITTO @ METAL_POWDER, FEMALE
		tr_extra SHINY
		tr_moves TRANSFORM
	end_trainer

	def_trainer SOPHIE, "Sophie"
	tr_mon LEVEL_FROM_BADGES + 2, PICHU @ EVIOLITE
	tr_mon LEVEL_FROM_BADGES + 3, PIKACHU @ LIGHT_BALL
	tr_mon LEVEL_FROM_BADGES + 4, RAICHU @ DESTINY_KNOT
	end_trainer

	def_trainer BRENDA, "Brenda"
	tr_mon 55, CLEFABLE @ FAIRYFEATHER
	tr_mon 54, WIGGLYTUFF @ SITRUS_BERRY
	tr_mon 56, SNORLAX @ LEFTOVERS
	end_trainer


SECTION "BakerGroup", ROMX
BakerGroup:

	def_trainer_class BAKER
	def_trainer CHELSIE, "Chelsie"
	tr_mon 18, MILTANK
if DEF(FAITHFUL)
	tr_mon 18, MAGMAR
else
	tr_mon 18, SUNFLORA
endc
	end_trainer

	def_trainer SHARYN, "Sharyn"
	tr_mon 46, MILTANK
	tr_mon 46, TAUROS
	end_trainer

	def_trainer MARGARET, "Margaret"
	tr_mon 55, CHANSEY
	tr_mon 55, MILTANK
	end_trainer

	def_trainer OLGA, "Olga"
	tr_mon 50, TEDDIURSA
	tr_mon 55, URSARING
	tr_mon 53, CHANSEY
	end_trainer


SECTION "CowgirlGroup", ROMX
CowgirlGroup:

	def_trainer_class COWGIRL
	def_trainer ANNIE, "Annie"
	tr_mon LEVEL_FROM_BADGES + 5, MILTANK @ LEFTOVERS, FEMALE
		tr_extra SCRAPPY, ATK_UP_SATK_DOWN
		tr_dvs 15 All
		tr_moves DEFENSE_CURL, ROLLOUT, FRESH_SNACK, BODY_SLAM
	tr_mon LEVEL_FROM_BADGES + 5, TAUROS @ LEFTOVERS, MALE
		tr_extra ANGER_POINT, ATK_UP_SATK_DOWN
		tr_dvs 15 All
		tr_moves ZEN_HEADBUTT, QUICK_ATTACK, PURSUIT, BULK_UP
	end_trainer

	def_trainer APRIL, "April"
	tr_mon LEVEL_FROM_BADGES + 6, TAUROS
	tr_mon LEVEL_FROM_BADGES + 7, TAUROS, PALDEAN_FORM
	tr_mon LEVEL_FROM_BADGES + 8, TAUROS, TAUROS_PALDEAN_FIRE_FORM
	tr_mon LEVEL_FROM_BADGES + 9, TAUROS, TAUROS_PALDEAN_WATER_FORM
	end_trainer

	def_trainer DANIELA, "Daniela"
	tr_mon LEVEL_FROM_BADGES + 3, TAUROS
	tr_mon LEVEL_FROM_BADGES + 3, MILTANK
	end_trainer


SECTION "SailorGroup", ROMX
SailorGroup:

	def_trainer_class SAILOR

	; Yellow SAILOR #1: SS Anne Stern
	def_trainer HUGO, "Hugo"
	tr_mon 18, MACHOP
	tr_mon 18, SHELLDER
	end_trainer

	; Yellow SAILOR #2: SS Anne Stern
	def_trainer IKE, "Ike"
	tr_mon 17, MACHOP
	tr_mon 17, TENTACOOL
	end_trainer

	; Yellow SAILOR #3: SS Anne B1F Rooms
	def_trainer JUDE, "Jude"
	tr_mon 21, SHELLDER
	end_trainer

	; Yellow SAILOR #4: SS Anne B1F Rooms
	def_trainer SAILOR_KYLE, "Kyle"
	tr_mon 17, HORSEA
	tr_mon 17, SHELLDER
	tr_mon 17, TENTACOOL
	end_trainer

	; Yellow SAILOR #5: SS Anne B1F Rooms
	def_trainer SAILOR_LLOYD, "Lloyd"
	tr_mon 18, TENTACOOL
	tr_mon 18, STARYU
	end_trainer

	; Yellow SAILOR #6: SS Anne B1F Rooms
	def_trainer SAILOR_MAX, "Max"
	tr_mon 17, HORSEA
	tr_mon 17, HORSEA
	tr_mon 17, HORSEA
	end_trainer

	; Yellow SAILOR #7: SS Anne B1F Rooms
	def_trainer NOEL, "Noel"
	tr_mon 20, MACHOP
	end_trainer

	; Yellow SAILOR #8: Vermilion Gym
	def_trainer SAILOR_OWEN, "Owen"
	tr_mon 24, MAGNEMITE
	end_trainer



SECTION "SwimmerMGroup", ROMX
SwimmerMGroup:

	def_trainer_class SWIMMERM

	; Yellow SWIMMER #1: Cerulean Gym
	def_trainer SWIMMERM_OTTO, "Otto"
	tr_mon 16, HORSEA
	tr_mon 16, SHELLDER
	end_trainer

	; Yellow SWIMMER #2: Route 19
	def_trainer TUCKER, "Tucker"
	tr_mon 30, TENTACOOL
	tr_mon 30, SHELLDER
	end_trainer

	; Yellow SWIMMER #3: Route 19
	def_trainer JEROME, "Jerome"
	tr_mon 29, GOLDEEN
	tr_mon 29, HORSEA
	tr_mon 29, STARYU
	end_trainer

	; Yellow SWIMMER #4: Route 19
	def_trainer HAROLD, "Harold"
	tr_mon 30, POLIWAG
	tr_mon 30, POLIWHIRL
	end_trainer

	; Yellow SWIMMER #5: Route 19
	def_trainer SWIMMERM_PAUL, "Paul"
	tr_mon 27, HORSEA
	tr_mon 27, TENTACOOL
	tr_mon 27, TENTACOOL
	tr_mon 27, GOLDEEN
	end_trainer

	; Yellow SWIMMER #6: Route 19
	def_trainer SWIMMERM_QUINN, "Quinn"
	tr_mon 29, GOLDEEN
	tr_mon 29, SHELLDER
	tr_mon 29, SEAKING
	end_trainer

	; Yellow SWIMMER #7: Route 19
	def_trainer SWIMMERM_RAY, "Ray"
	tr_mon 30, HORSEA
	tr_mon 30, HORSEA
	end_trainer

	; Yellow SWIMMER #8: Route 19
	def_trainer SWIMMERM_REED, "Reed"
	tr_mon 27, TENTACOOL
	tr_mon 27, TENTACOOL
	tr_mon 27, STARYU
	tr_mon 27, HORSEA
	tr_mon 27, TENTACRUEL
	end_trainer

	; Yellow SWIMMER #9: Route 20
	def_trainer FRANKIE, "Frankie"
	tr_mon 31, SHELLDER
	tr_mon 31, CLOYSTER
	end_trainer

	; Yellow SWIMMER #10: Route 20
	def_trainer LUIS, "Luis"
	tr_mon 35, STARYU
	end_trainer

	; Yellow SWIMMER #11: Route 20
	def_trainer ELMO, "Elmo"
	tr_mon 28, HORSEA
	tr_mon 28, HORSEA
	tr_mon 28, SEADRA
	tr_mon 28, HORSEA
	end_trainer

	; Yellow SWIMMER #12: Route 21
	def_trainer ESTEBAN, "Esteban"
	tr_mon 33, SEADRA
	tr_mon 33, TENTACRUEL
	end_trainer

	; Yellow SWIMMER #13: Route 21
	def_trainer DUANE, "Duane"
	tr_mon 37, STARMIE
	end_trainer

	; Yellow SWIMMER #14: Route 21
	def_trainer TYSON, "Tyson"
	tr_mon 33, STARYU
	tr_mon 33, WARTORTLE
	end_trainer

	; Yellow SWIMMER #15: Route 21
	def_trainer SWIMMERM_ROD, "Rod"
	tr_mon 32, POLIWHIRL
	tr_mon 32, TENTACOOL
	tr_mon 32, SEADRA
	end_trainer



SECTION "SwimmerFGroup", ROMX
SwimmerFGroup:

	def_trainer_class SWIMMERF
	def_trainer ELAINE, "Elaine"
	tr_mon 21, STARYU
	end_trainer

	def_trainer PAULA, "Paula"
	tr_mon 19, STARYU
	tr_mon 19, SHELLDER
	end_trainer

	def_trainer KAYLEE, "Kaylee"
	tr_mon 18, GOLDEEN
	tr_mon 20, GOLDEEN
	tr_mon 20, SEAKING
	end_trainer

	def_trainer SUSIE, "Susie"
	tr_mon 20, PSYDUCK
	tr_mon 22, GOLDEEN
	end_trainer

	def_trainer DENISE, "Denise"
	tr_mon 22, SEEL
	end_trainer

	def_trainer KARA, "Kara"
	tr_mon 20, STARYU
	tr_mon 20, STARMIE
	end_trainer

	def_trainer WENDY, "Wendy"
	tr_mon 21, HORSEA
		tr_moves WATER_GUN, SMOKESCREEN, LEER, BUBBLE_BEAM
	tr_mon 21, HORSEA
		tr_moves DRAGON_RAGE, SMOKESCREEN, LEER, BUBBLE_BEAM
	end_trainer

	def_trainer MARY, "Mary"
	tr_mon 20, GYARADOS
	end_trainer

	def_trainer DAWN, "Debbie" ; MISMATCH
	tr_mon 61, AZUMARILL
	end_trainer

	def_trainer NICOLE, "Nicole"
	tr_mon 59, MARILL
	tr_mon 59, MARILL
	tr_mon 62, LAPRAS
	end_trainer

	def_trainer LORI, "Lori"
	tr_mon 62, STARMIE
	tr_mon 62, STARMIE
	tr_mon 62, STARMIE
	end_trainer

	def_trainer NIKKI, "Nikki"
	tr_mon 58, SEEL
	tr_mon 58, SEEL
	tr_mon 58, SEEL
	tr_mon 62, DEWGONG
	end_trainer

	def_trainer DIANA, "Diana"
	tr_mon 58, GOLDUCK
	end_trainer

	def_trainer BRIANA, "Briana"
	tr_mon 56, SEAKING
	tr_mon 56, LAPRAS
	end_trainer

	def_trainer VIOLA, "Viola"
	tr_mon 58, CLOYSTER
	end_trainer

	def_trainer KATIE, "Lisa" ; MISMATCH
	tr_mon LEVEL_FROM_BADGES + 3, LANTURN
	end_trainer

	def_trainer JILL, "Jill"
	tr_mon LEVEL_FROM_BADGES + 3, DEWGONG
	end_trainer

	def_trainer LISA, "Katie" ; MISMATCH
	tr_mon LEVEL_FROM_BADGES + 0, SEEL
	tr_mon LEVEL_FROM_BADGES + 2, DEWGONG
	end_trainer

	def_trainer ALISON, "Alison"
	tr_mon LEVEL_FROM_BADGES + 4, CORSOLA
	tr_mon LEVEL_FROM_BADGES + 4, SEEL
	end_trainer

	def_trainer STEPHANIE, "Stephanie"
	tr_mon LEVEL_FROM_BADGES + 3, STARYU
	tr_mon LEVEL_FROM_BADGES + 5, SEADRA
	end_trainer

	def_trainer CAROLINE, "Caroline"
	tr_mon LEVEL_FROM_BADGES + 3, REMORAID
	tr_mon LEVEL_FROM_BADGES + 3, REMORAID
	tr_mon LEVEL_FROM_BADGES + 3, REMORAID
	end_trainer

	def_trainer NATALIA, "Natalia"
	tr_mon LEVEL_FROM_BADGES + 4, STARYU
	tr_mon LEVEL_FROM_BADGES + 4, STARYU
	end_trainer

	def_trainer BARBARA, "Barbara"
	tr_mon LEVEL_FROM_BADGES + 5, STARMIE
	end_trainer

	def_trainer SALLY, "Sally"
	tr_mon LEVEL_FROM_BADGES + 1, REMORAID
	tr_mon LEVEL_FROM_BADGES + 3, MANTINE
	end_trainer

	def_trainer TARA, "Tara"
	tr_mon LEVEL_FROM_BADGES + 2, CORSOLA
	tr_mon LEVEL_FROM_BADGES + 2, CORSOLA
	end_trainer

	def_trainer MAYU, "Mayu"
	tr_mon 58, CORSOLA
	tr_mon 59, CORSOLA
	tr_mon 60, CORSOLA
	end_trainer

	def_trainer LEONA, "Leona"
	tr_mon 62, POLITOED
	end_trainer

	def_trainer CHELAN, "Chelan"
	tr_mon 61, AZUMARILL
	end_trainer

	def_trainer KENDRA, "Kendra"
	tr_mon 62, SLOWKING
	end_trainer

	def_trainer WODA, "Woda"
	tr_mon 57, MANTINE
	tr_mon 57, OCTILLERY
	end_trainer

	def_trainer RACHEL, "Rachel"
	tr_mon 53, REMORAID
	tr_mon 53, REMORAID
	tr_mon 53, REMORAID
	tr_mon 55, MANTINE
	end_trainer

	def_trainer MARINA, "Marina"
	tr_mon 63, GOLDUCK
	tr_mon 63, LANTURN
	tr_mon 63, GYARADOS
	end_trainer


SECTION "BurglarGroup", ROMX
BurglarGroup:

	def_trainer_class BURGLAR

	; Yellow BURGLAR #1: Unused
	def_trainer CLIFF, "Cliff"
	tr_mon 29, GROWLITHE
	tr_mon 29, VULPIX
	end_trainer

	; Yellow BURGLAR #2: Unused
	def_trainer BURGLAR_DAVE, "Dave"
	tr_mon 33, GROWLITHE
	end_trainer

	; Yellow BURGLAR #3: Unused
	def_trainer BURGLAR_ERNIE, "Ernie"
	tr_mon 28, VULPIX
	tr_mon 28, CHARMANDER
	tr_mon 28, PONYTA
	end_trainer

	; Yellow BURGLAR #4: Cinnabar Gym
	def_trainer BURGLAR_FRED, "Fred"
	tr_mon 36, GROWLITHE
	tr_mon 36, VULPIX
	tr_mon 36, NINETALES
	end_trainer

	; Yellow BURGLAR #5: Cinnabar Gym
	def_trainer BURGLAR_GIL, "Gil"
	tr_mon 41, PONYTA
	end_trainer

	; Yellow BURGLAR #6: Cinnabar Gym
	def_trainer BURGLAR_HAL, "Hal"
	tr_mon 37, VULPIX
	tr_mon 37, GROWLITHE
	end_trainer

	; Yellow BURGLAR #7: Mansion 2F
	def_trainer BURGLAR_IVAN, "Ivan"
	tr_mon 34, CHARMANDER
	tr_mon 34, CHARMELEON
	end_trainer

	; Yellow BURGLAR #8: Mansion 3F
	def_trainer BURGLAR_JAY, "Jay"
	tr_mon 38, NINETALES
	end_trainer

	; Yellow BURGLAR #9: Mansion B1F
	def_trainer BURGLAR_KEN, "Ken"
	tr_mon 34, GROWLITHE
	tr_mon 34, PONYTA
	end_trainer



SECTION "PIGroup", ROMX
PIGroup:

	def_trainer_class PI
	def_trainer LOOKER, "Looker"
	tr_mon 48, ARCANINE
	tr_mon 48, ELECTABUZZ
	tr_mon 50, POLITOED
	end_trainer


SECTION "ScientistGroup", ROMX
ScientistGroup:

	def_trainer_class SCIENTIST

	; Yellow SCIENTIST #1: Unused
	def_trainer SCIENTIST_HUGO, "Hugo"
	tr_mon 34, KOFFING
	tr_mon 34, VOLTORB
	end_trainer

	; Yellow SCIENTIST #2: Silph Co. 2F
	def_trainer SCIENTIST_IKE, "Ike"
	tr_mon 26, GRIMER
	tr_mon 26, WEEZING
	tr_mon 26, KOFFING
	tr_mon 26, WEEZING
	end_trainer

	; Yellow SCIENTIST #3: Silph Co. 2F
	def_trainer SCIENTIST_JUDE, "Jude"
	tr_mon 28, MAGNEMITE
	tr_mon 28, VOLTORB
	tr_mon 28, MAGNETON
	end_trainer

	; Yellow SCIENTIST #4: Silph Co. 3F/Mansion 1F
	def_trainer SCIENTIST_KYLE, "Kyle"
	tr_mon 29, ELECTRODE
	tr_mon 29, WEEZING
	end_trainer

	; Yellow SCIENTIST #5: Silph Co. 4F
	def_trainer SCIENTIST_LLOYD, "Lloyd"
	tr_mon 33, ELECTRODE
	end_trainer

	; Yellow SCIENTIST #6: Silph Co. 5F
	def_trainer SCIENTIST_MAX, "Max"
	tr_mon 26, MAGNETON
	tr_mon 26, KOFFING
	tr_mon 26, WEEZING
	tr_mon 26, MAGNEMITE
	end_trainer

	; Yellow SCIENTIST #7: Silph Co. 6F
	def_trainer SCIENTIST_NOEL, "Noel"
	tr_mon 25, VOLTORB
	tr_mon 25, KOFFING
	tr_mon 25, MAGNETON
	tr_mon 25, MAGNEMITE
	tr_mon 25, KOFFING
	end_trainer

	; Yellow SCIENTIST #8: Silph Co. 7F
	def_trainer SCIENTIST_OWEN, "Owen"
	tr_mon 29, ELECTRODE
	tr_mon 29, MUK
	end_trainer

	; Yellow SCIENTIST #9: Silph Co. 8F
	def_trainer PAT, "Pat"
	tr_mon 29, GRIMER
	tr_mon 29, ELECTRODE
	end_trainer

	; Yellow SCIENTIST #10: Silph Co. 9F
	def_trainer RUDY, "Rudy"
	tr_mon 28, VOLTORB
	tr_mon 28, KOFFING
	tr_mon 28, MAGNETON
	end_trainer

	; Yellow SCIENTIST #11: Silph Co. 10F
	def_trainer SAUL, "Saul"
	tr_mon 29, MAGNEMITE
	tr_mon 29, KOFFING
	end_trainer

	; Yellow SCIENTIST #12: Mansion 3F
	def_trainer SCIENTIST_TROY, "Troy"
	tr_mon 33, MAGNEMITE
	tr_mon 33, MAGNETON
	tr_mon 33, VOLTORB
	end_trainer

	; Yellow SCIENTIST #13: Mansion B1F
	def_trainer BRAYDON, "Braydon"
	tr_mon 34, MAGNEMITE
	tr_mon 34, ELECTRODE
	end_trainer


SECTION "RocketScientistGroup", ROMX
RocketScientistGroup:

	def_trainer_class ROCKET_SCIENTIST
	def_trainer ROSS, "Ross"
	tr_mon 30, KOFFING, MALE
	tr_mon 30, GRIMER, MALE | ALOLAN_FORM
	end_trainer

	def_trainer MITCH, "Mitch"
	tr_mon 25, DITTO
	tr_mon 25, PORYGON
	end_trainer

	def_trainer JED, "Jed"
	tr_mon 29, MAGNEMITE
	tr_mon 30, MAGNETON
	tr_mon 29, MAGNEMITE
	end_trainer

	def_trainer MARC, "Garrett" ; MISMATCH
	tr_mon 35, MAGNETON
	tr_mon 36, MAGNEMITE
	tr_mon 35, MAGNETON
	end_trainer

	def_trainer RICH, "Trenton" ; MISMATCH
	tr_mon 35, PORYGON_Z
		tr_moves CONVERSION, RECOVER, TRI_ATTACK, PSYBEAM
	end_trainer


SECTION "BoarderGroup", ROMX
BoarderGroup:

	def_trainer_class BOARDER
	def_trainer RONALD, "Ronald"
	tr_mon 33, SEEL
	tr_mon 35, DEWGONG
	tr_mon 33, SNEASEL
	end_trainer

	def_trainer BRAD, "Brad"
	tr_mon 35, SWINUB
	tr_mon 35, SWINUB
	end_trainer

	def_trainer DOUGLAS, "Douglas"
	tr_mon 33, SHELLDER
	tr_mon 35, CLOYSTER
	tr_mon 33, SHELLDER
	end_trainer

	def_trainer SHAUN, "Shaun"
	tr_mon 65, CLOYSTER
	tr_mon 60, DEWGONG
	end_trainer

	def_trainer BRYCE, "Bryce"
	tr_mon 65, DEWGONG
	tr_mon 60, LAPRAS
	end_trainer

	def_trainer STEFAN, "Stefan"
	tr_mon 36, SWINUB
	tr_mon 36, PILOSWINE
	tr_mon 38, SNEASEL
	end_trainer

	def_trainer MAX, "Max"
	tr_mon 36, PILOSWINE, MALE
	tr_mon 37, SANDSLASH, MALE | ALOLAN_FORM
	end_trainer


SECTION "SkierGroup", ROMX
SkierGroup:

	def_trainer_class SKIER
	def_trainer ROXANNE, "Roxanne"
	tr_mon 36, JYNX
	end_trainer

	def_trainer CLARISSA, "Clarissa"
	tr_mon 36, PILOSWINE
	end_trainer

	def_trainer CADY, "Cady"
	tr_mon 63, MAMOSWINE
	end_trainer

	def_trainer MARIA, "Maria"
	tr_mon 39, JYNX
	end_trainer

	def_trainer BECKY, "Becky"
	tr_mon 37, LAPRAS, FEMALE
	tr_mon 38, DEWGONG, FEMALE
	tr_mon 38, NINETALES, FEMALE | ALOLAN_FORM
	end_trainer


SECTION "BlackbeltGroup", ROMX
BlackbeltGroup:

	def_trainer_class BLACKBELT_T

	; Yellow BLACKBELT #1: Fighting Dojo
	def_trainer BLACKBELT_T_TROY, "Troy"
	tr_mon 37, HITMONLEE
	tr_mon 37, HITMONCHAN
	end_trainer

	; Yellow BLACKBELT #2: Fighting Dojo
	def_trainer BLACKBELT_T_VERN, "Vern"
	tr_mon 31, MANKEY
	tr_mon 31, MANKEY
	tr_mon 31, PRIMEAPE
	end_trainer

	; Yellow BLACKBELT #3: Fighting Dojo
	def_trainer BLACKBELT_T_WYATT, "Wyatt"
	tr_mon 32, MACHOP
	tr_mon 32, MACHOKE
	end_trainer

	; Yellow BLACKBELT #4: Fighting Dojo
	def_trainer BLACKBELT_T_BEN, "Ben"
	tr_mon 36, PRIMEAPE
	end_trainer

	; Yellow BLACKBELT #5: Fighting Dojo
	def_trainer BLACKBELT_T_CALVIN, "Calvin"
	tr_mon 31, MACHOP
	tr_mon 31, MANKEY
	tr_mon 31, PRIMEAPE
	end_trainer

	; Yellow BLACKBELT #6: Viridian Gym
	def_trainer BLACKBELT_T_DAN, "Dan"
	tr_mon 40, MACHOP
	tr_mon 40, MACHOKE
	end_trainer

	; Yellow BLACKBELT #7: Viridian Gym
	def_trainer BLACKBELT_T_JOEY, "Joey"
	tr_mon 43, MACHOKE
	end_trainer

	; Yellow BLACKBELT #8: Viridian Gym
	def_trainer BLACKBELT_T_DILLON, "Dillon"
	tr_mon 38, MACHOKE
	tr_mon 38, MACHOP
	tr_mon 38, MACHOKE
	end_trainer

	; Yellow BLACKBELT #9: Victory Road 2F
	def_trainer BLACKBELT_T_EDDIE, "Eddie"
	tr_mon 43, MACHOKE
	tr_mon 43, MACHOP
	tr_mon 43, MACHOKE
	end_trainer



SECTION "BattleGirlGroup", ROMX
BattleGirlGroup:

	def_trainer_class BATTLE_GIRL
	def_trainer SUBARU, "Subaru"
	tr_mon LEVEL_FROM_BADGES + 6, MACHOP
	tr_mon LEVEL_FROM_BADGES + 7, MACHOKE
	tr_mon LEVEL_FROM_BADGES + 8, PRIMEAPE
	end_trainer

	def_trainer DIANE, "Diane"
	tr_mon LEVEL_FROM_BADGES + 8, HITMONLEE
	tr_mon LEVEL_FROM_BADGES + 8, URSARING
	end_trainer

	def_trainer KAGAMI, "Kagami"
	tr_mon LEVEL_FROM_BADGES + 5, PRIMEAPE
	tr_mon LEVEL_FROM_BADGES + 5, MACHOKE
	tr_mon LEVEL_FROM_BADGES + 7, URSARING
	end_trainer

	def_trainer NOZOMI, "Nozomi"
	tr_mon 36, MACHOKE
	tr_mon 36, MACHOKE
	tr_mon 37, HITMONTOP
	end_trainer

	def_trainer RONDA, "Ronda"
	tr_mon 37, HITMONCHAN
	tr_mon 39, MACHAMP
	tr_mon 38, URSARING
	end_trainer

	def_trainer PADMA, "Padma"
	tr_mon LEVEL_FROM_BADGES + 7, HITMONLEE
	tr_mon LEVEL_FROM_BADGES + 8, HITMONCHAN
	tr_mon LEVEL_FROM_BADGES + 9, HITMONTOP
	end_trainer

	def_trainer EMY, "Emy"
	tr_mon LEVEL_FROM_BADGES + 8, PRIMEAPE @ PROTECT_PADS, FEMALE
		tr_extra DEFIANT, ATK_UP_SATK_DOWN
		tr_dvs 15 All
		tr_moves CROSS_CHOP, GUNK_SHOT, BULK_UP, NIGHT_SLASH
	tr_mon LEVEL_FROM_BADGES + 10, URSARING @ PROTECT_PADS, MALE
		tr_extra UNNERVE, ATK_UP_SATK_DOWN
		tr_dvs 15 All
		tr_moves PLAY_ROUGH, SLASH, BELLY_DRUM, NIGHT_SLASH
	end_trainer

	def_trainer SASHA, "Sasha"
	tr_mon 52, PRIMEAPE
	tr_mon 55, TYPHLOSION
	tr_mon 54, RAPIDASH
	end_trainer

	def_trainer MEI, "Mei"
	tr_mon LEVEL_FROM_BADGES + 2, HITMONTOP, FEMALE
	tr_mon LEVEL_FROM_BADGES + 2, MACHOKE, FEMALE
	tr_mon LEVEL_FROM_BADGES + 3, SNEASEL, FEMALE | HISUIAN_FORM
	end_trainer


SECTION "DragonTamerGroup", ROMX
DragonTamerGroup:

	def_trainer_class DRAGON_TAMER
	def_trainer PAUL, "Paul"
	tr_mon 37, DRATINI
	tr_mon 37, DRATINI
	tr_mon 38, DRAGONAIR
	end_trainer

	def_trainer DARIN, "Darin"
	tr_mon 38, DRAGONAIR
		tr_moves BODY_SLAM, SURF, DRAGON_PULSE, AQUA_TAIL
	tr_mon 38, CHARIZARD
		tr_moves SLASH, FLY, DRAGON_CLAW, FLAME_CHARGE
	end_trainer

	def_trainer ADAM, "Adam"
	tr_mon 37, YANMA
	tr_mon 38, SEADRA
	tr_mon 39, DRATINI
	end_trainer

	def_trainer ERICK, "Erick"
	tr_mon 39, DRAGONAIR
		tr_moves THUNDER_WAVE, DRAGON_RAGE, AQUA_TAIL, BODY_SLAM
	tr_mon 38, SEADRA
		tr_moves SMOKESCREEN, AQUA_JET, WATER_PULSE, OUTRAGE
if DEF(FAITHFUL)
	tr_mon 40, DRAGONAIR
		tr_moves WRAP, DRAGON_RAGE, AQUA_TAIL, DRAGON_PULSE
else
	tr_mon 40, YANMEGA
		tr_moves DOUBLE_TEAM, DRAGON_RAGE, SLASH, DRAGON_PULSE
endc
	end_trainer

	def_trainer KAZU, "Kazu"
	tr_mon 40, DRAGONAIR
		tr_moves THUNDER_WAVE, DRAGON_RAGE, AQUA_TAIL, FLAMETHROWER
	tr_mon 40, DRAGONAIR
		tr_moves THUNDER_WAVE, DRAGON_RAGE, AQUA_TAIL, THUNDERBOLT
	tr_mon 40, DRAGONAIR
		tr_moves THUNDER_WAVE, DRAGON_RAGE, AQUA_TAIL, ICE_BEAM
	end_trainer

	def_trainer AEGON, "Aegon"

	tr_mon LEVEL_FROM_BADGES + 8, DRAGONITE @ FOCUS_SASH, MALE
		tr_extra MULTISCALE, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 12 Spe
		tr_moves FOCUS_ENERGY, DRAGON_CLAW, EARTHQUAKE, ICE_PUNCH
	tr_mon LEVEL_FROM_BADGES + 8, KINGDRA @ FOCUS_SASH, MALE
		tr_extra SNIPER, SATK_UP_ATK_DOWN
		tr_evs 252 SAt, 12 Spe
		tr_moves DOUBLE_TEAM, DRAGON_PULSE, SURF, ICE_BEAM
	tr_mon LEVEL_FROM_BADGES + 8, CHARIZARD @ FOCUS_SASH, MALE
		tr_extra BLAZE, ATK_UP_SATK_DOWN
		tr_evs 132 Atk, 132 Spe
		tr_moves DRAGON_DANCE, DRAGON_CLAW, EARTHQUAKE, FLARE_BLITZ
	end_trainer


SECTION "EngineerGroup", ROMX
EngineerGroup:

	def_trainer_class ENGINEER

	; Yellow ENGINEER #1: Unused
	def_trainer ENGINEER_WYATT, "Wyatt"
	tr_mon 21, VOLTORB
	tr_mon 21, MAGNEMITE
	end_trainer

	; Yellow ENGINEER #2: Route 11
	def_trainer BERNIE, "Bernie"
	tr_mon 21, MAGNEMITE
	end_trainer

	; Yellow ENGINEER #3: Route 11
	def_trainer CAMDEN, "Camden"
	tr_mon 18, MAGNEMITE
	tr_mon 18, MAGNEMITE
	tr_mon 18, MAGNETON
	end_trainer


SECTION "TeacherFGroup", ROMX
TeacherFGroup:

	def_trainer_class TEACHER_F
	def_trainer COLETTE, "Colette"
	tr_mon 60, CLEFAIRY
	end_trainer

	def_trainer HILLARY, "Hillary"
	tr_mon 58, AIPOM
	tr_mon 56, SUNFLORA
	tr_mon 59, MAROWAK
	end_trainer

	def_trainer SHIRLEY, "Shirley"
	tr_mon 47, WIGGLYTUFF
	end_trainer

	def_trainer KATHRYN, "Kathryn"
	tr_mon LEVEL_FROM_BADGES + 5, BELLOSSOM
	tr_mon LEVEL_FROM_BADGES + 3, PIDGEOTTO
	tr_mon LEVEL_FROM_BADGES + 2, FURRET
	end_trainer

	def_trainer CLARICE, "Clarice"
	tr_mon 54, FURRET
	tr_mon 56, SUNFLORA
	end_trainer

	def_trainer SERENA, "Serena"
	tr_mon 55, UMBREON
	tr_mon 52, VAPOREON
	tr_mon 54, ESPEON
	end_trainer

SECTION "TeacherMGroup", ROMX
TeacherMGroup:

	def_trainer_class TEACHER_M
	def_trainer NOLAN, "Nolan"
	tr_mon 54, ELECTRODE
	tr_mon 55, MAGNEZONE
	tr_mon 56, ELECTIVIRE
	end_trainer


SECTION "GuitaristMGroup", ROMX
GuitaristMGroup:

	def_trainer_class GUITARISTM

	; Yellow ROCKER #1: Vermilion Gym
	def_trainer VINCENT, "Vincent"
	tr_mon 20, VOLTORB
	tr_mon 20, VOLTORB
	tr_mon 20, VOLTORB
	end_trainer

	; Yellow ROCKER #2: Route 12
	def_trainer GUITARISTM_REX, "Rex"
	tr_mon 29, VOLTORB
	tr_mon 29, ELECTRODE
	end_trainer



SECTION "GuitaristFGroup", ROMX
GuitaristFGroup:

	def_trainer_class GUITARISTF
	def_trainer JANET, "Janet"
	tr_mon 56, PIKACHU, FEMALE | PIKACHU_SURF_FORM
		tr_moves IRON_TAIL, EXTREMESPEED, SURF, THUNDERBOLT
	tr_mon 54, ELECTABUZZ, FEMALE
		tr_moves LIGHT_SCREEN, THUNDERPUNCH, CROSS_CHOP, SCREECH
	tr_mon 55, RAICHU, FEMALE | ALOLAN_FORM
		tr_moves EXTREMESPEED, SURF, THUNDERBOLT, AGILITY
	end_trainer

	def_trainer MORGAN, "Morgan"
	tr_mon 55, ELECTRODE
	tr_mon 55, JOLTEON
	end_trainer

	def_trainer RITSUKO, "Ritsuko"
	tr_mon 56, JOLTEON
	tr_mon 58, JOLTEON
	end_trainer

	def_trainer WANDA, "Wanda"
	tr_mon 53, MAGNEMITE
	tr_mon 54, ELECTRODE
	tr_mon 55, MAGNETON
	end_trainer

	def_trainer JACLYN, "Jaclyn"
	tr_mon 56, ELECTIVIRE
	end_trainer


SECTION "BikerGroup", ROMX
BikerGroup:

	def_trainer_class BIKER

	; Yellow BIKER #1: Route 13
	def_trainer BIKER_SAMMY, "Sammy"
	tr_mon 28, KOFFING
	tr_mon 28, KOFFING
	tr_mon 28, KOFFING
	end_trainer

	; Yellow BIKER #2: Route 14
	def_trainer BIKER_ROBBY, "Robby"
	tr_mon 29, KOFFING
	tr_mon 29, GRIMER
	end_trainer

	; Yellow BIKER #3: Route 15
	def_trainer BIKER_GENE, "Gene"
	tr_mon 25, KOFFING
	tr_mon 25, KOFFING
	tr_mon 25, WEEZING
	tr_mon 25, KOFFING
	tr_mon 25, GRIMER
	end_trainer

	; Yellow BIKER #4: Route 15
	def_trainer BIKER_ANDY, "Andy"
	tr_mon 28, KOFFING
	tr_mon 28, GRIMER
	tr_mon 28, WEEZING
	end_trainer

	; Yellow BIKER #5: Route 16
	def_trainer BIKER_BRENT, "Brent"
	tr_mon 29, GRIMER
	tr_mon 29, KOFFING
	end_trainer

	; Yellow BIKER #6: Route 16
	def_trainer BIKER_CHAD, "Chad"
	tr_mon 33, WEEZING
	end_trainer

	; Yellow BIKER #7: Route 16
	def_trainer BIKER_COREY, "Corey"
	tr_mon 26, GRIMER
	tr_mon 26, GRIMER
	tr_mon 26, GRIMER
	tr_mon 26, GRIMER
	end_trainer

	; Yellow BIKER #8: Route 17
	def_trainer REILLY, "Reilly"
	tr_mon 28, WEEZING
	tr_mon 28, KOFFING
	tr_mon 28, WEEZING
	end_trainer

	; Yellow BIKER #9: Route 17
	def_trainer JOEL, "Joel"
	tr_mon 33, MUK
	end_trainer

	; Yellow BIKER #10: Route 17
	def_trainer GLENN, "Glenn"
	tr_mon 29, VOLTORB
	tr_mon 29, VOLTORB
	end_trainer

	; Yellow BIKER #11: Route 17
	def_trainer BIKER_DALE, "Dale"
	tr_mon 29, WEEZING
	tr_mon 29, MUK
	end_trainer

	; Yellow BIKER #12: Route 17
	def_trainer JACOB, "Jacob"
	tr_mon 25, KOFFING
	tr_mon 25, WEEZING
	tr_mon 25, KOFFING
	tr_mon 25, KOFFING
	tr_mon 25, WEEZING
	end_trainer

	; Yellow BIKER #13: Route 14
	def_trainer BIKER_DEREK, "Derek"
	tr_mon 26, KOFFING
	tr_mon 26, KOFFING
	tr_mon 26, GRIMER
	tr_mon 26, KOFFING
	end_trainer

	; Yellow BIKER #14: Route 14
	def_trainer BIKER_DREW, "Drew"
	tr_mon 28, GRIMER
	tr_mon 28, GRIMER
	tr_mon 28, KOFFING
	end_trainer

	; Yellow BIKER #15: Route 14
	def_trainer BIKER_EARL, "Earl"
	tr_mon 29, KOFFING
	tr_mon 29, MUK
	end_trainer



SECTION "RoughneckGroup", ROMX
RoughneckGroup:

	def_trainer_class ROUGHNECK

	; Yellow CUE_BALL #1: Route 16
	def_trainer ROUGHNECK_PHIL, "Phil"
	tr_mon 28, MACHOP
	tr_mon 28, MANKEY
	tr_mon 28, MACHOP
	end_trainer

	; Yellow CUE_BALL #2: Route 16
	def_trainer ROUGHNECK_ROY, "Roy"
	tr_mon 29, MANKEY
	tr_mon 29, MACHOP
	end_trainer

	; Yellow CUE_BALL #3: Route 16
	def_trainer ROUGHNECK_SAM, "Sam"
	tr_mon 33, MACHOP
	end_trainer

	; Yellow CUE_BALL #4: Route 17
	def_trainer BRIAN, "Brian"
	tr_mon 29, MANKEY
	tr_mon 29, PRIMEAPE
	end_trainer

	; Yellow CUE_BALL #5: Route 17
	def_trainer THERON, "Theron"
	tr_mon 29, MACHOP
	tr_mon 29, MACHOKE
	end_trainer

	; Yellow CUE_BALL #6: Route 17
	def_trainer MARKEY, "Markey"
	tr_mon 33, MACHOKE
	end_trainer

	; Yellow CUE_BALL #7: Route 17
	def_trainer ROUGHNECK_TAD, "Tad"
	tr_mon 26, MANKEY
	tr_mon 26, MANKEY
	tr_mon 26, MACHOKE
	tr_mon 26, MACHOP
	end_trainer

	; Yellow CUE_BALL #8: Route 17
	def_trainer UGO, "Ugo"
	tr_mon 29, PRIMEAPE
	tr_mon 29, MACHOKE
	end_trainer

	; Yellow CUE_BALL #9: Route 21
	def_trainer VAN, "Van"
	tr_mon 31, TENTACOOL
	tr_mon 31, TENTACOOL
	tr_mon 31, TENTACRUEL
	end_trainer



SECTION "TamerGroup", ROMX
TamerGroup:

	def_trainer_class TAMER

	; Yellow TAMER #1: Fuchsia Gym
	def_trainer TAMER_GLEN, "Glen"
	tr_mon 34, SANDSLASH
	tr_mon 34, ARBOK
	end_trainer

	; Yellow TAMER #2: Fuchsia Gym
	def_trainer TAMER_HANK, "Hank"
	tr_mon 33, ARBOK
	tr_mon 33, SANDSLASH
	tr_mon 33, ARBOK
	end_trainer

	; Yellow TAMER #3: Viridian Gym
	def_trainer TAMER_IRA, "Ira"
	tr_mon 43, RHYHORN
	end_trainer

	; Yellow TAMER #4: Viridian Gym
	def_trainer TAMER_JACK, "Jack"
	tr_mon 39, ARBOK
	tr_mon 39, TAUROS
	end_trainer

	; Yellow TAMER #5: Victory Road 2F
	def_trainer TAMER_JEFF, "Jeff"
	tr_mon 44, PERSIAN
	tr_mon 44, GOLDUCK
	end_trainer

	; Yellow TAMER #6: Unused
	def_trainer TAMER_KIRK, "Kirk"
	tr_mon 42, RHYHORN
	tr_mon 42, PRIMEAPE
	tr_mon 42, ARBOK
	tr_mon 42, TAUROS
	end_trainer



SECTION "ArtistGroup", ROMX
ArtistGroup:

	def_trainer_class ARTIST
	def_trainer REINA, "Reina"
	tr_mon 55, MR__MIME
	tr_mon 55, SUDOWOODO
	end_trainer

	def_trainer ALINA, "Alina"
	tr_mon 57, SMEARGLE @ MIRACLE_SEED
		tr_dvs DVS_HP_GRASS ; green
		tr_moves SPORE, FLAMETHROWER, SOLAR_BEAM, GIGA_DRAIN
	end_trainer

	def_trainer MARLENE, "Marlene"
	tr_mon 55, SMEARGLE @ CHARCOAL
		tr_dvs DVS_HP_FIRE ; red
		tr_moves FIRE_BLAST, FLAMETHROWER, EARTH_POWER, WILL_O_WISP
	tr_mon 55, SMEARGLE @ MAGNET
		tr_dvs DVS_HP_ELECTRIC ; yellow
		tr_moves THUNDER, THUNDERBOLT, THUNDER_WAVE, RAIN_DANCE
	tr_mon 55, SMEARGLE @ MYSTIC_WATER
		tr_dvs DVS_HP_WATER ; blue
		tr_moves HYDRO_PUMP, SURF, ICE_BEAM, SCALD
	end_trainer

	def_trainer RIN, "Rin"
	tr_mon 64, SMEARGLE @ TWISTEDSPOON
		tr_dvs DVS_HP_PSYCHIC ; pink
		tr_moves PSYCHIC_M, SPORE, CALM_MIND, RECOVER
	end_trainer


SECTION "AromaLadyGroup", ROMX
AromaLadyGroup:

	def_trainer_class AROMA_LADY
	def_trainer DAHLIA, "Dahlia"
	tr_mon 58, VILEPLUME
	tr_mon 58, BELLOSSOM
	end_trainer

	def_trainer BRYONY, "Bryony"
	tr_mon 55, BELLOSSOM
		tr_moves SOLAR_BEAM, SUNNY_DAY, STUN_SPORE, GROWTH
	tr_mon 55, BELLOSSOM
		tr_moves SOLAR_BEAM, SUNNY_DAY, STUN_SPORE, GROWTH
	end_trainer

	def_trainer HEATHER, "Heather"
	tr_mon 35, CHIKORITA
	tr_mon 45, BAYLEEF
	tr_mon 55, MEGANIUM
	end_trainer

	def_trainer HOLLY, "Holly"
	tr_mon 62, SUNFLORA
	tr_mon 62, SUNFLORA
	end_trainer

	def_trainer PEONY, "Peony"
	tr_mon 50, BULBASAUR
	end_trainer


SECTION "SoldierGroup", ROMX
SoldierGroup:

	def_trainer_class SOLDIER


SECTION "WaiterGroup", ROMX
WaiterGroup:

	def_trainer_class WAITER


SECTION "WaitressGroup", ROMX
WaitressGroup:

	def_trainer_class WAITRESS


SECTION "SightseerMGroup", ROMX
SightseerMGroup:

	def_trainer_class SIGHTSEERM
	def_trainer JASKA, "Jaska"
	tr_mon 50, BULBASAUR
	end_trainer

	def_trainer BLAISE, "Blaise"
	tr_mon 50, "Bulbasaur", BULBASAUR, MALE
	end_trainer

	def_trainer GARETH, "Gareth"
	tr_mon 50, BULBASAUR
	end_trainer

	def_trainer CHESTER, "Chester"
	tr_mon 50, BULBASAUR
	end_trainer

	def_trainer HARI, "Hari"
	tr_mon 50, BULBASAUR
	end_trainer


SECTION "SightseerFGroup", ROMX
SightseerFGroup:

	def_trainer_class SIGHTSEERF
	def_trainer ROSIE, "Rosie"
	tr_mon 50, BULBASAUR
	end_trainer

	def_trainer KAMILA, "Kamila"
	tr_mon 50, BULBASAUR
	end_trainer

	def_trainer NOELLE, "Noelle"
	tr_mon 50, BULBASAUR
	end_trainer

	def_trainer PILAR, "Pilar"
	tr_mon 60, "Antorcha", MAGBY, FEMALE
	tr_mon 61, "Huesitos", CUBONE, MALE
	tr_mon 64, "Luna", ESPEON, FEMALE
	tr_mon 65, "Linterna", LANTURN, FEMALE
	end_trainer

	def_trainer LENIE, "Lenie"
	tr_mon LEVEL_FROM_BADGES + 6, ALAKAZAM @ FLAME_ORB, FEMALE
		tr_extra SYNCHRONIZE, SATK_UP_ATK_DOWN
		tr_evs 168 SAt
		tr_moves LIGHT_SCREEN, REFLECT, PSYCHIC_M, SHADOW_BALL
	tr_mon LEVEL_FROM_BADGES + 6, MACHAMP @ FLAME_ORB, FEMALE
		tr_extra GUTS, ATK_UP_SATK_DOWN
		tr_evs 168 Atk
		tr_moves FACADE, MACH_PUNCH, BULLET_PUNCH, ICE_PUNCH
	tr_mon LEVEL_FROM_BADGES + 6, JOLTEON @ FLAME_ORB, FEMALE
		tr_extra QUICK_FEET, SATK_UP_ATK_DOWN
		tr_evs 168 SAt
		tr_moves THUNDERBOLT, QUICK_ATTACK, HP_ICE, SHADOW_BALL
	end_trainer


SECTION "SightseersGroup", ROMX
SightseersGroup:

	def_trainer_class SIGHTSEERS
	def_trainer LIANDSU1, "Li & Su"
	tr_mon 54, MAGMORTAR, MALE
	tr_mon 54, ELECTIVIRE, FEMALE
	end_trainer

	def_trainer LIANDSU2, "Li & Su"
	tr_mon 54, ELECTIVIRE, FEMALE
	tr_mon 54, MAGMORTAR, MALE
	end_trainer

	def_trainer CYANDVI1, "Cy & Vi"
	tr_mon 64, MR__MIME, MALE
	tr_mon 64, JYNX, FEMALE
	end_trainer

	def_trainer CYANDVI2, "Cy & Vi"
	tr_mon 64, JYNX, FEMALE
	tr_mon 64, MR__MIME, MALE
	end_trainer


SECTION "CooltrainerMGroup", ROMX
CooltrainerMGroup:

	def_trainer_class COOLTRAINERM

	; Yellow COOLTRAINER_M #1: Viridian Gym
	def_trainer COOLTRAINERM_MITCH, "Mitch"
	tr_mon 39, NIDORINO
	tr_mon 39, NIDOKING
	end_trainer

	; Yellow COOLTRAINER_M #2: Victory Road 3F
	def_trainer COOLTRAINERM_NEIL, "Neil"
	tr_mon 43, EXEGGUTOR
	tr_mon 43, CLOYSTER
	tr_mon 43, ARCANINE
	end_trainer

	; Yellow COOLTRAINER_M #3: Victory Road 3F
	def_trainer COOLTRAINERM_ORSON, "Orson"
	tr_mon 43, KINGLER
	tr_mon 43, TENTACRUEL
	tr_mon 43, BLASTOISE
	end_trainer

	; Yellow COOLTRAINER_M #4: Unused
	def_trainer COOLTRAINERM_PHIL, "Phil"
	tr_mon 45, KINGLER
	tr_mon 45, STARMIE
	end_trainer

	; Yellow COOLTRAINER_M #5: Victory Road 1F
	def_trainer COOLTRAINERM_ROY, "Roy"
	tr_mon 42, IVYSAUR
	tr_mon 42, WARTORTLE
	tr_mon 42, CHARMELEON
	tr_mon 42, CHARIZARD
	end_trainer

	; Yellow COOLTRAINER_M #6: Unused
	def_trainer COOLTRAINERM_SAM, "Sam"
	tr_mon 44, IVYSAUR
	tr_mon 44, WARTORTLE
	tr_mon 44, CHARMELEON
	end_trainer

	; Yellow COOLTRAINER_M #7: Unused
	def_trainer COOLTRAINERM_TAD, "Tad"
	tr_mon 49, NIDOKING
	end_trainer

	; Yellow COOLTRAINER_M #8: Unused
	def_trainer COOLTRAINERM_UGO, "Ugo"
	tr_mon 44, KINGLER
	tr_mon 44, CLOYSTER
	end_trainer

	; Yellow COOLTRAINER_M #9: Viridian Gym
	def_trainer COOLTRAINERM_VAN, "Van"
	tr_mon 39, SANDSLASH
	tr_mon 39, DUGTRIO
	end_trainer

	; Yellow COOLTRAINER_M #10: Viridian Gym
	def_trainer WADE, "Wade"
	tr_mon 43, RHYHORN
	end_trainer



SECTION "CooltrainerFGroup", ROMX
CooltrainerFGroup:

	def_trainer_class COOLTRAINERF

	; Yellow COOLTRAINER_F #1: Celadon Gym
	def_trainer VAL, "Val"
	tr_mon 24, WEEPINBELL
	tr_mon 24, GLOOM
	tr_mon 24, IVYSAUR
	end_trainer

	; Yellow COOLTRAINER_F #2: Victory Road 3F
	def_trainer BREE, "Bree"
	tr_mon 43, BELLSPROUT
	tr_mon 43, WEEPINBELL
	tr_mon 43, VICTREEBEL
	end_trainer

	; Yellow COOLTRAINER_F #3: Victory Road 3F
	def_trainer CLEO, "Cleo"
	tr_mon 43, PARASECT
	tr_mon 43, DEWGONG
	tr_mon 43, CHANSEY
	end_trainer

	; Yellow COOLTRAINER_F #4: Unused
	def_trainer DOT, "Dot"
	tr_mon 46, VILEPLUME
	tr_mon 46, BUTTERFREE
	end_trainer

	; Yellow COOLTRAINER_F #5: Victory Road 1F
	def_trainer EDIE, "Edie"
	tr_mon 44, PERSIAN
	tr_mon 44, NINETALES
	end_trainer

	; Yellow COOLTRAINER_F #6: Unused
	def_trainer COOLTRAINERF_FERN, "Fern"
	tr_mon 45, IVYSAUR
	tr_mon 45, VENUSAUR
	end_trainer

	; Yellow COOLTRAINER_F #7: Unused
	def_trainer COOLTRAINERF_GWEN, "Gwen"
	tr_mon 45, NIDORINA
	tr_mon 45, NIDOQUEEN
	end_trainer

	; Yellow COOLTRAINER_F #8: Unused
	def_trainer COOLTRAINERF_HOLLY, "Holly"
	tr_mon 43, PERSIAN
	tr_mon 43, NINETALES
	tr_mon 43, RAICHU
	end_trainer



SECTION "AceDuoGroup", ROMX
AceDuoGroup:

	def_trainer_class ACE_DUO
	def_trainer ELANANDIDA1, "Elan & Ida"
	tr_mon 65, PORYGON2, MALE
	tr_mon 65, AZUMARILL, FEMALE
	end_trainer

	def_trainer ELANANDIDA2, "Elan & Ida"
	tr_mon 65, AZUMARILL, FEMALE
	tr_mon 65, PORYGON2, MALE
	end_trainer

	def_trainer ARAANDBELA1, "Ara & Bela"
	tr_mon 64, TAUROS, MALE
	tr_mon 64, GIRAFARIG, FEMALE
	end_trainer

	def_trainer ARAANDBELA2, "Ara & Bela"
	tr_mon 64, GIRAFARIG, FEMALE
	tr_mon 64, TAUROS, MALE
	end_trainer

	def_trainer THOMANDKAE1, "Thom & Kae"
	tr_mon LEVEL_FROM_BADGES + 2, MAGMAR, MALE
	tr_mon LEVEL_FROM_BADGES + 2, ELECTABUZZ, FEMALE
	end_trainer

	def_trainer THOMANDKAE2, "Thom & Kae"
	tr_mon LEVEL_FROM_BADGES + 2, ELECTABUZZ, FEMALE
	tr_mon LEVEL_FROM_BADGES + 2, MAGMAR, MALE
	end_trainer

	def_trainer ZACANDJEN1, "Zac & Jen"
	tr_mon 62, DUGTRIO, MALE
	tr_mon 62, ELECTIVIRE, FEMALE
	end_trainer

	def_trainer ZACANDJEN2, "Zac & Jen"
	tr_mon 62, ELECTIVIRE, FEMALE
	tr_mon 62, DUGTRIO, MALE
	end_trainer

	def_trainer JAKEANDBRI1, "Jake & Bri"
	tr_mon 37, SANDSLASH, MALE
	tr_mon 39, GOLDUCK, MALE
	tr_mon 37, PARASECT, FEMALE
	tr_mon 39, VAPOREON, FEMALE
	end_trainer

	def_trainer JAKEANDBRI2, "Jake & Bri"
	tr_mon 37, PARASECT, FEMALE
	tr_mon 39, VAPOREON, FEMALE
	tr_mon 37, SANDSLASH, MALE
	tr_mon 39, GOLDUCK, MALE
	end_trainer

	def_trainer DANANDCARA1, "Dan & Cara"
	tr_mon 38, SEADRA, MALE
		tr_moves SMOKESCREEN, WATER_PULSE, OUTRAGE, WATERFALL
	tr_mon 38, SEADRA, FEMALE
		tr_moves SMOKESCREEN, WATER_PULSE, OUTRAGE, WHIRLPOOL
	end_trainer

	def_trainer DANANDCARA2, "Dan & Cara"
	tr_mon 38, SEADRA, FEMALE
		tr_moves SMOKESCREEN, WATER_PULSE, OUTRAGE, WHIRLPOOL
	tr_mon 38, SEADRA, MALE
		tr_moves SMOKESCREEN, WATER_PULSE, OUTRAGE, WATERFALL
	end_trainer


SECTION "VeteranMGroup", ROMX
VeteranMGroup:

	def_trainer_class VETERANM
	def_trainer MATT, "Matthew" ; MISMATCH
	tr_mon 41, FERALIGATR @ KINGS_ROCK
		tr_moves SCARY_FACE, METAL_CLAW, CRUNCH, WATERFALL
	tr_mon 40, AMPHAROS @ MAGNET
		tr_moves THUNDER_WAVE, CONFUSE_RAY, DRAGON_PULSE, THUNDERBOLT
	tr_mon 38, URSARING @ LEFTOVERS
		tr_moves BELLY_DRUM, PLAY_ROUGH, SLASH, STRENGTH
	tr_mon 38, NOCTOWL @ QUICK_CLAW
		tr_moves REFLECT, PSYCHIC_M, SHADOW_BALL, AIR_SLASH
	tr_mon 39, ARCANINE @ CHARCOAL
		tr_moves FLAME_CHARGE, FLAMETHROWER, DOUBLE_KICK, TAKE_DOWN
	tr_mon 37, SANDSLASH @ HARD_STONE
		tr_moves SLASH, EARTHQUAKE, DEFENSE_CURL, ROLLOUT
	end_trainer

	def_trainer REMY, "Remy"
	tr_mon 42, BLASTOISE @ MYSTIC_WATER
if DEF(FAITHFUL)
		tr_moves SURF, AQUA_TAIL, ICE_BEAM, BODY_SLAM
else
		tr_moves SURF, AQUA_TAIL, ICE_BEAM, FLASH_CANNON
endc
	tr_mon 41, NINETALES @ CHARCOAL
		tr_moves FLAMETHROWER, SHADOW_BALL, CONFUSE_RAY, EXTRASENSORY
	tr_mon 39, VICTREEBEL @ MIRACLE_SEED
		tr_moves SLUDGE_BOMB, SEED_BOMB, SLEEP_POWDER, SWORDS_DANCE
	tr_mon 39, RAICHU @ SILK_SCARF
		tr_moves SURF, THUNDERBOLT, EXTREMESPEED, NASTY_PLOT
	tr_mon 40, ALAKAZAM @ TWISTEDSPOON
		tr_moves TRI_ATTACK, PSYBEAM, RECOVER, REFLECT
	tr_mon 38, SKARMORY @ SHARP_BEAK
		tr_moves DRILL_PECK, SWIFT, STEEL_WING, ROCK_SMASH
	end_trainer

	def_trainer BARKHORN, "Barkhorn"

	tr_mon LEVEL_FROM_BADGES + 5, PUPITAR @ ROCKY_HELMET, MALE
if DEF(FAITHFUL)
		tr_extra SHED_SKIN, ATK_UP_SATK_DOWN
else
		tr_extra BATTLE_ARMOR, ATK_UP_SATK_DOWN
endc
		tr_evs 232 HP
		tr_moves SANDSTORM, ROCK_SLIDE, PURSUIT, OUTRAGE
	tr_mon LEVEL_FROM_BADGES + 6, FORRETRESS @ ROCKY_HELMET, MALE
		tr_extra STURDY, ATK_UP_SATK_DOWN
		tr_evs 232 HP
		tr_moves SPIKES, EXPLOSION, SANDSTORM, DIG
	tr_mon LEVEL_FROM_BADGES + 6, SKARMORY @ ROCKY_HELMET, MALE
		tr_extra STURDY
		tr_evs 232 HP
		tr_moves SPIKES, ROAR, TOXIC, PROTECT
	tr_mon LEVEL_FROM_BADGES + 7, UMBREON @ ROCKY_HELMET, MALE
		tr_extra SYNCHRONIZE
		tr_evs 232 HP
		tr_moves TOXIC, CONFUSE_RAY, FEINT_ATTACK, PROTECT
	end_trainer

	def_trainer EN, "En"
	tr_mon 60, DRAGONITE @ MUSCLE_BAND
		tr_moves DRAGON_CLAW, DRAGON_DANCE, FLY, EARTHQUAKE
	tr_mon 60, ARTICUNO @ QUICK_CLAW
		tr_moves ICE_BEAM, BRAVE_BIRD, ROOST, U_TURN
	tr_mon 60, ZAPDOS @ WISE_GLASSES
		tr_moves THUNDERBOLT, AIR_SLASH, ROOST, EXTRASENSORY
	tr_mon 60, MOLTRES @ FOCUS_BAND
		tr_moves FLAMETHROWER, BRAVE_BIRD, WILL_O_WISP, ANCIENTPOWER
	tr_mon 60, ARCANINE @ SHELL_BELL
		tr_moves FLARE_BLITZ, WILD_CHARGE, CLOSE_COMBAT, EXTREMESPEED
	tr_mon 60, SNORLAX @ LEFTOVERS
		tr_moves BODY_SLAM, CRUNCH, REST, CURSE
	end_trainer


SECTION "VeteranFGroup", ROMX
VeteranFGroup:

	def_trainer_class VETERANF
	def_trainer JOANNE, "Joanne"
	tr_mon 41, VENUSAUR @ MIRACLE_SEED
		tr_moves GROWTH, SLUDGE_BOMB, PETAL_DANCE, SLEEP_POWDER
	tr_mon 38, PIDGEOT @ QUICK_CLAW
		tr_moves ROOST, FLY, SWIFT, ROAR
	tr_mon 39, SCYTHER @ EVIOLITE
		tr_moves SLASH, AERIAL_ACE, SWORDS_DANCE, PURSUIT
	tr_mon 38, ELECTABUZZ @ MAGNET
		tr_moves THUNDERBOLT, BULK_UP, KARATE_CHOP, LIGHT_SCREEN
	tr_mon 40, POLIWRATH @ KINGS_ROCK
		tr_moves WATERFALL, SURF, STRENGTH, BODY_SLAM
	tr_mon 37, FLAREON @ CHARCOAL
		tr_moves SMOKESCREEN, FLAME_CHARGE, QUICK_ATTACK, IRON_TAIL
	end_trainer

	def_trainer JONET, "Jonet"
	tr_mon 41, TYPHLOSION @ CHARCOAL
		tr_moves FLAME_CHARGE, THUNDERPUNCH, DIG, STRENGTH
	tr_mon 40, ESPEON @ NEVERMELTICE
		tr_moves PSYCHIC_M, REFLECT, SHADOW_BALL, QUICK_ATTACK
	tr_mon 39, TOGEKISS @ LEFTOVERS
		tr_moves FLY, FRESH_SNACK, AURA_SPHERE, EXTREMESPEED
	tr_mon 39, OCTILLERY @ QUICK_CLAW
		tr_moves SURF, ICE_BEAM, PSYBEAM, SEED_BOMB
	tr_mon 37, HERACROSS @ KINGS_ROCK
		tr_moves ROCK_SMASH, STRENGTH, AERIAL_ACE, DOUBLE_TEAM
	tr_mon 38, PUPITAR @ EVIOLITE
		tr_moves EARTHQUAKE, ROCK_SLIDE, SCARY_FACE, DARK_PULSE
	end_trainer

	def_trainer LITVYAK, "Litvyak"

	tr_mon LEVEL_FROM_BADGES + 11, ALAKAZAM @ CHOICE_SPECS, FEMALE
		tr_extra TRACE, SATK_UP_ATK_DOWN
		tr_evs 252 SAt, 44 Spe
		tr_moves PSYCHIC_M, SHADOW_BALL, FOCUS_BLAST, HP_FIRE
	tr_mon LEVEL_FROM_BADGES + 11, PORYGON_Z @ CHOICE_SPECS, FEMALE
		tr_extra ADAPTABILITY, SATK_UP_ATK_DOWN
		tr_evs 252 SAt, 44 Spe
		tr_moves TRI_ATTACK, DARK_PULSE, ICE_BEAM, HP_GROUND
	tr_mon LEVEL_FROM_BADGES + 11, GENGAR @ CHOICE_SPECS, FEMALE
if DEF(FAITHFUL)
		tr_extra CURSED_BODY, SATK_UP_ATK_DOWN
else
		tr_extra LEVITATE, SATK_UP_ATK_DOWN
endc
		tr_evs 252 SAt, 44 Spe
		tr_moves SHADOW_BALL, THUNDERBOLT, FOCUS_BLAST, HP_ICE
	end_trainer

	def_trainer MADOKA, "Madoka"
	tr_mon 60, TYRANITAR @ MUSCLE_BAND
		tr_moves ROCK_SLIDE, CRUNCH, IRON_HEAD, FIRE_PUNCH
	tr_mon 60, RAIKOU @ LIGHT_CLAY
		tr_moves THUNDERBOLT, REFLECT, LIGHT_SCREEN, SHADOW_BALL
	tr_mon 60, ENTEI @ ASSAULT_VEST
		tr_moves FLAME_CHARGE, EXTREMESPEED, STONE_EDGE, EARTHQUAKE
	tr_mon 60, SUICUNE @ SHELL_BELL
		tr_moves ICE_BEAM, SCALD, CALM_MIND, REST
	tr_mon 60, SKARMORY @ LEFTOVERS
		tr_moves BRAVE_BIRD, IRON_HEAD, ROOST, SWORDS_DANCE
	tr_mon 60, KINGDRA @ WISE_GLASSES
		tr_moves SURF, DRAGON_PULSE, ICE_BEAM, FLAMETHROWER
	end_trainer


SECTION "ProtonGroup", ROMX
ProtonGroup:

	def_trainer_class PROTON
	def_trainer PROTON1, "Proton"
	tr_mon 39, GOLBAT @ KINGS_ROCK, MALE
		tr_extra INNER_FOCUS
		tr_evs 252 Spe
		tr_moves AERIAL_ACE, CONFUSE_RAY, SUPER_FANG, POISON_JAB
	tr_mon 40, QWILFISH @ BRIGHTPOWDER, MALE
		tr_extra POISON_POINT
		tr_evs 252 Spe
		tr_moves MINIMIZE, BUBBLE_BEAM, PAIN_SPLIT, ROLLOUT
	tr_mon 40, OCTILLERY @ LUM_BERRY, MALE
		tr_extra SNIPER
		tr_evs 252 SAt
		tr_moves OCTAZOOKA, POWER_WHIP, FLAMETHROWER, ICE_BEAM
	tr_mon 41, WEEZING @ CHARCOAL, MALE
		tr_extra LEVITATE
		tr_evs 252 SAt
		tr_moves FIRE_BLAST, EXPLOSION, SLUDGE_BOMB, SMOKESCREEN
	end_trainer

def_trainer PROTON2, "Proton"
	tr_mon 11, ZUBAT, MALE
		tr_extra INNER_FOCUS
		tr_evs 32 Spe
	tr_mon 12, QWILFISH, MALE
		tr_extra POISON_POINT
		tr_evs 32 Spe
	tr_mon 14, KOFFING, MALE
		tr_extra LEVITATE
		tr_evs 32 Spe
	end_trainer


SECTION "PetrelGroup", ROMX
PetrelGroup:

	def_trainer_class PETREL
	def_trainer PETREL1, "Petrel"
	tr_mon 39, DITTO @ CHOICE_SCARF, MALE
		tr_extra IMPOSTER
		tr_evs 252 HP
		tr_moves TRANSFORM
	tr_mon 39, GOLBAT @ EVIOLITE, MALE
		tr_extra INNER_FOCUS
		tr_evs 252 Spe
		tr_moves LEECH_LIFE, AERIAL_ACE, CONFUSE_RAY, SUPER_FANG
	tr_mon 40, MUK @ HARD_STONE, MALE | ALOLAN_FORM
		tr_extra POISON_TOUCH
		tr_evs 252 Atk
		tr_moves FIRE_PUNCH, KNOCK_OFF, POISON_JAB, ROCK_SLIDE
	tr_mon 41, WEEZING @ SILK_SCARF, MALE
		tr_extra LEVITATE
		tr_evs 252 HP
		tr_moves TACKLE, EXPLOSION, VENOSHOCK, SMOKESCREEN
	tr_mon 39, RATICATE @ BLACKGLASSES, MALE | ALOLAN_FORM
		tr_extra HUSTLE
		tr_evs 252 Atk
		tr_moves QUICK_ATTACK, SCREECH, CRUNCH, SUPER_FANG
	end_trainer

	def_trainer PETREL2, "Petrel"
	tr_mon 34, GOLBAT @ EVIOLITE, MALE
		tr_extra INNER_FOCUS
		tr_evs 216 Atk
		tr_moves BITE, AERIAL_ACE, CONFUSE_RAY, SUPER_FANG
	tr_mon 35, MUK @ BLACKGLASSES, MALE | ALOLAN_FORM
		tr_extra POISON_TOUCH
		tr_evs 108 Atk, 108 Spe
		tr_moves MINIMIZE, CRUNCH, VENOSHOCK, KNOCK_OFF
	tr_mon 35, RATICATE @ KINGS_ROCK, MALE | ALOLAN_FORM
		tr_extra HUSTLE
		tr_evs 108 Atk, 108 Spe
		tr_moves SWORDS_DANCE, CRUNCH, SUPER_FANG, HYPER_FANG
	tr_mon 36, WEEZING @ POISON_BARB, MALE
		tr_extra LEVITATE
		tr_evs 108 Atk, 108 SAt
		tr_moves ENDURE, WILL_O_WISP, SLUDGE_BOMB, EXPLOSION
	end_trainer


SECTION "ArcherGroup", ROMX
ArcherGroup:

	def_trainer_class ARCHER
	def_trainer ARCHER1, "Archer"
	tr_mon 41, HOUNDOUR @ EVIOLITE, MALE
		tr_extra FLASH_FIRE
		tr_evs 252 HP
		tr_moves SUPER_FANG, FIRE_SPIN, FEINT_ATTACK, WILL_O_WISP
	tr_mon 43, RATICATE @ BLACKGLASSES, MALE | ALOLAN_FORM
		tr_extra HUSTLE
		tr_evs 124 Atk, 124 Spe
		tr_moves CRUNCH, SUPER_FANG, HYPER_FANG, DOUBLE_EDGE
	tr_mon 41, GENGAR @ SPELL_TAG, MALE
		tr_extra CURSED_BODY
		tr_evs 124 SAt, 124 Spe
		tr_moves HYPNOSIS, CONFUSE_RAY, PAIN_SPLIT, SHADOW_BALL
	tr_mon 42, WEEZING @ BLACK_SLUDGE, MALE
		tr_extra LEVITATE
		tr_evs 252 HP
		tr_moves SMOKESCREEN, WILL_O_WISP, PAIN_SPLIT, SLUDGE_BOMB
	tr_mon 44, HOUNDOOM @ KINGS_ROCK, MALE
		tr_extra FLASH_FIRE
		tr_evs 124 SAt, 124 Spe
		tr_moves SMOKESCREEN, SUPER_FANG, FEINT_ATTACK, FLAMETHROWER
	end_trainer

	def_trainer ARCHER2, "Archer"
	tr_mon 28, HAUNTER @ SPELL_TAG, MALE
		tr_extra LEVITATE
		tr_evs 88 SAt, 88 Spe
		tr_moves DISABLE, NIGHT_SHADE, CONFUSE_RAY, SHADOW_BALL
	tr_mon 30, RATICATE @ BLACKGLASSES, MALE | ALOLAN_FORM
		tr_extra HUSTLE
		tr_evs 88 Atk, 88 Spe
		tr_moves PURSUIT, HYPER_FANG, SCARY_FACE, CRUNCH
	tr_mon 28, WEEZING @ SILK_SCARF, MALE
		tr_extra LEVITATE
		tr_evs 88 Atk, 88 Spe
		tr_moves WILL_O_WISP, EXPLOSION, VENOSHOCK, SMOKESCREEN
	tr_mon 32, HOUNDOOM @ KINGS_ROCK, MALE
		tr_extra FLASH_FIRE
		tr_evs 88 Spe, 88 SAt
		tr_moves FLAMETHROWER, SMOKESCREEN, FEINT_ATTACK, SUPER_FANG
	end_trainer


SECTION "ArianaGroup", ROMX
ArianaGroup:

	def_trainer_class ARIANA
	def_trainer ARIANA1, "Ariana"
	tr_mon 40, ARBOK @ POISON_BARB, FEMALE | ARBOK_ARIANA_FORM
		tr_extra INTIMIDATE
		tr_evs 252 Atk
		tr_moves GLARE, SCREECH, ACID, CRUNCH
	tr_mon 41, VILEPLUME @ MIRACLE_SEED, FEMALE
		tr_extra CHLOROPHYLL
		tr_evs 252 HP
		tr_moves LEECH_SEED, ACID, SLEEP_POWDER, GIGA_DRAIN
	tr_mon 42, HONCHKROW @ BLACKGLASSES, FEMALE
		tr_extra INSOMNIA
		tr_evs 252 Atk
		tr_moves WING_ATTACK, NIGHT_SHADE, CONFUSE_RAY, FEINT_ATTACK
	end_trainer

	def_trainer ARIANA2, "Ariana"
	tr_mon 35, ARBOK @ BLACKGLASSES, FEMALE | ARBOK_ARIANA_FORM
		tr_extra INTIMIDATE
		tr_evs 216 Atk
		tr_moves WRAP, ACID, CRUNCH, GLARE
	tr_mon 36, GLOOM @ MIRACLE_SEED, FEMALE
		tr_extra CHLOROPHYLL
		tr_evs 216 HP
		tr_moves MEGA_DRAIN, GROWTH, SLEEP_POWDER, ACID
	tr_mon 37, MURKROW @ KINGS_ROCK, FEMALE
		tr_extra INSOMNIA
		tr_evs 216 Atk
		tr_moves WING_ATTACK, PURSUIT, CONFUSE_RAY, NIGHT_SHADE
	end_trainer


SECTION "GiovanniGroup", ROMX
GiovanniGroup:

	def_trainer_class GIOVANNI

	; Yellow GIOVANNI #1: Rocket Hideout B4F
	def_trainer GIOVANNI_HIDEOUT, "Giovanni"
	tr_mon 25, ONIX
		tr_moves SCREECH, WRAP, ROCK_THROW, RAGE
	tr_mon 24, RHYHORN
		tr_moves HORN_ATTACK
	tr_mon 29, PERSIAN @ SITRUS_BERRY
		tr_moves GROWL, BITE, SCREECH, PAY_DAY
	end_trainer

	; Yellow GIOVANNI #2: Silph Co. 11F
	def_trainer GIOVANNI_SILPH, "Giovanni"
	tr_mon 37, NIDORINO
		tr_moves DOUBLE_KICK, POISON_STING, FOCUS_ENERGY, FURY_STRIKES
	tr_mon 35, PERSIAN
		tr_moves GROWL, BITE, SCREECH, PAY_DAY
	tr_mon 37, RHYHORN
		tr_moves HORN_ATTACK, STOMP, LEER
	tr_mon 41, NIDOQUEEN @ SITRUS_BERRY
		tr_moves SCRATCH, LEER, BODY_SLAM, DOUBLE_KICK
	end_trainer

	; Yellow GIOVANNI #3: Viridian Gym
	def_trainer GIOVANNI_GYM, "Giovanni"
	tr_mon 50, DUGTRIO @ SOFT_SAND
		tr_moves DIG, MUD_SLAP, EARTHQUAKE
	tr_mon 53, PERSIAN @ SILK_SCARF
		tr_moves SCREECH, DOUBLE_TEAM, FURY_STRIKES, SLASH
	tr_mon 53, NIDOQUEEN @ POISON_BARB
		tr_moves EARTHQUAKE, LEER, THUNDER, DOUBLE_KICK
	tr_mon 55, NIDOKING @ POISON_BARB
		tr_moves EARTHQUAKE, LEER, THUNDER, DOUBLE_KICK
	tr_mon 55, RHYDON @ LEFTOVERS
		tr_moves ROCK_SLIDE, FURY_STRIKES, MEGAHORN, EARTHQUAKE
	end_trainer



SECTION "ProfOakGroup", ROMX
ProfOakGroup:

	def_trainer_class PROF_OAK

	; Yellow PROF_OAK #1: Unused
	def_trainer 1, "Oak"
	tr_mon 66, TAUROS
		tr_moves LEER, RAGE, TAKE_DOWN
	tr_mon 67, EXEGGUTOR
		tr_moves FURY_STRIKES, HYPNOSIS, STOMP
	tr_mon 68, ARCANINE
		tr_moves ROAR, EMBER, LEER, TAKE_DOWN
	tr_mon 69, BLASTOISE
		tr_moves BITE, DEFENSE_CURL, HEADBUTT, HYDRO_PUMP
	tr_mon 70, GYARADOS @ SITRUS_BERRY
		tr_moves DRAGON_RAGE, LEER, HYDRO_PUMP, HYPER_BEAM
	end_trainer

	; Yellow PROF_OAK #2: Unused
	def_trainer 2, "Oak"
	tr_mon 66, TAUROS
		tr_moves LEER, RAGE, TAKE_DOWN
	tr_mon 67, EXEGGUTOR
		tr_moves FURY_STRIKES, HYPNOSIS, STOMP
	tr_mon 68, ARCANINE
		tr_moves ROAR, EMBER, LEER, TAKE_DOWN
	tr_mon 69, VENUSAUR
		tr_moves RAZOR_LEAF, GROWTH, SLEEP_POWDER, SOLAR_BEAM
	tr_mon 70, GYARADOS @ SITRUS_BERRY
		tr_moves DRAGON_RAGE, LEER, HYDRO_PUMP, HYPER_BEAM
	end_trainer

	; Yellow PROF_OAK #3: Unused
	def_trainer 3, "Oak"
	tr_mon 66, TAUROS
		tr_moves LEER, RAGE, TAKE_DOWN
	tr_mon 67, EXEGGUTOR
		tr_moves FURY_STRIKES, HYPNOSIS, STOMP
	tr_mon 68, ARCANINE
		tr_moves ROAR, EMBER, LEER, TAKE_DOWN
	tr_mon 69, CHARIZARD
		tr_moves RAGE, SLASH, FLAMETHROWER, FIRE_SPIN
	tr_mon 70, GYARADOS @ SITRUS_BERRY
		tr_moves DRAGON_RAGE, LEER, HYDRO_PUMP, HYPER_BEAM
	end_trainer



SECTION "ProfElmGroup", ROMX
ProfElmGroup:

	def_trainer_class PROF_ELM
	def_trainer 1, "Elm"
	tr_mon LEVEL_FROM_BADGES + 3, HOOTHOOT
	tr_mon LEVEL_FROM_BADGES + 4, JIGGLYPUFF
	tr_mon LEVEL_FROM_BADGES + 5, CYNDAQUIL
	tr_mon LEVEL_FROM_BADGES + 5, CHIKORITA
	tr_mon LEVEL_FROM_BADGES + 5, TOTODILE
	end_trainer

	def_trainer 2, "Elm"
	tr_mon LEVEL_FROM_BADGES + 3, AIPOM
	tr_mon LEVEL_FROM_BADGES + 4, WIGGLYTUFF
	tr_mon LEVEL_FROM_BADGES + 5, QUILAVA
	tr_mon LEVEL_FROM_BADGES + 5, BAYLEEF
	tr_mon LEVEL_FROM_BADGES + 5, CROCONAW
	end_trainer

	def_trainer 3, "Elm"
	tr_mon LEVEL_FROM_BADGES + 4, AMBIPOM
	tr_mon LEVEL_FROM_BADGES + 5, WIGGLYTUFF
	tr_mon LEVEL_FROM_BADGES + 6, TYPHLOSION
	tr_mon LEVEL_FROM_BADGES + 6, MEGANIUM
	tr_mon LEVEL_FROM_BADGES + 6, FERALIGATR
	end_trainer

	def_trainer 4, "Elm"
	tr_mon LEVEL_FROM_BADGES + 7, AMBIPOM
	tr_mon LEVEL_FROM_BADGES + 8, WIGGLYTUFF
	tr_mon LEVEL_FROM_BADGES + 8, HERACROSS
	tr_mon LEVEL_FROM_BADGES + 9, TYPHLOSION
	tr_mon LEVEL_FROM_BADGES + 9, MEGANIUM
	tr_mon LEVEL_FROM_BADGES + 9, FERALIGATR
	end_trainer


SECTION "ProfIvyGroup", ROMX
ProfIvyGroup:

	def_trainer_class PROF_IVY
	def_trainer 1, "Ivy"
	tr_mon 65, BUTTERFREE @ FOCUS_SASH, FEMALE
		tr_extra COMPOUND_EYES, SPE_UP_ATK_DOWN
		tr_evs 252 Spe, 164 SAt
		tr_moves SLEEP_POWDER, BUG_BUZZ, AIR_SLASH, PSYCHIC_M
	tr_mon 64, POLITOED @ DAMP_ROCK, FEMALE
		tr_extra DRIZZLE, SATK_UP_ATK_DOWN
		tr_evs 252 SAt, 164 HP
		tr_moves SCALD, GIGA_DRAIN, ICE_BEAM, FOCUS_BLAST
	tr_mon 64, VICTREEBEL @ SITRUS_BERRY, FEMALE
		tr_extra GLUTTONY, SPE_UP_ATK_DOWN
		tr_evs 252 Spe, 164 HP
		tr_moves SUBSTITUTE, SLEEP_POWDER, GIGA_DRAIN, SLUDGE_BOMB
	tr_mon 63, RHYPERIOR @ CUSTAP_BERRY, FEMALE
		tr_extra SOLID_ROCK, DEF_UP_SATK_DOWN
		tr_evs 252 Atk, 164 HP
		tr_moves STONE_EDGE, EARTHQUAKE, IRON_HEAD, ENDURE
	tr_mon 63, NIDOQUEEN @ LIFE_ORB, FEMALE
		tr_extra SHEER_FORCE, SPE_UP_ATK_DOWN
		tr_evs 252 Spe, 164 SAt
		tr_moves SLUDGE_BOMB, EARTH_POWER, ICE_BEAM, THUNDER
	tr_mon 66, GYARADOS @ LEFTOVERS, FEMALE
		tr_extra INTIMIDATE, SPE_UP_SATK_DOWN
		tr_evs 252 Spe, 164 Atk
		tr_moves WATERFALL, STONE_EDGE, EARTHQUAKE, DRAGON_DANCE
	end_trainer


SECTION "MysticalmanGroup", ROMX
MysticalmanGroup:

	def_trainer_class MYSTICALMAN
	def_trainer EUSINE, "Eusine"
	tr_mon 27, DROWZEE @ EVIOLITE, MALE
		tr_extra INSOMNIA
		tr_evs 160 HP
		tr_moves DREAM_EATER, HYPNOSIS, DISABLE, PSYBEAM
	tr_mon 27, HAUNTER @ SPELL_TAG, MALE
		tr_extra LEVITATE
		tr_evs 80 SAt, 80 Spe
		tr_moves SHADOW_BALL, HYPNOSIS, CONFUSE_RAY, CURSE
	tr_mon 28, ELECTRODE @ MAGNET, MALE
		tr_extra AFTERMATH, SHINY
		tr_evs 160 SAt
		tr_moves THUNDER, SCREECH, SONIC_BOOM, ROLLOUT
	tr_mon 29, ALAKAZAM @ TWISTEDSPOON, MALE
		tr_extra SYNCHRONIZE
		tr_evs 160 SAt
		tr_moves REFLECT, LIGHT_SCREEN, HP_FIGHTING, PSYBEAM
	end_trainer


SECTION "KarateKingGroup", ROMX
KarateKingGroup:

	def_trainer_class KARATE_KING
	def_trainer KIYO, "Kiyo"
	tr_mon LEVEL_FROM_BADGES + 11, HITMONLEE @ BLACK_BELT
		tr_moves BULK_UP, FOCUS_ENERGY, HI_JUMP_KICK, FORESIGHT
	tr_mon LEVEL_FROM_BADGES + 11, HITMONCHAN @ KINGS_ROCK
		tr_moves THUNDERPUNCH, ICE_PUNCH, FIRE_PUNCH, MACH_PUNCH
	tr_mon LEVEL_FROM_BADGES + 11, HITMONTOP @ FOCUS_BAND
		tr_moves BULK_UP, DOUBLE_KICK, RAPID_SPIN, COUNTER
	end_trainer


SECTION "TowerTycoonGroup", ROMX
TowerTycoonGroup:

	; unused
	def_trainer_class TOWERTYCOON
	def_trainer 1, "Palmer"
	end_trainer

	def_trainer 2, "Palmer"
	tr_mon 74, GYARADOS @ LEFTOVERS, MALE
		tr_extra INTIMIDATE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves DRAGON_DANCE, WATERFALL, CRUNCH, EARTHQUAKE
	tr_mon 74, RHYPERIOR @ CUSTAP_BERRY, MALE
		tr_extra SOLID_ROCK, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves EARTHQUAKE, STONE_EDGE, ENDURE, ICE_PUNCH
	tr_mon 75, DRAGONITE @ DAMP_ROCK, MALE
		tr_extra MULTISCALE, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves HURRICANE, DRAGON_PULSE, RAIN_DANCE, SURF
	tr_mon 73, ALAKAZAM @ FOCUS_SASH, MALE
		tr_extra MAGIC_GUARD, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves PSYCHIC_M, SHADOW_BALL, FOCUS_BLAST, COUNTER
	tr_mon 73, SNORLAX @ FIGY_BERRY, MALE
		tr_extra GLUTTONY, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 Atk
		tr_moves BELLY_DRUM, BODY_SLAM, EARTHQUAKE, CRUNCH
	tr_mon 72, HERACROSS @ SALAC_BERRY, MALE
		tr_extra MOXIE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves MEGAHORN, CLOSE_COMBAT, EARTHQUAKE, ENDURE
	end_trainer


SECTION "FactoryHeadGroup", ROMX
FactoryHeadGroup:

	def_trainer_class FACTORYHEAD
	def_trainer 1, "Thorton"
	end_trainer

	def_trainer 2, "Thorton"
	end_trainer


SECTION "JessieJamesGroup", ROMX
JessieJamesGroup:

	def_trainer_class JESSIE_JAMES

	; Yellow ROCKET #42: Mt. Moon B2F
	def_trainer JESSIE_JAMES_MT_MOON, "& James"
	tr_mon 14, EKANS
		tr_moves WRAP, LEER, POISON_STING
	tr_mon 14, MEOWTH
		tr_moves SCRATCH, GROWL, BITE
	tr_mon 14, KOFFING @ ORAN_BERRY
		tr_moves TACKLE, ACID
	end_trainer

	; Yellow ROCKET #43: Rocket Hideout B4F
	def_trainer JESSIE_JAMES_HIDEOUT, "& James"
	tr_mon 25, KOFFING
		tr_moves TACKLE, ACID
	tr_mon 25, MEOWTH
		tr_moves GROWL, BITE, PAY_DAY, SCREECH
	tr_mon 25, EKANS @ SITRUS_BERRY
		tr_moves LEER, POISON_STING, BITE, GLARE
	end_trainer

	; Yellow ROCKET #44: Pokémon Tower 7F
	def_trainer JESSIE_JAMES_TOWER, "& James"
	tr_mon 27, MEOWTH
		tr_moves GROWL, BITE, PAY_DAY, SCREECH
	tr_mon 27, ARBOK
		tr_moves LEER, POISON_STING, BITE, GLARE
	tr_mon 27, WEEZING @ SITRUS_BERRY
		tr_moves TACKLE, ACID, SLUDGE_BOMB
	end_trainer

	; Yellow ROCKET #45: Silph Co. 11F
	def_trainer JESSIE_JAMES_SILPH, "& James"
	tr_mon 31, WEEZING
		tr_moves TACKLE, ACID, SLUDGE_BOMB
	tr_mon 31, ARBOK
		tr_moves LEER, POISON_STING, BITE, GLARE
	tr_mon 31, MEOWTH @ SITRUS_BERRY
		tr_moves GROWL, BITE, PAY_DAY, SCREECH
	end_trainer



SECTION "LoreleiGroup", ROMX
LoreleiGroup:

	def_trainer_class LORELEI

	; Yellow LORELEI #1: LoreleisRoom
	def_trainer 1, "Lorelei"
	tr_mon 54, DEWGONG @ MYSTIC_WATER
		tr_moves BUBBLE_BEAM, AURORA_BEAM, REST, TAKE_DOWN
	tr_mon 53, CLOYSTER @ MYSTIC_WATER
		tr_moves SUPERSONIC, WHIRLPOOL, ICE_BEAM, ICICLE_SPEAR
	tr_mon 54, SLOWBRO @ MYSTIC_WATER
		tr_moves PSYCHIC_M, SURF, DEFENSE_CURL, AMNESIA
	tr_mon 56, JYNX @ NEVERMELTICE
		tr_moves DOUBLE_SLAP, ICE_PUNCH, HYPNOSIS, THRASH
	tr_mon 56, LAPRAS @ LEFTOVERS
		tr_moves BODY_SLAM, CONFUSE_RAY, BLIZZARD, HYDRO_PUMP
	end_trainer



SECTION "AgathaGroup", ROMX
AgathaGroup:

	def_trainer_class AGATHA

	; Yellow AGATHA #1: AgathasRoom
	def_trainer 1, "Agatha"
	tr_mon 56, GENGAR @ SPELL_TAG
		tr_moves CONFUSE_RAY, SUBSTITUTE, LICK, MEGA_DRAIN
	tr_mon 56, GOLBAT @ POISON_BARB
		tr_moves SUPERSONIC, TOXIC, WING_ATTACK, LEECH_LIFE
	tr_mon 55, HAUNTER @ SPELL_TAG
		tr_moves CONFUSE_RAY, LICK, HYPNOSIS, DREAM_EATER
	tr_mon 58, ARBOK @ POISON_BARB
		tr_moves WRAP, GLARE, SCREECH, ACID
	tr_mon 60, GENGAR @ LEFTOVERS
		tr_moves CONFUSE_RAY, PSYCHIC_M, HYPNOSIS, DREAM_EATER
	end_trainer



SECTION "StevenGroup", ROMX
StevenGroup:

	def_trainer_class STEVEN
	def_trainer 1, "Steven"
	tr_mon 61, SKARMORY @ LEFTOVERS, MALE
		tr_extra STURDY
		tr_evs 252 HP, 164 Def
		tr_moves SPIKES, SCREECH, DRILL_PECK, STEEL_WING
	tr_mon 60, FORRETRESS @ ROCKY_HELMET, MALE
		tr_extra STURDY
		tr_evs 252 HP, 164 Atk
		tr_moves EARTHQUAKE, GYRO_BALL, EXPLOSION, SPIKES
if DEF(FAITHFUL)
	tr_mon 58, MAGNEZONE @ WISE_GLASSES
		tr_extra STURDY
		tr_evs 252 HP, 164 SAt
		tr_moves THUNDERBOLT, FLASH_CANNON, TRI_ATTACK, EXPLOSION
else
	tr_mon 58, BLASTOISE @ WISE_GLASSES, MALE
		tr_extra TORRENT
		tr_evs 252 HP, 164 SAt
		tr_moves SURF, ICE_BEAM, FLASH_CANNON, AURA_SPHERE
endc
	tr_mon 58, SANDSLASH @ NEVERMELTICE, MALE | ALOLAN_FORM
		tr_extra SNOW_CLOAK
		tr_evs 252 atk, 164 Spe
		tr_moves IRON_HEAD, ICICLE_CRASH, EARTHQUAKE, RAPID_SPIN
	tr_mon 58, AERODACTYL @ KINGS_ROCK, MALE
		tr_extra UNNERVE
		tr_evs 252 Spe, 164 Atk
		tr_moves ROCK_SLIDE, CRUNCH, AERIAL_ACE, IRON_HEAD
	tr_mon 62, STEELIX @ MUSCLE_BAND, MALE
		tr_extra SAND_FORCE
		tr_evs 252 HP, 164 Atk
		tr_moves EARTHQUAKE, STONE_EDGE, IRON_HEAD, SANDSTORM
	end_trainer

	def_trainer 2, "Steven"
	tr_mon 78, SKARMORY @ ROCKY_HELMET, MALE
		tr_extra STURDY, DEF_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves SPIKES, ROOST, STEEL_WING, DRILL_PECK
if DEF(FAITHFUL)
	tr_mon 77, FORRETRESS @ LEFTOVERS, MALE
		tr_extra STURDY, DEF_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves EARTHQUAKE, GYRO_BALL, BUG_BITE, TOXIC_SPIKES
else
	tr_mon 76, RHYPERIOR @ LEFTOVERS, MALE
		tr_extra SOLID_ROCK, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 Atk
		tr_moves EARTHQUAKE, STONE_EDGE, MEGAHORN, IRON_HEAD
endc
	tr_mon 76, SANDSLASH @ FOCUS_SASH, MALE | ALOLAN_FORM
		tr_extra SLUSH_RUSH, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves IRON_HEAD, ICICLE_CRASH, EARTHQUAKE, HAIL
	tr_mon 76, AERODACTYL @ CHOICE_BAND, MALE
		tr_extra ROCK_HEAD, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves ROCK_SLIDE, BRAVE_BIRD, EARTHQUAKE, IRON_HEAD
	tr_mon 80, STEELIX @ LIFE_ORB, MALE
		tr_extra SHEER_FORCE, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves BULLDOZE, ROCK_SLIDE, IRON_HEAD, CRUNCH
	end_trainer


SECTION "CynthiaGroup", ROMX
CynthiaGroup:

	def_trainer_class CYNTHIA
	def_trainer 1, "Cynthia"
	tr_mon 60, TOGEKISS @ WISE_GLASSES, FEMALE
		tr_extra SERENE_GRACE
		tr_evs 252 HP, 164 SAt
		tr_moves AIR_SLASH, AURA_SPHERE, ROOST, NASTY_PLOT
	tr_mon 58, LEAFEON @ MIRACLE_SEED, FEMALE
		tr_extra LEAF_GUARD
		tr_evs 252 Spe, 164 Atk
		tr_moves SWORDS_DANCE, SEED_BOMB, FACADE, IRON_TAIL
	tr_mon 58, ELECTIVIRE @ MUSCLE_BAND, FEMALE
		tr_extra MOTOR_DRIVE
		tr_evs 252 Spe, 164 Atk
		tr_moves CROSS_CHOP, THUNDERPUNCH, FIRE_PUNCH, ICE_PUNCH
	tr_mon 58, YANMEGA @ WISE_GLASSES, FEMALE
		tr_extra SPEED_BOOST
		tr_evs 252 SAt, 164 Spe
if DEF(FAITHFUL)
		tr_moves PROTECT, BUG_BUZZ, AIR_SLASH, ANCIENTPOWER
else
		tr_moves PROTECT, BUG_BUZZ, DRAGON_PULSE, ANCIENTPOWER
endc
	tr_mon 62, URSALUNA @ LEFTOVERS, FEMALE
		tr_extra GUTS
		tr_evs 252 Atk, 164 HP
		tr_moves EARTHQUAKE, SHADOW_CLAW, PLAY_ROUGH, FACADE
	tr_mon 61, GLISCOR @ KINGS_ROCK, FEMALE
		tr_extra HYPER_CUTTER
		tr_evs 252 HP, 164 Atk
		tr_moves SWORDS_DANCE, NIGHT_SLASH, X_SCISSOR, EARTHQUAKE
	end_trainer

	def_trainer 2, "Cynthia"
	tr_mon 77, TOGEKISS @ LEFTOVERS, FEMALE
		tr_extra SERENE_GRACE, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves AIR_SLASH, MOONBLAST, ROOST, THUNDER_WAVE
	tr_mon 76, LEAFEON @ LIFE_ORB, FEMALE
		tr_extra LEAF_GUARD, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves SWORDS_DANCE, SEED_BOMB, DOUBLE_EDGE, IRON_TAIL
	tr_mon 76, ELECTIVIRE @ ASSAULT_VEST, FEMALE
		tr_extra MOTOR_DRIVE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 SDf, 252 Spe
		tr_moves CLOSE_COMBAT, THUNDERPUNCH, FIRE_PUNCH, ICE_PUNCH
	tr_mon 76, YANMEGA @ CHOICE_SPECS, FEMALE
		tr_extra TINTED_LENS, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves BUG_BUZZ, AIR_SLASH, DRAGON_PULSE, SHADOW_BALL
	tr_mon 80, KINGDRA @ SCOPE_LENS, FEMALE
		tr_extra SNIPER, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves FOCUS_ENERGY, DRAGON_PULSE, SURF, FLAMETHROWER
	tr_mon 78, GLISCOR @ TOXIC_ORB, FEMALE
		tr_extra POISON_HEAL, SPE_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 Spe
		tr_moves SWORDS_DANCE, EARTHQUAKE, FLY, ROOST
	end_trainer

INCLUDE "data/trainers/psychic_inver.asm"


SECTION "CherylGroup", ROMX
CherylGroup:

	def_trainer_class CHERYL
	def_trainer 1, "Cheryl"
	tr_mon LEVEL_FROM_BADGES + 8, CHANSEY
		tr_evs 136 HP ; maybe 252 since these are "stat trainers"?
	tr_mon LEVEL_FROM_BADGES + 7, NIDORINA
		tr_evs 136 HP
	tr_mon LEVEL_FROM_BADGES + 4, CLEFABLE
		tr_evs 136 HP
	tr_mon LEVEL_FROM_BADGES + 6, AZUMARILL
		tr_evs 136 HP
	tr_mon LEVEL_FROM_BADGES + 5, WOBBUFFET
		tr_evs 136 HP
	end_trainer

	def_trainer 2, "Cheryl"
	tr_mon 60, BLISSEY @ LEFTOVERS, FEMALE
		tr_extra SERENE_GRACE, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 36 Def
		tr_moves SEISMIC_TOSS, FRESH_SNACK, HEAL_BELL, TOXIC
	tr_mon 59, NIDOQUEEN @ SOFT_SAND, FEMALE
		tr_extra POISON_POINT, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 36 Atk
		tr_moves BODY_SLAM, EARTHQUAKE, POISON_JAB, ROCK_SLIDE
	tr_mon 56, CLEFABLE @ LIGHT_CLAY, FEMALE
		tr_extra CUTE_CHARM, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 36 Def
		tr_moves MOONBLAST, HEALINGLIGHT, REFLECT, LIGHT_SCREEN
	tr_mon 56, WIGGLYTUFF @ THROAT_SPRAY, FEMALE
		tr_extra CUTE_CHARM, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 36 SAt
		tr_moves SING, DISARM_VOICE, HYPER_VOICE, DISABLE
	tr_mon 58, AZUMARILL @ LEFTOVERS, FEMALE
		tr_extra SAP_SIPPER, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 36 SDf
		tr_moves SCALD, KNOCK_OFF, RAIN_DANCE, SCARY_FACE
	tr_mon 57, WOBBUFFET @ FOCUS_SASH, FEMALE
		tr_extra SHADOW_TAG, SPE_UP_ATK_DOWN
		tr_evs 252 HP, 36 Spe
		tr_moves COUNTER, MIRROR_COAT, RECOVER, DESTINY_BOND
	end_trainer

	def_trainer 3, "Cheryl"
	tr_mon 75, BLISSEY @ FOCUS_BAND, FEMALE
		tr_extra SERENE_GRACE, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves SEISMIC_TOSS, FRESH_SNACK, HEAL_BELL, TOXIC
	tr_mon 74, NIDOQUEEN @ LIFE_ORB, FEMALE
		tr_extra SHEER_FORCE, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAtk
		tr_moves EARTH_POWER, SLUDGE_BOMB, ICE_BEAM, THUNDERBOLT
	tr_mon 71, CLEFABLE @ FLAME_ORB, FEMALE
		tr_extra MAGIC_GUARD, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 252 Def, 4 SDf
		tr_moves MOONBLAST, SUBSTITUTE, FLAMETHROWER, TRICK
	tr_mon 71, WIGGLYTUFF @ THROAT_SPRAY, FEMALE
		tr_extra COMPETITIVE, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 252 SAt, 4 Def
		tr_moves HYPER_VOICE, MOONBLAST, KNOCK_OFF, ICY_WIND
	tr_mon 73, AZUMARILL @ SITRUS_BERRY, FEMALE
		tr_extra HUGE_POWER, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves BELLY_DRUM, PLAY_ROUGH, WATERFALL, AQUA_JET
	tr_mon 72, WOBBUFFET @ FOCUS_SASH, FEMALE
		tr_extra SHADOW_TAG, SPE_UP_ATK_DOWN
		tr_evs 252 HP, 252 Spe
		tr_moves COUNTER, MIRROR_COAT, RECOVER, DESTINY_BOND
	end_trainer


SECTION "RileyGroup", ROMX
RileyGroup:

	def_trainer_class RILEY
	def_trainer 1, "Riley"
	tr_mon 58, MACHAMP @ PUNCHINGLOVE, MALE
		tr_extra NO_GUARD, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 36 HP
		tr_moves DYNAMICPUNCH, KNOCK_OFF, STONE_EDGE, MACH_PUNCH
	tr_mon 57, DRAGONITE @ SITRUS_BERRY, MALE
		tr_extra INNER_FOCUS, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 36 Spe
		tr_moves DRAGON_CLAW, AERIAL_ACE, WATERFALL, IRON_TAIL
	tr_mon 56, RHYPERIOR @ LOADED_DICE, MALE
		tr_extra RECKLESS, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 36 HP
		tr_moves ROCK_BLAST, DOUBLE_EDGE, BULLDOZE, IRON_TAIL
	tr_mon 55, NIDOKING @ SOFT_SAND, MALE
		tr_extra POISON_POINT, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 36 Spe
		tr_moves EARTHQUAKE, POISON_JAB, MEGAHORN, TOXIC_SPIKES
	tr_mon 56, ELECTIVIRE @ LIGHT_CLAY, MALE
		tr_extra MOTOR_DRIVE, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 36 Spe
		tr_moves THUNDERPUNCH, CROSS_CHOP, BULLDOZE, LIGHT_SCREEN
	tr_mon 55, MAMOSWINE @ ASSAULT_VEST, MALE
		tr_extra OBLIVIOUS, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 36 Spe
		tr_moves ICICLE_CRASH, ROCK_SLIDE, BULLDOZE, ICE_SHARD
	end_trainer

	def_trainer 2, "Riley"
	tr_mon 75, MACHAMP @ FLAME_ORB, MALE
		tr_extra GUTS, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 252 HP, 4 Def
		tr_moves CLOSE_COMBAT, STONE_EDGE, FACADE, MACH_PUNCH
	tr_mon 74, DRAGONITE @ CHOICE_BAND, MALE
		tr_extra INNER_FOCUS, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 252 Spe, 4 Def
		tr_moves OUTRAGE, EARTHQUAKE, STONE_EDGE, EXTREMESPEED
	tr_mon 73, RHYPERIOR @ ASSAULT_VEST, MALE
		tr_extra SOLID_ROCK, SDEF_UP_SATK_DOWN
		tr_evs 252 Atk, 252 SDf, 4 HP
		tr_moves IRON_HEAD, STONE_EDGE, EARTHQUAKE, CLOSE_COMBAT
	tr_mon 72, NIDOKING @ LIFE_ORB, MALE
		tr_extra SHEER_FORCE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 252 Spe, 4 HP
		tr_moves FIRE_PUNCH, ROCK_SLIDE, POISON_JAB, THUNDERPUNCH
	tr_mon 73, ELECTIVIRE @ CHOICE_SCARF, MALE
		tr_extra MOTOR_DRIVE, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 252 Spe, 4 HP
		tr_moves WILD_CHARGE, CLOSE_COMBAT, ICE_PUNCH, EARTHQUAKE
	tr_mon 72, MAMOSWINE @ LOADED_DICE, MALE
		tr_extra THICK_FAT, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 252 Spe, 4 HP
		tr_moves ICICLE_SPEAR, ROCK_BLAST, EARTHQUAKE, ICE_SHARD
	end_trainer


SECTION "BuckGroup", ROMX
BuckGroup:

	def_trainer_class BUCK
	def_trainer 1, "Buck"
	tr_mon 65, UMBREON @ LEFTOVERS, MALE
if DEF(FAITHFUL)
		tr_extra SYNCHRONIZE, DEF_UP_SATK_DOWN
else
		tr_extra MAGIC_GUARD, DEF_UP_SATK_DOWN
endc
		tr_evs 252 Def, 36 HP
		tr_moves TOXIC, HEALINGLIGHT, CURSE, SUCKER_PUNCH
	tr_mon 64, GOLEM @ ASSAULT_VEST, MALE | ALOLAN_FORM
		tr_extra MAGNET_PULL, DEF_UP_SPE_DOWN
		tr_evs 252 Def, 36 SDf
		tr_moves THUNDERPUNCH, ROCK_SLIDE, FIRE_PUNCH, GYRO_BALL
	tr_mon 62, POLIWRATH @ DAMP_ROCK, MALE
		tr_extra SWIFT_SWIM, SPE_UP_SATK_DOWN
		tr_evs 252 Def, 36 Atk
if DEF(FAITHFUL)
		tr_moves RAIN_DANCE, WATERFALL, CROSS_CHOP, ICE_PUNCH
else
		tr_moves RAIN_DANCE, WATERFALL, BRICK_BREAK, ICE_PUNCH
endc
	tr_mon 63, FORRETRESS @ ROCKY_HELMET, MALE
		tr_extra STURDY, SDEF_UP_SATK_DOWN
		tr_evs 252 Def, 36 SDf
		tr_moves GYRO_BALL, SPIKES, LIGHT_SCREEN, VOLT_SWITCH
	tr_mon 62, SKARMORY @ RED_CARD, MALE
		tr_extra STURDY, SDEF_UP_SATK_DOWN
		tr_evs 252 Def, 36 HP
		tr_moves SPIKES, DRILL_PECK, ROAR, ROOST
	tr_mon 63, STEELIX @ BLUNDRPOLICY, MALE
		tr_extra STURDY, SPE_UP_SATK_DOWN
		tr_evs 252 Def, 36 Spe
		tr_moves IRON_TAIL, BULLDOZE, STONE_EDGE, CRUNCH
	end_trainer

	def_trainer 2, "Buck"
	tr_mon 75, GOLEM @ CHOICE_BAND, MALE | ALOLAN_FORM
		tr_extra GALVANIZE, DEF_UP_SATK_DOWN
		tr_evs 252 Def, 252 Atk, 4 HP
		tr_moves EXPLOSION, RETURN, STONE_EDGE, EARTHQUAKE
	tr_mon 72, POLIWRATH @ SITRUS_BERRY, MALE
		tr_extra SWIFT_SWIM, SPE_UP_SATK_DOWN
		tr_evs 252 Def, 156 Atk, 100 Spe
		tr_moves RAIN_DANCE, WATERFALL, CLOSE_COMBAT, AQUA_JET
	tr_mon 73, FORRETRESS @ LIGHT_CLAY, MALE
		tr_extra STURDY, SDEF_UP_SATK_DOWN
		tr_evs 252 Def, 156 HP, 100 SDf
		tr_moves GYRO_BALL, SPIKES, LIGHT_SCREEN, VOLT_SWITCH
	tr_mon 72, SKARMORY @ RED_CARD, MALE
		tr_extra STURDY, SDEF_UP_SATK_DOWN
		tr_evs 252 Def, 252 HP, 4 SDf
		tr_moves TOXIC, DRILL_PECK, ROAR, ROOST
	tr_mon 73, STEELIX @ WEAK_POLICY, MALE
		tr_extra STURDY, SDEF_UP_SATK_DOWN
		tr_evs 252 Def, 252 SDf, 4 HP
		tr_moves IRON_HEAD, EARTHQUAKE, ROCK_SLIDE, CURSE
	tr_mon 74, CLOYSTER @ WHITE_HERB, MALE
		tr_extra SHELL_ARMOR, SPE_UP_ATK_DOWN
		tr_evs 252 Def, 252 SAtk, 4 Spe
		tr_moves SHELL_SMASH, ICE_BEAM, HYDRO_PUMP, HP_GRASS
	end_trainer


SECTION "MarleyGroup", ROMX
MarleyGroup:

	def_trainer_class MARLEY
	def_trainer 1, "Marley"
	tr_mon LEVEL_FROM_BADGES + 8, ARCANINE
		tr_evs 240 Spe ; maybe 252 since these are "stat trainers"?
	tr_mon LEVEL_FROM_BADGES + 6, RAICHU
		tr_evs 240 Spe
	tr_mon LEVEL_FROM_BADGES + 5, CROBAT
		tr_evs 240 Spe
	tr_mon LEVEL_FROM_BADGES + 5, ELECTRODE
		tr_evs 240 Spe
	tr_mon LEVEL_FROM_BADGES + 7, WEAVILE
		tr_evs 240 Spe
	end_trainer

	def_trainer 2, "Marley"
	tr_mon 60, ARCANINE @ EJECT_BUTTON, FEMALE
		tr_extra INTIMIDATE, SPE_UP_SATK_DOWN
		tr_evs 252 Spe, 36 Atk
		tr_moves FLAME_CHARGE, CRUNCH, EXTREMESPEED, WILL_O_WISP
	tr_mon 59, PIDGEOT @ SILK_SCARF, FEMALE
		tr_extra KEEN_EYE, SPE_UP_SATK_DOWN
		tr_evs 252 Spe, 36 Atk
		tr_moves DRILL_PECK, STEEL_WING, U_TURN, EXTREMESPEED
	tr_mon 58, RAICHU @ FOCUS_SASH, FEMALE
		tr_extra STATIC, SPE_UP_SDEF_DOWN
		tr_evs 252 Spe, 36 SAt
		tr_moves THUNDERBOLT, VOLT_SWITCH, KNOCK_OFF, EXTREMESPEED
	tr_mon 56, CROBAT @ BLACK_SLUDGE, FEMALE
		tr_extra INNER_FOCUS, SPE_UP_SATK_DOWN
		tr_evs 252 Spe, 36 HP
		tr_moves LEECH_LIFE, SLUDGE_BOMB, U_TURN, AIR_SLASH
	tr_mon 56, ELECTRODE @ CHOICE_SPECS, FEMALE
		tr_extra STATIC, SATK_UP_ATK_DOWN
		tr_evs 252 Spe, 36 SAt
		tr_moves THUNDERBOLT, VOLT_SWITCH, BUG_BUZZ, HP_GRASS
	tr_mon 58, AERODACTYL @ HARD_STONE, FEMALE
		tr_extra ROCK_HEAD, ATK_UP_SATK_DOWN
		tr_evs 252 Spe, 36 Atk
		tr_moves BRAVE_BIRD, ROCK_SLIDE, HONE_CLAWS, STEEL_WING
	end_trainer

	def_trainer 3, "Marley"
	tr_mon 75, ARCANINE @ EJECT_PACK, FEMALE
		tr_extra INTIMIDATE, SPE_UP_SATK_DOWN
		tr_evs 252 Spe, 252 Atk, 4 HP
		tr_moves FLARE_BLITZ, CLOSE_COMBAT, WILD_CHARGE, DRAGON_DANCE
	tr_mon 74, PIDGEOT @ PETAYA_BERRY, FEMALE
		tr_extra NO_GUARD, SPE_UP_ATK_DOWN
		tr_evs 252 Spe, 252 SAt, 4 HP
		tr_moves HURRICANE, FOCUS_BLAST, HYPER_BEAM, ENDURE
	tr_mon 73, RAICHU @ CHOICE_SPECS, FEMALE
		tr_extra LIGHTNING_ROD, SPE_UP_ATK_DOWN
		tr_evs 252 Spe, 252 SAt, 4 HP
		tr_moves THUNDERBOLT, VOLT_SWITCH, FOCUS_BLAST, HP_ICE
	tr_mon 71, CROBAT @ BLACK_SLUDGE, FEMALE
		tr_extra INNER_FOCUS, SPE_UP_SATK_DOWN
		tr_evs 252 Spe, 252 HP, 4 Def
		tr_moves SUPER_FANG, TOXIC, U_TURN, ROOST
	tr_mon 71, ELECTRODE @ LIGHT_CLAY, FEMALE
		tr_extra AFTERMATH, DEF_UP_ATK_DOWN
		tr_evs 252 Spe, 252 HP, 4 Def
		tr_moves THUNDERBOLT, EXPLOSION, REFLECT, LIGHT_SCREEN
	tr_mon 73, AERODACTYL @ LIFE_ORB, FEMALE
		tr_extra TOUGH_CLAWS, ATK_UP_SATK_DOWN
		tr_evs 252 Spe, 252 Atk, 4 HP
		tr_moves BRAVE_BIRD, STONE_EDGE, EARTHQUAKE, IRON_HEAD
	end_trainer


SECTION "MiraGroup", ROMX
MiraGroup:

	def_trainer_class MIRA
	def_trainer 1, "Mira"
	tr_mon 58, TOGEKISS @ LEFTOVERS, FEMALE
		tr_extra SUPER_LUCK, SATK_UP_ATK_DOWN
		tr_evs 252 SAt, 36 HP
		tr_moves DAZZLINGLEAM, AURA_SPHERE, AIR_SLASH, FRESH_SNACK
	tr_mon 57, ALAKAZAM @ RED_CARD, FEMALE
		tr_extra TRACE, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 36 Spe
		tr_moves FUTURE_SIGHT, SUBSTITUTE, CALM_MIND, BATON_PASS
	tr_mon 56, MAGMORTAR @ BINDING_BAND, FEMALE
		tr_extra FLAME_BODY, SATK_UP_ATK_DOWN
		tr_evs 252 SAt, 36 HP
		tr_moves FLAME_CHARGE, FIRE_SPIN, FLASH_CANNON, CONFUSE_RAY
	tr_mon 55, VILEPLUME @ PERSIM_BERRY, FEMALE
		tr_extra EFFECT_SPORE, DEF_UP_ATK_DOWN
		tr_evs 252 SAt, 36 HP
		tr_moves PETAL_DANCE, STUN_SPORE, HEALINGLIGHT, SLUDGE_BOMB
	tr_mon 56, MAGNEZONE @ MAGNET, FEMALE
		tr_extra MAGNET_PULL, SATK_UP_ATK_DOWN
		tr_evs 252 SAt, 36 HP
		tr_moves THUNDERBOLT, FLASH_CANNON, VOLT_SWITCH, HP_FIRE
	tr_mon 55, PORYGON_Z @ ROOM_SERVICE, FEMALE
		tr_extra DOWNLOAD, SATK_UP_SPE_DOWN
		tr_evs 252 SAt, 36 HP
		tr_moves TRI_ATTACK, TRICK_ROOM, AURORA_BEAM, NASTY_PLOT
	end_trainer

	def_trainer 2, "Mira"
	tr_mon 75, ALAKAZAM @ LIFE_ORB, FEMALE
		tr_extra MAGIC_GUARD, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 252 Spe, 4 HP
		tr_moves PSYCHIC_M, SHADOW_BALL, CALM_MIND, BATON_PASS
	tr_mon 74, GENGAR @ FOCUS_SASH, FEMALE
		tr_extra SHADOW_TAG, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 252 Spe, 4 HP
		tr_moves SHADOW_BALL, SLUDGE_BOMB, DESTINY_BOND, NASTY_PLOT
	tr_mon 71, VILEPLUME @ BIG_ROOT, FEMALE
		tr_extra CHLOROPHYLL, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 252 Spe, 4 HP
		tr_moves GIGA_DRAIN, EARTH_POWER, SLUDGE_BOMB, SUNNY_DAY
	tr_mon 73, MAGMORTAR @ BLUNDRPOLICY, FEMALE
		tr_extra FLAME_BODY, SATK_UP_ATK_DOWN
		tr_evs 252 SAt, 252 HP, 4 Spe
		tr_moves FIRE_BLAST, SUNNY_DAY, FOCUS_BLAST, WILL_O_WISP
	tr_mon 71, PORYGON_Z @ CHOICE_SCARF, FEMALE
		tr_extra ADAPTABILITY, SATK_UP_ATK_DOWN
		tr_evs 252 SAt, 252 Spe, 4 HP
		tr_moves HYPER_BEAM, TRI_ATTACK, ICE_BEAM, THUNDERBOLT
	tr_mon 73, MAGNEZONE @ WEAK_POLICY, FEMALE
if DEF(FAITHFUL)
		tr_extra STURDY, SATK_UP_ATK_DOWN
else
		tr_extra LEVITATE, SATK_UP_ATK_DOWN
endc
		tr_evs 252 SAt, 252 HP, 4 Def
		tr_moves THUNDERBOLT, FLASH_CANNON, AGILITY, HP_FIRE
	end_trainer


SECTION "AnabelGroup", ROMX
AnabelGroup:

	def_trainer_class ANABEL
	def_trainer 1, "Anabel"
	tr_mon 30, ESPEON
		tr_evs 136 SDf
	tr_mon 28, SNORLAX
		tr_evs 136 SDf
	tr_mon 29, SLOWKING
		tr_evs 136 SDf
	tr_mon 27, BELLOSSOM
		tr_evs 136 SDf
	tr_mon 28, POLITOED
		tr_evs 136 SDf
	tr_mon 29, ALAKAZAM
		tr_evs 136 SDf
	end_trainer

	def_trainer 2, "Anabel"
	tr_mon 75, SLOWKING @ ROOM_SERVICE, FEMALE
		tr_extra OBLIVIOUS, DEF_UP_SPE_DOWN
		tr_evs 252 SDf, 252 HP, 4 SAt
		tr_moves SCALD, PSYCHIC_M, NASTY_PLOT, TRICK_ROOM
	tr_mon 74, SNORLAX @ LEFTOVERS, FEMALE
		tr_extra IMMUNITY, DEF_UP_SATK_DOWN
		tr_evs 252 SDf, 252 HP, 4 Def
		tr_moves GIGA_IMPACT, REST, SLEEP_TALK, CRUNCH
	tr_mon 73, BLASTOISE @ WHITE_HERB, FEMALE
		tr_extra MEGA_LAUNCHER, SATK_UP_ATK_DOWN
		tr_evs 252 SDf, 252 Spe, 4 SAt
		tr_moves WATER_PULSE, DARK_PULSE, FLASH_CANNON, SHELL_SMASH
	tr_mon 71, BELLOSSOM @ POWER_HERB, FEMALE
		tr_extra CHLOROPHYLL, DEF_UP_ATK_DOWN
		tr_evs 252 SDf, 252 HP, 4 SAt
		tr_moves SOLAR_BEAM, MOONBLAST, HEALINGLIGHT, EARTH_POWER
	tr_mon 72, POLITOED @ THROAT_SPRAY, FEMALE
		tr_extra DRIZZLE, DEF_UP_ATK_DOWN
		tr_evs 252 SDf, 252 HP, 4 Def
		tr_moves SCALD, GIGA_DRAIN, HYPER_VOICE, PERISH_SONG
	tr_mon 73, MR__MIME @ EVIOLITE, FEMALE
		tr_extra FILTER, DEF_UP_ATK_DOWN
		tr_evs 252 SDf, 252 HP, 4 Def
		tr_moves ICY_WIND, DAZZLINGLEAM, REFLECT, LIGHT_SCREEN
	end_trainer


SECTION "DarachGroup", ROMX
DarachGroup:

	def_trainer_class DARACH
	def_trainer 1, "Darach"
	tr_mon 58, NIDOQUEEN
	tr_mon 56, HERACROSS
if DEF(FAITHFUL)
	tr_mon 57, MACHAMP
	tr_mon 56, SKARMORY
else
	tr_mon 57, BLASTOISE
	tr_mon 56, FARFETCH_D
endc
	tr_mon 58, MISMAGIUS
	tr_mon 60, HOUNDOOM
	end_trainer


SECTION "CaitlinGroup", ROMX
CaitlinGroup:

	def_trainer_class CAITLIN
	def_trainer 1, "Caitlin"
	tr_mon 58, ESPEON
	tr_mon 56, XATU
	tr_mon 57, STARMIE
	tr_mon 56, JYNX
	tr_mon 58, ALAKAZAM
	tr_mon 60, HYPNO
	end_trainer


SECTION "CandelaGroup", ROMX
CandelaGroup:

	def_trainer_class CANDELA
	def_trainer 1, "Candela"
	tr_mon 63, FLAREON, FEMALE
if DEF(FAITHFUL)
		tr_extra FLASH_FIRE
else
		tr_extra DROUGHT
endc
		tr_evs 252 Spe, 132 Atk
		tr_moves FLARE_BLITZ, DOUBLE_EDGE, QUICK_ATTACK, DOUBLE_KICK
	tr_mon 62, MAGMAR, FEMALE
		tr_extra FLAME_BODY
		tr_evs 252 Spe, 132 SAt
		tr_moves FIRE_BLAST, FOCUS_BLAST, PSYCHIC, HP_ICE
	tr_mon 63, CHARIZARD, FEMALE
		tr_extra SOLAR_POWER
		tr_evs 252 Spe, 132 SAt
		tr_moves FIRE_BLAST, AIR_SLASH, DRAGON_PULSE, FOCUS_BLAST
	tr_mon 61, DRAGONITE, FEMALE
		tr_extra INNER_FOCUS
		tr_evs 132 Atk, 252 Spe
		tr_moves DRAGON_CLAW, FIRE_PUNCH, EARTHQUAKE, WING_ATTACK
	tr_mon 62, ARCANINE, FEMALE
		tr_extra INTIMIDATE
		tr_evs 132 Atk, 252 Spe
		tr_moves FLARE_BLITZ, OUTRAGE, WILD_CHARGE, EXTREMESPEED
	tr_mon 65, MOLTRES @ CHARCOAL, FEMALE
if DEF(FAITHFUL)
		tr_extra PRESSURE
else
		tr_extra DROUGHT
endc
		tr_evs 252 SAt, 132 Spe
		tr_moves FIRE_BLAST, AIR_SLASH, SOLAR_BEAM, SUNNY_DAY
	end_trainer


SECTION "BlancheGroup", ROMX
BlancheGroup:

	def_trainer_class BLANCHE
	def_trainer 1, "Blanche"
	tr_mon 63, VAPOREON, MALE
if DEF(FAITHFUL)
		tr_extra WATER_ABSORB
else
		tr_extra DRIZZLE
endc
		tr_evs 252 HP, 132 Def
		tr_moves SURF, ICE_BEAM, CALM_MIND, RECOVER
	tr_mon 62, LAPRAS, MALE
		tr_extra HYDRATION
		tr_evs 252 HP, 132 SAt
		tr_moves SURF, ICE_BEAM, RAIN_DANCE, REST
	tr_mon 63, BLASTOISE, MALE
		tr_extra RAIN_DISH
		tr_evs 252 HP, 132 Def
		tr_moves RAIN_DANCE, PROTECT, SURF, DEFENSE_CURL
	tr_mon 61, JYNX, FEMALE
		tr_extra DRY_SKIN
		tr_evs 252 Spe, 132 SAt
		tr_moves NASTY_PLOT, PROTECT, ICE_BEAM, PSYCHIC_M
	tr_mon 62, STARMIE
		tr_extra NATURAL_CURE
		tr_evs 252 Spe, 132 SAt
		tr_moves RECOVER, SURF, THUNDER_WAVE, PSYCHIC_M
	tr_mon 65, ARTICUNO @ NEVERMELTICE, FEMALE
if DEF(FAITHFUL)
		tr_extra PRESSURE
else
		tr_extra SNOW_WARNING
endc
		tr_evs 252 Spe, 132 HP
		tr_moves ICE_BEAM, AIR_SLASH, ROOST, REFLECT
	end_trainer


SECTION "SparkGroup", ROMX
SparkGroup:

	def_trainer_class SPARK_T
	def_trainer 1, "Spark"
	tr_mon 63, JOLTEON, MALE
if DEF(FAITHFUL)
		tr_extra VOLT_ABSORB
else
		tr_extra STATIC
endc
		tr_evs 252 SAt, 132 Spe
		tr_moves HP_ICE, THUNDERBOLT, SHADOW_BALL, DOUBLE_TEAM
	tr_mon 62, ELECTABUZZ, MALE
		tr_extra STATIC
		tr_evs 252 Atk, 132 Spe
		tr_moves THUNDERPUNCH, CROSS_CHOP, IRON_TAIL, BULK_UP
	tr_mon 63, VENUSAUR, MALE
		tr_extra CHLOROPHYLL
		tr_evs 252 SAt, 132 Spe
		tr_moves SUNNY_DAY, GROWTH, GIGA_DRAIN, HP_FIRE
	tr_mon 61, SNORLAX, MALE
		tr_extra THICK_FAT
		tr_evs 252 Def, 132 HP
		tr_moves BODY_SLAM, FIRE_PUNCH, CURSE, REST
	tr_mon 64, PIKACHU @ LIGHT_BALL, MALE | PIKACHU_SPARK_FORM
		tr_extra STATIC
		tr_evs 252 Spe, 132 SAt
		tr_moves THUNDER_WAVE, THUNDERBOLT, SURF, NASTY_PLOT
	tr_mon 65, ZAPDOS @ MAGNET, MALE
if DEF(FAITHFUL)
		tr_extra PRESSURE
else
		tr_extra DRIZZLE
endc
		tr_evs 252 Spe, 132 SAt
		tr_moves THUNDER, HURRICANE, RAIN_DANCE, ROOST
	end_trainer


SECTION "FlanneryGroup", ROMX
FlanneryGroup:

	def_trainer_class FLANNERY
	def_trainer 1, "Flannery"
	tr_mon 64, MAGCARGO, FEMALE
		tr_extra FLAME_BODY
		tr_evs 252 SAt, 172 Spe
		tr_moves EARTH_POWER, FLAMETHROWER, RECOVER, SHELL_SMASH
	tr_mon 63, ARCANINE, FEMALE
		tr_extra INTIMIDATE
		tr_evs 252 Atk, 172 Spe
		tr_moves FLARE_BLITZ, OUTRAGE, CRUNCH, EXTREMESPEED
	tr_mon 63, HOUNDOOM, FEMALE
		tr_extra EARLY_BIRD
		tr_evs 172 SAt, 252 Spe
		tr_moves FLAMETHROWER, DARK_PULSE, SUCKER_PUNCH, DESTINY_BOND
	tr_mon 63, RAPIDASH, FEMALE
		tr_extra FLASH_FIRE
		tr_evs 252 Atk, 172 Spe
		tr_moves FLARE_BLITZ, PLAY_ROUGH, EXTREMESPEED, MEGAHORN
	tr_mon 61, NINETALES, FEMALE
		tr_extra FLASH_FIRE
		tr_evs 172 SAt, 252 Spe
		tr_moves FIRE_BLAST, HEX, ENERGY_BALL, WILL_O_WISP
	tr_mon 66, MAGMORTAR, FEMALE
		tr_extra FLAME_BODY
		tr_evs 172 HP, 252 Spe
		tr_moves FLAMETHROWER, FOCUS_BLAST, THUNDERBOLT, PSYCHIC
	end_trainer

	def_trainer 2, "Flannery"
	tr_mon 74, MAGCARGO @ FOCUS_SASH, FEMALE
		tr_extra WEAK_ARMOR, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 SDf, 252 Spe
		tr_moves EARTH_POWER, FLAMETHROWER, ANCIENTPOWER, SHELL_SMASH
	tr_mon 73, ARCANINE @ CHOICE_BAND, FEMALE
		tr_extra INTIMIDATE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves FLARE_BLITZ, WILD_CHARGE, CLOSE_COMBAT, CRUNCH
	tr_mon 73, HOUNDOOM @ LEFTOVERS, FEMALE
		tr_extra SOLAR_POWER, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves FLAMETHROWER, DARK_PULSE, SOLAR_BEAM, SUNNY_DAY
	tr_mon 73, RAPIDASH @ LIFE_ORB, FEMALE
		tr_extra FLAME_BODY, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves FLARE_BLITZ, PLAY_ROUGH, WILD_CHARGE, MEGAHORN
	tr_mon 72, NINETALES @ HEAT_ROCK, FEMALE
		tr_extra DROUGHT, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 SDf, 252 Spe
		tr_moves FLAMETHROWER, SOLAR_BEAM, SHADOW_BALL, SUNNY_DAY
	tr_mon 75, MAGMORTAR @ ASSAULT_VEST, FEMALE
		tr_extra VITAL_SPIRIT, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 SDf, 252 Spe
		tr_moves FLAMETHROWER, FOCUS_BLAST, HP_ICE, THUNDERBOLT
	end_trainer


SECTION "MayleneGroup", ROMX
MayleneGroup:

	def_trainer_class MAYLENE
	def_trainer 1, "Maylene"
	tr_mon 59, HITMONTOP, MALE
		tr_extra TECHNICIAN
		tr_evs 140 Atk, 252 Spe
		tr_moves FEINT_ATTACK, DOUBLE_KICK, RAPID_SPIN, PURSUIT
	tr_mon 59, HITMONLEE, MALE
		tr_extra RECKLESS
		tr_evs 252 Atk, 140 Spe
		tr_moves HI_JUMP_KICK, DOUBLE_EDGE, BULK_UP, STONE_EDGE
	tr_mon 59, HITMONCHAN, MALE
		tr_extra IRON_FIST
		tr_evs 196 Atk, 196 Spe
		tr_moves DRAIN_PUNCH, ICE_PUNCH, FIRE_PUNCH, MACH_PUNCH
if DEF(FAITHFUL)
	tr_mon 62, HERACROSS, FEMALE
		tr_extra MOXIE
		tr_evs 140 Atk, 252 Spe
		tr_moves ENDURE, MEGAHORN, REVERSAL, NIGHT_SLASH
	tr_mon 62, PRIMEAPE, FEMALE
		tr_extra ANGER_POINT
		tr_evs 140 Atk, 252 Spe ; faithful, so no Gorilla Tactics
		tr_moves CLOSE_COMBAT, OUTRAGE, GUNK_SHOT, FEINT_ATTACK
else
	tr_mon 62, ELECTIVIRE, FEMALE
		tr_extra MOTOR_DRIVE
		tr_evs 140 Atk, 252 Spe
		tr_moves THUNDERPUNCH, CLOSE_COMBAT, FIRE_PUNCH, GIGA_IMPACT
	tr_mon 62, MAGMORTAR, FEMALE
		tr_extra FLAME_BODY
		tr_evs 252 SAt, 140 Spe
		tr_moves FLAMETHROWER, FOCUS_BLAST, FLASH_CANNON, HYPER_BEAM
endc
	tr_mon 63, MACHAMP, FEMALE
		tr_extra NO_GUARD
		tr_evs 140 HP, 252 Atk
		tr_moves DYNAMICPUNCH, BULK_UP, KNOCK_OFF, MACH_PUNCH
	end_trainer

	def_trainer 2, "Maylene"
	tr_mon 72, HITMONTOP @ LEFTOVERS, MALE
		tr_extra INTIMIDATE, DEF_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves TOXIC, REST, SLEEP_TALK, HI_JUMP_KICK
	tr_mon 72, HITMONLEE @ CHOICE_BAND, MALE
		tr_extra RECKLESS, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 SDf, 252 Spe
		tr_moves HI_JUMP_KICK, DOUBLE_EDGE, KNOCK_OFF, POISON_JAB
	tr_mon 72, HITMONCHAN @ PUNCHINGLOVE, MALE
		tr_extra IRON_FIST, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves DRAIN_PUNCH, MACH_PUNCH, ICE_PUNCH, FIRE_PUNCH
if DEF(FAITHFUL)
	tr_mon 73, HERACROSS @ FOCUS_SASH, FEMALE
		tr_extra MOXIE, SPE_UP_ATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves MEGAHORN, CLOSE_COMBAT, STONE_EDGE, KNOCK_OFF
	tr_mon 73, PRIMEAPE @ CHOICE_SCARF, FEMALE
		tr_extra DEFIANT, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves CLOSE_COMBAT, GUNK_SHOT, STONE_EDGE, U_TURN
else
	tr_mon 73, ELECTIVIRE @ CHOICE_SCARF, FEMALE
		tr_extra MOTOR_DRIVE, ATK_UP_SDEF_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves WILD_CHARGE, CLOSE_COMBAT, ICE_PUNCH, VOLT_SWITCH
	tr_mon 73, MAGMORTAR @ CHOICE_SPECS, FEMALE
		tr_extra FLAME_BODY, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves FIRE_BLAST, THUNDERBOLT, FOCUS_BLAST, HP_ICE
endc
	tr_mon 75, MACHAMP @ FLAME_ORB, FEMALE
		tr_extra GUTS, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 Atk
		tr_moves CLOSE_COMBAT, KNOCK_OFF, FACADE, MACH_PUNCH
	end_trainer


SECTION "MarlonGroup", ROMX
MarlonGroup:

	def_trainer_class MARLON
	def_trainer 1, "Marlon"
	tr_mon 27, QUAGSIRE, MALE
		tr_extra WATER_ABSORB
		tr_evs 200 SDf
		tr_moves RECOVER, RAIN_DANCE, SURF, BULLDOZE
	tr_mon 31, TENTACRUEL, MALE
		tr_extra LIQUID_OOZE
		tr_evs 200 Spe
		tr_moves BUBBLE_BEAM, POWER_WHIP, TOXIC, VENOSHOCK
	tr_mon 28, BLASTOISE, MALE
		tr_extra TORRENT
		tr_evs 200 HP
		tr_moves WATER_PULSE, PROTECT, RAIN_DANCE, RAPID_SPIN
	tr_mon 29, MANTINE, MALE
		tr_extra SWIFT_SWIM
		tr_evs 200 Def
		tr_moves WATER_PULSE, RAIN_DANCE, WING_ATTACK, AQUA_JET
	tr_mon 28, STARMIE
		tr_extra NATURAL_CURE
		tr_evs 200 SAt
		tr_moves PAIN_SPLIT, BUBBLE_BEAM, SWIFT, RAIN_DANCE
	end_trainer

	def_trainer 2, "Marlon"
	tr_mon 57, QUAGSIRE, MALE
		tr_extra WATER_ABSORB
		tr_evs 68 HP, 252 SDf
		tr_moves AQUA_TAIL, EARTHQUAKE, CURSE, RECOVER
	tr_mon 60, TENTACRUEL @ SITRUS_BERRY, MALE
		tr_extra LIQUID_OOZE
		tr_evs 68 SAt, 252 Spe
		tr_moves SCALD, SLUDGE_BOMB, ICE_BEAM, POWER_WHIP
	tr_mon 58, BLASTOISE, MALE
		tr_extra TORRENT
		tr_evs 252 HP, 68 SAt
		tr_moves SURF, FLASH_CANNON, ICE_BEAM, EARTHQUAKE
	tr_mon 59, MANTINE, MALE
		tr_extra WATER_ABSORB
		tr_evs 68 HP, 252 Def
		tr_moves SCALD, AIR_SLASH, ICE_BEAM, ROOST
	tr_mon 58, STARMIE
		tr_extra NATURAL_CURE
		tr_evs 252 SAt, 68 Spe
		tr_moves HYDRO_PUMP, ICE_BEAM, THUNDERBOLT, RECOVER
	tr_mon 57, CLOYSTER, MALE
		tr_extra SKILL_LINK
		tr_evs 252 Atk, 68 Spe
		tr_moves ICICLE_SPEAR, ROCK_BLAST, PIN_MISSILE, HYDRO_PUMP
	end_trainer

	def_trainer 3, "Marlon"
	tr_mon 72, CLOYSTER @ FOCUS_SASH, MALE
		tr_extra SKILL_LINK, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves ICICLE_SPEAR, ROCK_BLAST, SPIKES, EXPLOSION
	tr_mon 72, QUAGSIRE @ ROCKY_HELMET, MALE
		tr_extra UNAWARE, DEF_UP_SPE_DOWN
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves SCALD, ICE_BEAM, EARTHQUAKE, RECOVER
	tr_mon 75, TENTACRUEL @ BLACK_SLUDGE, MALE
		tr_extra LIQUID_OOZE, SPE_UP_SATK_DOWN
		tr_evs 252 HP, 4 SAt, 252 Spe
		tr_moves SCALD, VENOSHOCK, ICE_BEAM, TOXIC
	tr_mon 73, BLASTOISE @ ASSAULT_VEST, MALE
		tr_extra MEGA_LAUNCHER, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 SAt
		tr_moves WATER_PULSE, DRAGON_PULSE, AURA_SPHERE, DARK_PULSE
	tr_mon 74, MANTINE @ LEFTOVERS, MALE
		tr_extra WATER_ABSORB, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves SCALD, TOXIC, ROOST, AIR_SLASH
	tr_mon 73, STARMIE @ LIFE_ORB
		tr_extra ANALYTIC, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves HYDRO_PUMP, PSYCHIC_M, ICE_BEAM, THUNDERBOLT
	end_trainer


SECTION "ValerieGroup", ROMX
ValerieGroup:

	def_trainer_class VALERIE
	def_trainer 1, "Valerie"
	tr_mon 37, CLEFABLE, FEMALE
		tr_extra CUTE_CHARM
		tr_evs 224 HP
		tr_moves DISARM_VOICE, MINIMIZE, BATON_PASS, METRONOME
	tr_mon 37, MR__MIME, FEMALE
		tr_extra FILTER
		tr_evs 224 HP
		tr_moves PSYBEAM, CONFUSE_RAY, LIGHT_SCREEN, REFLECT
	tr_mon 36, AZUMARILL, FEMALE
		tr_extra HUGE_POWER
		tr_evs 224 Atk
		tr_moves PLAY_ROUGH, AQUA_TAIL, DIZZY_PUNCH, ROLLOUT
	tr_mon 38, TOGETIC, FEMALE
		tr_extra SERENE_GRACE
		tr_evs 224 SAt
		tr_moves ANCIENTPOWER, FRESH_SNACK, DAZZLINGLEAM, ENCORE
	tr_mon 40, SYLVEON @ SITRUS_BERRY, FEMALE
		tr_extra CUTE_CHARM
		tr_evs 224 SAt
		tr_moves MOONBLAST, CALM_MIND, DRAINING_KISS, SWIFT
	end_trainer

	def_trainer 2, "Valerie"
	tr_mon 57, CLEFABLE @ LEFTOVERS, FEMALE
		tr_extra MAGIC_GUARD
		tr_evs 252 HP, 68 Def
		tr_moves MOONBLAST, CALM_MIND, HEALINGLIGHT, METRONOME
	tr_mon 57, MR__MIME @ QUICK_CLAW, FEMALE
		tr_extra FILTER
		tr_evs 252 HP, 68 Def
		tr_moves PSYCHIC_M, DAZZLINGLEAM, LIGHT_SCREEN, REFLECT
	tr_mon 56, AZUMARILL @ MUSCLE_BAND, FEMALE
		tr_extra HUGE_POWER
		tr_evs 252 Atk, 68 Spe
		tr_moves PLAY_ROUGH, WATERFALL, DIZZY_PUNCH, CLOSE_COMBAT
	tr_mon 56, RAPIDASH @ KINGS_ROCK, FEMALE | GALARIAN_FORM
		tr_extra PASTEL_VEIL
		tr_evs 252 Atk, 68 Spe
		tr_moves EXTREMESPEED, ZEN_HEADBUTT, PLAY_ROUGH, SWORDS_DANCE
	tr_mon 58, TOGEKISS @ WISE_GLASSES, FEMALE
		tr_extra SERENE_GRACE
		tr_evs 252 SAt, 68 Spe
		tr_moves AURA_SPHERE, FRESH_SNACK, DAZZLINGLEAM, AIR_SLASH
	tr_mon 60, SYLVEON @ FAIRYFEATHER, FEMALE
		tr_extra PIXILATE
		tr_evs 252 SAt, 68 Spe
		tr_moves MOONBLAST, CALM_MIND, DRAINING_KISS, HYPER_VOICE
	end_trainer

	def_trainer 3, "Valerie"
	tr_mon 73, CLEFABLE @ LEFTOVERS, FEMALE
		tr_extra MAGIC_GUARD, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves MOONBLAST, CALM_MIND, FRESH_SNACK, THUNDER_WAVE
	tr_mon 73, MR__MIME @ LIGHT_CLAY, FEMALE
		tr_extra FILTER, SPE_UP_ATK_DOWN
		tr_evs 252 HP, 4 SAt, 252 Spe
		tr_moves PSYCHIC_M, DAZZLINGLEAM, LIGHT_SCREEN, REFLECT
	tr_mon 72, AZUMARILL @ SITRUS_BERRY, FEMALE
		tr_extra HUGE_POWER, ATK_UP_SATK_DOWN
		tr_evs 248 HP, 8 Def, 252 Atk
		tr_moves PLAY_ROUGH, WATERFALL, AQUA_JET, BELLY_DRUM
	tr_mon 72, RAPIDASH @ WIDE_LENS, FEMALE | GALARIAN_FORM
		tr_extra PASTEL_VEIL, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves SWORDS_DANCE, ZEN_HEADBUTT, PLAY_ROUGH, HYPNOSIS
	tr_mon 74, TOGEKISS @ CHOICE_SCARF, FEMALE
		tr_extra SERENE_GRACE, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves AIR_SLASH, DAZZLINGLEAM, FLAMETHROWER, AURA_SPHERE
	tr_mon 75, SYLVEON @ CHESTO_BERRY, FEMALE
		tr_extra PIXILATE, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 4 SAt, 252 Def
		tr_moves CALM_MIND, HYPER_VOICE, HP_FIRE, REST
	end_trainer


SECTION "KukuiGroup", ROMX
KukuiGroup:

	def_trainer_class KUKUI
	def_trainer 1, "Kukui"
	tr_mon 67, MAROWAK @ THICK_CLUB, MALE | ALOLAN_FORM
		tr_extra ROCK_HEAD
		tr_evs 236 Atk, 252 Spe
		tr_moves FLARE_BLITZ, SHADOW_CLAW, FLAME_CHARGE, BONEMERANG
	tr_mon 65, NINETALES, MALE | ALOLAN_FORM
		tr_extra SNOW_WARNING
		tr_evs 252 SAt, 236 Spe
		tr_moves BLIZZARD, DAZZLINGLEAM, CALM_MIND, DARK_PULSE
	tr_mon 66, MAGNEZONE
if DEF(FAITHFUL)
		tr_extra STURDY
else
		tr_extra LEVITATE
endc
		tr_evs 236 HP, 252 SAt
		tr_moves THUNDERBOLT, FLASH_CANNON, TRI_ATTACK, THUNDER_WAVE
	tr_mon 66, SNORLAX, MALE
		tr_extra THICK_FAT
		tr_evs 236 Def, 252 SDf
		tr_moves BODY_SLAM, CRUNCH, REST, SLEEP_TALK
	tr_mon 65, RATICATE, MALE | ALOLAN_FORM
		tr_extra HUSTLE
		tr_evs 236 Atk, 252 Spe
		tr_moves DOUBLE_EDGE, FEINT_ATTACK, SUCKER_PUNCH, HYPER_FANG
	tr_mon 68, EXEGGUTOR @ SITRUS_BERRY, MALE | ALOLAN_FORM
		tr_extra HARVEST
		tr_evs 236 SAt, 252 Spe
		tr_moves GIGA_DRAIN, FLAMETHROWER, DRAGON_PULSE, SUBSTITUTE
	end_trainer

	def_trainer 2, "Kukui"
	tr_mon 74, MAROWAK @ THICK_CLUB, MALE | ALOLAN_FORM
		tr_extra ROCK_HEAD, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 Atk
		tr_moves FLARE_BLITZ, SHADOW_CLAW, EARTHQUAKE, SWORDS_DANCE
	tr_mon 72, NINETALES @ FOCUS_SASH, MALE | ALOLAN_FORM
		tr_extra SNOW_WARNING, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves MOONBLAST, BLIZZARD, EXTRASENSORY, NASTY_PLOT
	tr_mon 73, MAGNEZONE @ ASSAULT_VEST
		tr_extra ANALYTIC, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves VOLT_SWITCH, THUNDERBOLT, FLASH_CANNON, TRI_ATTACK
	tr_mon 73, SNORLAX @ LEFTOVERS, MALE
		tr_extra THICK_FAT, DEF_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves CURSE, BODY_SLAM, EARTHQUAKE, REST
	tr_mon 72, MUK @ FIGY_BERRY, MALE | ALOLAN_FORM
		tr_extra GLUTTONY, SDEF_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SDf
		tr_moves CURSE, POISON_JAB, KNOCK_OFF, FIRE_PUNCH
	tr_mon 75, EXEGGUTOR @ CUSTAP_BERRY, MALE | ALOLAN_FORM
		tr_extra HARVEST, SATK_UP_ATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SAt
		tr_moves GIGA_DRAIN, DRAGON_PULSE, FLAMETHROWER, ENDURE
	end_trainer


SECTION "PiersGroup", ROMX
PiersGroup:

	def_trainer_class PIERS
	def_trainer 1, "Piers"
	tr_mon 16, MURKROW, MALE
		tr_extra SUPER_LUCK
		tr_evs 96 Spe
		tr_moves WING_ATTACK, PURSUIT, HAZE, ASTONISH
	tr_mon 17, QWILFISH, MALE | HISUIAN_FORM
		tr_extra POISON_POINT
		tr_evs 96 Spe
		tr_moves DEFENSE_CURL, ROLLOUT, POISON_STING, AQUA_JET
	tr_mon 17, MUK, MALE | ALOLAN_FORM
		tr_extra POISON_TOUCH
		tr_evs 96 HP
		tr_moves VENOSHOCK, BITE, ACID, DEFENSE_CURL
	tr_mon 19, RATICATE @ ORAN_BERRY, MALE | ALOLAN_FORM
		tr_extra GLUTTONY
		tr_evs 96 Atk
		tr_moves HYPER_FANG, SUCKER_PUNCH, PURSUIT, FOCUS_ENERGY
	end_trainer

	def_trainer 2, "Piers"
	tr_mon LEVEL_FROM_BADGES + 12, HONCHKROW @ LIFE_ORB, MALE
		tr_extra MOXIE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves BRAVE_BIRD, SUCKER_PUNCH, PURSUIT, STEEL_WING
	tr_mon LEVEL_FROM_BADGES + 16, OVERQWIL @ BLACK_SLUDGE, MALE
		tr_extra INTIMIDATE, SPE_UP_SATK_DOWN
		tr_evs 252 HP, 4 Atk, 252 Def
		tr_moves POISON_JAB, CRUNCH, SPIKES, DESTINY_BOND
	tr_mon LEVEL_FROM_BADGES + 16, MUK @ ASSAULT_VEST, MALE | ALOLAN_FORM
		tr_extra POISON_TOUCH, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves GUNK_SHOT, KNOCK_OFF, FIRE_PUNCH, ICE_PUNCH
	tr_mon LEVEL_FROM_BADGES + 14, PERSIAN @ WIDE_LENS, MALE | ALOLAN_FORM
		tr_extra FUR_COAT, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves DARK_PULSE, THUNDERBOLT, DREAM_EATER, HYPNOSIS
if DEF(FAITHFUL)
	tr_mon LEVEL_FROM_BADGES + 14, UMBREON @ LEFTOVERS, MALE
		tr_extra SYNCHRONIZE, DEF_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 SDf
		tr_moves CURSE, FEINT_ATTACK, SUCKER_PUNCH, HEALINGLIGHT
else
	tr_mon LEVEL_FROM_BADGES + 14, GIRAFARIG @ LEFTOVERS, MALE
		tr_extra SAP_SIPPER, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves DARK_PULSE, PSYCHIC, DAZZLINGLEAM, NASTY_PLOT
endc
	tr_mon LEVEL_FROM_BADGES + 19, RATICATE @ FIGY_BERRY, MALE | ALOLAN_FORM
		tr_extra GLUTTONY, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves SWORDS_DANCE, CRUNCH, DOUBLE_EDGE, SUCKER_PUNCH
	end_trainer


SECTION "LarryGroup", ROMX
LarryGroup:

	def_trainer_class LARRY
	def_trainer 1, "Larry"
	tr_mon 55, TAUROS @ ASSAULT_VEST, MALE
		tr_extra INTIMIDATE
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves BODY_SLAM, EARTHQUAKE, STONE_EDGE, ZEN_HEADBUTT
	tr_mon 55, FEAROW @ SCOPE_LENS, MALE
		tr_extra SNIPER
		tr_evs 4 HP, 252 Atk, 252 Spe
		tr_moves DRILL_PECK, FACADE, U_TURN, THIEF
if DEF(FAITHFUL)
	tr_mon 56, FARIGIRAF @ LIGHT_CLAY, MALE
		tr_extra ARMOR_TAIL
		tr_evs 4 HP, 252 SAt, 252 Spe
		tr_moves PSYCHIC_M, LIGHT_SCREEN, REFLECT, RETURN
else
	tr_mon 56, ARCANINE @ CHOICE_BAND, MALE
		tr_extra INTIMIDATE
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves EXTREMESPEED, FLARE_BLITZ, WILD_CHARGE, CLOSE_COMBAT
endc
	tr_mon 56, RATICATE @ LUM_BERRY, MALE | ALOLAN_FORM
		tr_extra GLUTTONY
		tr_evs 4 HP, 252 Atk, 252 Spe
		tr_moves FACADE, SUCKER_PUNCH, U_TURN, SWORDS_DANCE
	tr_mon 54, URSARING @ TOXIC_ORB, MALE
		tr_extra QUICK_FEET
		tr_evs 252 Spe, 36 Atk
		tr_moves GUNK_SHOT, SLASH, CRUNCH, PLAY_ROUGH
	tr_mon 57, DUDUNSPARCE @ LEFTOVERS, MALE | DUDUNSPARCE_TWO_SEGMENT_FORM
if DEF(FAITHFUL)
		tr_extra RATTLED
else
		tr_extra SERENE_GRACE
endc
		tr_evs 252 HP, 252 Atk, 4 Spe
if DEF(FAITHFUL)
		tr_moves RETURN, EARTHQUAKE, GLARE, ROCK_SLIDE
else
		tr_moves RETURN, EARTHQUAKE, GLARE, ANCIENTPOWER
endc
	end_trainer

	def_trainer 2, "Larry"
	tr_mon 73, TAUROS @ ASSAULT_VEST, MALE
		tr_extra INTIMIDATE, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves DOUBLE_EDGE, EARTHQUAKE, STONE_EDGE, ZEN_HEADBUTT
	tr_mon 73, FEAROW @ SCOPE_LENS, MALE
		tr_extra SNIPER, ATK_UP_SATK_DOWN
		tr_evs 4 HP, 252 Atk, 252 Spe
		tr_moves DRILL_PECK, FACADE, U_TURN, THIEF
if DEF(FAITHFUL)
	tr_mon 74, FARIGIRAF @ LIGHT_CLAY, MALE
		tr_extra ARMOR_TAIL, SPE_UP_ATK_DOWN
		tr_evs 4 HP, 252 SAt, 252 Spe
		tr_moves PSYCHIC_M, LIGHT_SCREEN, REFLECT, THUNDER_WAVE
else
	tr_mon 74, ARCANINE @ CHOICE_BAND, MALE
		tr_extra INTIMIDATE, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves EXTREMESPEED, FLARE_BLITZ, WILD_CHARGE, CLOSE_COMBAT
endc
	tr_mon 74, RATICATE @ LUM_BERRY, MALE | ALOLAN_FORM
		tr_extra GLUTTONY, ATK_UP_SATK_DOWN
		tr_evs 4 HP, 252 Atk, 252 Spe
		tr_moves FACADE, SUCKER_PUNCH, U_TURN, SWORDS_DANCE
	tr_mon 72, URSALUNA @ FLAME_ORB, MALE
		tr_extra GUTS, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 Def, 252 Atk
		tr_moves FACADE, EARTHQUAKE, CRUNCH, DRAIN_PUNCH
	tr_mon 75, DUDUNSPARCE @ LEFTOVERS, MALE | DUDUNSPARCE_TWO_SEGMENT_FORM
if DEF(FAITHFUL)
		tr_extra RATTLED, ATK_UP_SATK_DOWN
else
		tr_extra SERENE_GRACE, SPE_UP_SATK_DOWN
endc
		tr_evs 252 HP, 252 Atk, 4 Spe
if DEF(FAITHFUL)
		tr_moves ROOST, EARTHQUAKE, GLARE, ROCK_SLIDE
else
		tr_moves ROOST, EARTHQUAKE, GLARE, ANCIENTPOWER
endc
	end_trainer


SECTION "VictorGroup", ROMX
VictorGroup:

	def_trainer_class VICTOR
	def_trainer 1, "Victor"
	tr_mon 69, "Puka", PIKACHU @ LIGHT_BALL, MALE | PIKACHU_SURF_FORM
		tr_extra LIGHTNING_ROD, SPE_UP_DEF_DOWN
		tr_evs 252 SAt, 4 Atk, 252 Spe
		tr_moves SURF, THUNDERBOLT, THUNDER_WAVE, EXTREMESPEED
	end_trainer


SECTION "BillGroup", ROMX
BillGroup:

	def_trainer_class BILL_T
	def_trainer 1, "Bill"
	tr_mon 62, VAPOREON @ MYSTIC_WATER, MALE
		tr_extra WATER_ABSORB
		tr_evs 252 HP, 100 SAt
		tr_moves RECOVER, BARRIER, HYDRO_PUMP, SCALD
	tr_mon 62, JOLTEON @ MAGNET, MALE
		tr_extra VOLT_ABSORB
		tr_evs 252 SAt, 100 Spe
		tr_moves THUNDER_WAVE, THUNDERBOLT, THUNDER, SHADOW_BALL
	tr_mon 62, FLAREON @ CHARCOAL, MALE
		tr_extra FLASH_FIRE
		tr_evs 252 Atk, 100 SAt
		tr_moves FLARE_BLITZ, DOUBLE_EDGE, FIRE_BLAST, ROCK_SMASH
	tr_mon 63, LEAFEON @ MIRACLE_SEED, MALE
		tr_extra LEAF_GUARD
		tr_evs 252 Spe, 100 Atk
		tr_moves SEED_BOMB, SWORDS_DANCE, HEALINGLIGHT, DOUBLE_EDGE
	tr_mon 63, GLACEON @ NEVERMELTICE, MALE
		tr_extra ICE_BODY
		tr_evs 252 SAt, 100 HP
		tr_moves ICE_BEAM, MIRROR_COAT, SHADOW_BALL, WATER_PULSE
	tr_mon 66, PORYGON2 @ EVIOLITE
		tr_extra DOWNLOAD
		tr_evs 252 HP, 100 SAt
		tr_moves TRI_ATTACK, THUNDERBOLT, ICE_BEAM, RECOVER
	end_trainer


SECTION "YellowGroup", ROMX
YellowGroup:

	def_trainer_class YELLOW
	def_trainer 1, "Yellow"
	tr_mon LEVEL_FROM_BADGES + 5, "Ratty", RATTATA @ SITRUS_BERRY, FEMALE
		tr_extra GUTS, ATK_UP_SATK_DOWN
		tr_evs 240 Atk
		tr_moves SUCKER_PUNCH, QUICK_ATTACK, HYPER_FANG, SWORDS_DANCE
	tr_mon LEVEL_FROM_BADGES + 3, "Kitty", BUTTERFREE @ SITRUS_BERRY, FEMALE
		tr_extra TINTED_LENS, SPE_UP_ATK_DOWN
		tr_evs 240 Spe
		tr_moves BUG_BUZZ, SUPERSONIC, STUN_SPORE, PSYCHIC_M
	tr_mon LEVEL_FROM_BADGES + 6, "Dody", DODUO, FEMALE
		tr_extra TANGLED_FEET, SPE_UP_SDEF_DOWN
		tr_evs 240 Spe
		tr_moves SWORDS_DANCE, ACROBATICS, RETURN, MUD_SLAP
	tr_mon LEVEL_FROM_BADGES + 5, "Gravvy", GRAVELER @ EVIOLITE, FEMALE
		tr_extra STURDY, ATK_UP_SATK_DOWN
		tr_evs 240 HP
		tr_moves ROLLOUT, DEFENSE_CURL, EARTHQUAKE, ROCK_BLAST
	tr_mon LEVEL_FROM_BADGES + 4, "Omny", OMANYTE @ SITRUS_BERRY, FEMALE
		tr_extra SHELL_ARMOR, SATK_UP_ATK_DOWN
		tr_evs 240 HP
		tr_moves SURF, PROTECT, ANCIENTPOWER, AURORA_BEAM
	tr_mon LEVEL_FROM_BADGES + 8, "Chuchu", PIKACHU @ LIGHT_BALL, FEMALE | PIKACHU_YELLOW_FORM
		tr_extra STATIC, SPE_UP_DEF_DOWN
		tr_evs 240 SAt
		tr_moves SURF, FLY, THUNDERBOLT, QUICK_ATTACK
	end_trainer

	def_trainer 2, "Yellow"
	tr_mon 72, "Omny", OMASTAR @ FOCUS_SASH, FEMALE
		tr_extra SHELL_ARMOR, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves SCALD, ANCIENTPOWER, SPIKES, ICE_BEAM
	tr_mon 73, "Ratty", RATICATE @ FLAME_ORB, FEMALE
		tr_extra GUTS, ATK_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves SWORDS_DANCE, QUICK_ATTACK, BODY_SLAM, CRUNCH
	tr_mon 71, "Free", BUTTERFREE @ SILVERPOWDER, FEMALE
		tr_extra TINTED_LENS, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 SDf, 252 Spe
		tr_moves PSYCHIC_M, BUG_BUZZ, SLEEP_POWDER, AIR_SLASH
	tr_mon 74, "Dody", DODRIO @ SHARP_BEAK, FEMALE
		tr_extra TANGLED_FEET, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves DRILL_PECK, THRASH, DOUBLE_TEAM, BODY_SLAM
	tr_mon 73, "Gravvy", GOLEM @ CUSTAP_BERRY, FEMALE
		tr_extra STURDY, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves ROLLOUT, DEFENSE_CURL, EARTHQUAKE, STONE_EDGE
	tr_mon 75, "Chuchu", PIKACHU @ LIGHT_BALL, FEMALE | PIKACHU_YELLOW_FORM
		tr_extra STATIC, SPE_UP_DEF_DOWN
		tr_evs 252 SAt, 4 Atk, 252 Spe
		tr_moves SURF, FLY, THUNDERBOLT, EXTREMESPEED
	end_trainer


SECTION "WalkerGroup", ROMX
WalkerGroup:

	def_trainer_class WALKER
	def_trainer 1, "Walker"
	tr_mon LEVEL_FROM_BADGES + 5, NOCTOWL, MALE
		tr_extra INSOMNIA
		tr_evs 184 Spe
		tr_moves AERIAL_ACE, NIGHT_SHADE, REFLECT, EXTRASENSORY
	tr_mon LEVEL_FROM_BADGES + 6, PIDGEOTTO @ EVIOLITE, MALE
		tr_extra KEEN_EYE
		tr_evs 184 SAt
		tr_moves MUD_SLAP, ROOST, SWIFT, AIR_SLASH
	tr_mon LEVEL_FROM_BADGES + 5, AERODACTYL, MALE
		tr_extra UNNERVE
		tr_evs 184 Atk
		tr_moves WING_ATTACK, SUPERSONIC, BITE, ANCIENTPOWER
	tr_mon LEVEL_FROM_BADGES + 8, SKARMORY @ SITRUS_BERRY, MALE
		tr_extra STURDY
		tr_evs 184 HP
		tr_moves METAL_CLAW, FURY_STRIKES, DRILL_PECK, SWIFT
	end_trainer

	def_trainer 2, "Walker"
	tr_mon 75, SKARMORY @ ROCKY_HELMET, MALE
		tr_extra STURDY, DEF_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves ROOST, SPIKES, STEEL_WING, TOXIC
	tr_mon 72, NOCTOWL @ CHOICE_SPECS, MALE
		tr_extra TINTED_LENS, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 SDf, 252 Spe
		tr_moves AIR_SLASH, PSYCHIC_M, SHADOW_BALL, HYPER_VOICE
	tr_mon 74, PIDGEOT @ LIFE_ORB, MALE
		tr_extra NO_GUARD, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves ROOST, HURRICANE, FOCUS_BLAST, U_TURN
	tr_mon 73, AERODACTYL @ POWER_HERB, MALE
		tr_extra TOUGH_CLAWS, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves ROCK_SLIDE, CRUNCH, IRON_HEAD, FLY
	tr_mon 73, CHARIZARD @ LEFTOVERS, MALE
		tr_extra BLAZE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 def, 252 Spe
if DEF(FAITHFUL)
		tr_moves SWORDS_DANCE, FLARE_BLITZ, ROCK_SLIDE, AERIAL_ACE
else
		tr_moves SWORDS_DANCE, FLARE_BLITZ, ROCK_SLIDE, DRAGON_CLAW
endc
	tr_mon 72, XATU @ ROCKY_HELMET, MALE
		tr_extra DEF_UP_ATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves CALM_MIND, ROOST, AIR_SLASH, PSYCHIC_M
	end_trainer


SECTION "ImakuniGroup", ROMX
ImakuniGroup:

	def_trainer_class IMAKUNI
	def_trainer 1, "Imakuni"
	tr_mon 62, GOLDUCK @ BRIGHTPOWDER
	tr_mon 62, SLOWBRO @ TWISTEDSPOON
	tr_mon 63, HYPNO @ QUICK_CLAW
	tr_mon 61, FARFETCH_D @ LEEK
	tr_mon 61, DODRIO @ SHARP_BEAK
	tr_mon 64, WOBBUFFET @ LEFTOVERS
	end_trainer


SECTION "LawrenceGroup", ROMX
LawrenceGroup:

	def_trainer_class LAWRENCE
	def_trainer 1, "Lawrence"
	tr_mon 70, ARTICUNO @ NEVERMELTICE, MALE
		tr_extra PRESSURE
		tr_evs 252 SAt, 4 SDf, 252 Spe
		tr_moves ICE_BEAM, AIR_SLASH, ANCIENTPOWER, REFLECT
	tr_mon 66, CHARIZARD @ DRAGON_FANG, MALE
		tr_extra ATK_UP_SATK_DOWN, SHINY
		tr_evs 252 Atk, 4 Def, 252 Spe
if DEF(FAITHFUL)
		tr_moves SWORDS_DANCE, FLARE_BLITZ, SLASH, AERIAL_ACE
else
		tr_moves SWORDS_DANCE, FLARE_BLITZ, SLASH, DRAGON_CLAW
endc
	tr_mon 68, DRAGONITE @ LEFTOVERS, MALE
		tr_extra INNER_FOCUS
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves DRAGON_DANCE, OUTRAGE, AQUA_TAIL, EARTHQUAKE
	tr_mon 67, TYRANITAR @ KINGS_ROCK, MALE
		tr_extra SAND_STREAM
		tr_evs 252 Atk, 4 SDf, 252 HP
		tr_moves EARTHQUAKE, STONE_EDGE, CRUNCH, FIRE_PUNCH
	tr_mon 66, HONCHKROW @ QUICK_CLAW, MALE
		tr_extra SUPER_LUCK
		tr_evs 252 Sat, 4 Atk, 252 Spe
		tr_moves NASTY_PLOT, DARK_PULSE, PSYCHIC_M, BRAVE_BIRD
	tr_mon 70, ZAPDOS @ SHARP_BEAK, MALE
		tr_extra PRESSURE
		tr_evs 252 SAt, 4 Atk, 252 Spe
		tr_moves DRILL_PECK, THUNDER, ANCIENTPOWER, LIGHT_SCREEN
	end_trainer

	def_trainer 2, "Lawrence"
	tr_mon 75, ARTICUNO @ LEFTOVERS, MALE
		tr_extra PRESSURE, SPE_UP_ATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Spe
		tr_moves ICE_BEAM, AIR_SLASH, ROOST, SUBSTITUTE
	tr_mon 71, CHARIZARD @ CHARCOAL, MALE
if DEF(FAITHFUL)
		tr_extra DROUGHT, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves FIRE_BLAST, SOLAR_BEAM, FOCUS_BLAST, AIR_SLASH
else
		tr_extra TOUGH_CLAWS, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves FLARE_BLITZ, DRAGON_CLAW, THUNDERPUNCH, SWORDS_DANCE
endc
	tr_mon 73, DRAGONITE @ LUM_BERRY, MALE
		tr_extra MULTISCALE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves DRAGON_DANCE, OUTRAGE, AQUA_TAIL, EARTHQUAKE
	tr_mon 72, TYRANITAR @ ASSAULT_VEST, MALE
		tr_extra SAND_STREAM, ATK_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves EARTHQUAKE, STONE_EDGE, CRUNCH, ICE_PUNCH
	tr_mon 71, PORYGON_Z @ LIFE_ORB, MALE
		tr_extra ADAPTABILITY, SATK_UP_ATK_DOWN
		tr_evs 252 SAt, 4 SDf, 252 Spe
		tr_moves THUNDERBOLT, DARK_PULSE, TRI_ATTACK, AGILITY
	tr_mon 75, ZAPDOS @ CHOICE_SPECS, MALE
		tr_extra STATIC, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 Def, 252 Spe
		tr_moves VOLT_SWITCH, THUNDERBOLT, HURRICANE, EXTRASENSORY
	end_trainer


SECTION "ReiGroup", ROMX
ReiGroup:

	def_trainer_class REI
	def_trainer 1, "Maiden Rei"
	tr_mon LEVEL_FROM_BADGES + 3, KADABRA
		tr_evs 120 Spe
	tr_mon LEVEL_FROM_BADGES + 3, NOCTOWL
		tr_evs 120 Spe
	tr_mon LEVEL_FROM_BADGES + 2, MURKROW
		tr_evs 120 Spe
	tr_mon LEVEL_FROM_BADGES + 4, NINETALES @ SITRUS_BERRY
		tr_evs 120 Spe
	end_trainer

	def_trainer 2, "Maiden Rei"
	tr_mon 59, FLAREON @ MUSCLE_BAND, FEMALE
		tr_extra FLASH_FIRE
		tr_evs 68 Atk, 252 Spe
		tr_moves QUICK_ATTACK, ROCK_SMASH, DOUBLE_EDGE, FLARE_BLITZ
	tr_mon 58, HONCHKROW @ BLACKGLASSES, FEMALE
		tr_extra INSOMNIA
		tr_evs 68 Atk, 252 Spe
		tr_moves DRILL_PECK, SUCKER_PUNCH, PURSUIT, BRAVE_BIRD
	tr_mon 57, NOCTOWL @ QUICK_CLAW, FEMALE
		tr_extra INSOMNIA
		tr_evs 68 SAt, 252 Spe
		tr_moves SHADOW_BALL, AIR_SLASH, HYPNOSIS, DREAM_EATER
	tr_mon 57, ALAKAZAM @ WISE_GLASSES, FEMALE
		tr_extra MAGIC_GUARD
		tr_evs 68 SAt, 252 Spe
		tr_moves PSYCHIC_M, FOCUS_BLAST, SHADOW_BALL, THUNDER_WAVE
	tr_mon 58, RAPIDASH @ KINGS_ROCK, FEMALE
		tr_extra FLASH_FIRE
		tr_evs 68 HP, 252 Spe
		tr_moves FIRE_BLAST, MEGAHORN, POISON_JAB, WILL_O_WISP
	tr_mon 60, NINETALES @ LEFTOVERS, FEMALE
		tr_extra DROUGHT
		tr_evs 68 SAt, 252 Spe
		tr_moves NASTY_PLOT, FLAMETHROWER, ENERGY_BALL, SHADOW_BALL
	end_trainer

	def_trainer 3, "Maiden Rei"
	tr_mon 74, FLAREON @ TOXIC_ORB, FEMALE
		tr_extra GUTS, SPE_UP_SATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Atk
		tr_moves QUICK_ATTACK, ROCK_SMASH, FACADE, FLARE_BLITZ
	tr_mon 73, HONCHKROW @ BLACKGLASSES, FEMALE
		tr_extra MOXIE, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves DOUBLE_EDGE, SUCKER_PUNCH, PURSUIT, BRAVE_BIRD
	tr_mon 72, NOCTOWL @ ZOOM_LENS, FEMALE
		tr_extra TINTED_LENS, DEF_UP_ATK_DOWN
		tr_evs 252 HP, 4 SDf, 252 Def
		tr_moves CALM_MIND, AIR_SLASH, HYPNOSIS, DREAM_EATER
	tr_mon 72, ALAKAZAM @ FOCUS_SASH, FEMALE
		tr_extra MAGIC_GUARD, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 SDf, 252 Spe
		tr_moves PSYCHIC_M, FOCUS_BLAST, SHADOW_BALL, COUNTER
	tr_mon 73, RAPIDASH @ LIFE_ORB, FEMALE
		tr_extra FLAME_BODY, SPE_UP_SATK_DOWN
		tr_evs 252 Atk, 4 Def, 252 Spe
		tr_moves FLARE_BLITZ, MEGAHORN, LOW_KICK, SWORDS_DANCE
	tr_mon 75, NINETALES @ LEFTOVERS, FEMALE
		tr_extra DROUGHT, SPE_UP_ATK_DOWN
		tr_evs 252 SAt, 4 SDf, 252 Spe
		tr_moves NASTY_PLOT, FIRE_BLAST, ENERGY_BALL, SHADOW_BALL
	end_trainer

ENDSECTION

; FIREBREATHER_ASHES shares FirebreatherGroup
	def_trainer_class FIREBREATHER_ASHES

; Yellow classes: parties are staged in utils/yellow/out/parties.asm


SECTION "JrTrainerMGroup", ROMX
JrTrainerMGroup:

	def_trainer_class JR_TRAINER_M

	; Yellow JR_TRAINER_M #1: Pewter Gym
	def_trainer JR_TRAINER_M_ROBBY, "Robby"
	tr_mon 9, DIGLETT
	tr_mon 9, SANDSHREW
	end_trainer

	; Yellow JR_TRAINER_M #2: Route 24/Route 25
	def_trainer JR_TRAINER_M_GENE, "Gene"
	tr_mon 14, RATTATA
	tr_mon 14, EKANS
	end_trainer

	; Yellow JR_TRAINER_M #3: Route 24
	def_trainer JR_TRAINER_M_ANDY, "Andy"
	tr_mon 18, MANKEY
	end_trainer

	; Yellow JR_TRAINER_M #4: Unused
	def_trainer JR_TRAINER_M_BRENT, "Brent"
	tr_mon 20, SQUIRTLE
	end_trainer

	; Yellow JR_TRAINER_M #5: Route 6
	def_trainer JR_TRAINER_M_CHAD, "Chad"
	tr_mon 16, SPEAROW
	tr_mon 16, RATICATE
	end_trainer

	; Yellow JR_TRAINER_M #6: Unused
	def_trainer JR_TRAINER_M_COREY, "Corey"
	tr_mon 18, DIGLETT
	tr_mon 18, DIGLETT
	tr_mon 18, SANDSHREW
	end_trainer

	; Yellow JR_TRAINER_M #7: Unused
	def_trainer JR_TRAINER_M_DALE, "Dale"
	tr_mon 21, GROWLITHE
	tr_mon 21, CHARMANDER
	end_trainer

	; Yellow JR_TRAINER_M #8: Route 9
	def_trainer JR_TRAINER_M_DEREK, "Derek"
	tr_mon 19, RATTATA
	tr_mon 19, DIGLETT
	tr_mon 19, EKANS
	tr_mon 19, SANDSHREW
	end_trainer

	; Yellow JR_TRAINER_M #9: Route 12
	def_trainer JR_TRAINER_M_DREW, "Drew"
	tr_mon 29, NIDORAN_M
	tr_mon 29, NIDORINO
	end_trainer

	; Yellow JR_TRAINER_M #10: Route 6
	def_trainer JR_TRAINER_M_EARL, "Earl"
	tr_mon 16, WEEPINBELL
	end_trainer


SECTION "JrTrainerFGroup", ROMX
JrTrainerFGroup:

	def_trainer_class JR_TRAINER_F

	; Yellow JR_TRAINER_F #1: Cerulean Gym
	def_trainer CRISSY, "Crissy"
	tr_mon 19, GOLDEEN
	end_trainer

	; Yellow JR_TRAINER_F #2: Unused
	def_trainer HALEY, "Haley"
	tr_mon 16, ODDISH
	tr_mon 16, BELLSPROUT
	end_trainer

	; Yellow JR_TRAINER_F #3: Route 6
	def_trainer ANN, "Ann"
	tr_mon 16, PIDGEY
	tr_mon 16, PIDGEY
	tr_mon 16, PIDGEY
	end_trainer

	; Yellow JR_TRAINER_F #4: Unused
	def_trainer DANA, "Dana"
	tr_mon 22, BULBASAUR
	end_trainer

	; Yellow JR_TRAINER_F #5: Route 9
	def_trainer JR_TRAINER_F_IRIS, "Iris"
	tr_mon 18, ODDISH
	tr_mon 18, BELLSPROUT
	tr_mon 18, ODDISH
	tr_mon 18, BELLSPROUT
	end_trainer

	; Yellow JR_TRAINER_F #6: Route 9
	def_trainer RELI, "Reli"
	tr_mon 23, MEOWTH
	end_trainer

	; Yellow JR_TRAINER_F #7: Route 10
	def_trainer ALI, "Ali"
	tr_mon 20, JIGGLYPUFF
	tr_mon 20, CLEFAIRY
	end_trainer

	; Yellow JR_TRAINER_F #8: Route 10
	def_trainer JR_TRAINER_F_ELLEN, "Ellen"
	tr_mon 21, PIDGEY
	tr_mon 21, PIDGEOTTO
	end_trainer

	; Yellow JR_TRAINER_F #9: Rock Tunnel B1F
	def_trainer KAY, "Kay"
	tr_mon 21, JIGGLYPUFF
	tr_mon 21, PIDGEY
	tr_mon 21, MEOWTH
	end_trainer

	; Yellow JR_TRAINER_F #10: Rock Tunnel B1F
	def_trainer LEA, "Lea"
	tr_mon 22, ODDISH
	tr_mon 22, BULBASAUR
	end_trainer

	; Yellow JR_TRAINER_F #11: Celadon Gym
	def_trainer MIA, "Mia"
	tr_mon 24, BULBASAUR
	tr_mon 24, IVYSAUR
	end_trainer

	; Yellow JR_TRAINER_F #12: Route 13
	def_trainer NINA, "Nina"
	tr_mon 24, PIDGEY
	tr_mon 24, MEOWTH
	tr_mon 24, RATTATA
	tr_mon 24, PIDGEY
	tr_mon 24, MEOWTH
	end_trainer

	; Yellow JR_TRAINER_F #13: Route 13
	def_trainer OLIVE, "Olive"
	tr_mon 30, POLIWAG
	tr_mon 30, POLIWAG
	end_trainer

	; Yellow JR_TRAINER_F #14: Route 13
	def_trainer PAM, "Pam"
	tr_mon 27, PIDGEY
	tr_mon 27, MEOWTH
	tr_mon 27, PIDGEY
	tr_mon 27, PIDGEOTTO
	end_trainer

	; Yellow JR_TRAINER_F #15: Route 13
	def_trainer RITA, "Rita"
	tr_mon 28, GOLDEEN
	tr_mon 28, POLIWAG
	tr_mon 28, HORSEA
	end_trainer

	; Yellow JR_TRAINER_F #16: Route 20
	def_trainer SUE, "Sue"
	tr_mon 31, GOLDEEN
	tr_mon 31, SEAKING
	end_trainer

	; Yellow JR_TRAINER_F #17: Rock Tunnel 1F
	def_trainer TINA, "Tina"
	tr_mon 22, BELLSPROUT
	tr_mon 22, CLEFAIRY
	end_trainer

	; Yellow JR_TRAINER_F #18: Rock Tunnel 1F
	def_trainer UNA, "Una"
	tr_mon 20, MEOWTH
	tr_mon 20, ODDISH
	tr_mon 20, PIDGEY
	end_trainer

	; Yellow JR_TRAINER_F #19: Rock Tunnel 1F
	def_trainer VERA, "Vera"
	tr_mon 19, PIDGEY
	tr_mon 19, RATTATA
	tr_mon 19, RATTATA
	tr_mon 19, BELLSPROUT
	end_trainer

	; Yellow JR_TRAINER_F #20: Route 15
	def_trainer JR_TRAINER_F_WENDY, "Wendy"
	tr_mon 28, GLOOM
	tr_mon 28, ODDISH
	tr_mon 28, ODDISH
	end_trainer

	; Yellow JR_TRAINER_F #21: Route 15
	def_trainer YOKO, "Yoko"
	tr_mon 29, PIDGEY
	tr_mon 29, PIDGEOTTO
	end_trainer

	; Yellow JR_TRAINER_F #22: Route 15
	def_trainer ZOE, "Zoe"
	tr_mon 33, CLEFAIRY
	end_trainer

	; Yellow JR_TRAINER_F #23: Route 15
	def_trainer JR_TRAINER_F_AMY, "Amy"
	tr_mon 29, BELLSPROUT
	tr_mon 29, ODDISH
	tr_mon 29, TANGELA
	end_trainer

	; Yellow JR_TRAINER_F #24: Route 20
	def_trainer BETH, "Beth"
	tr_mon 30, TENTACOOL
	tr_mon 30, HORSEA
	tr_mon 30, SEEL
	end_trainer

	; Yellow JR_TRAINER_F #25: Route 6
	def_trainer CARA, "Cara"
	tr_mon 20, CUBONE
	end_trainer


SECTION "ChannelerGroup", ROMX
ChannelerGroup:

	def_trainer_class CHANNELER

	; Yellow CHANNELER #1: Unused
	def_trainer CHANNELER_KATE, "Kate"
	tr_mon 22, GASTLY
	end_trainer

	; Yellow CHANNELER #2: Unused
	def_trainer CHANNELER_LILY, "Lily"
	tr_mon 24, GASTLY
	end_trainer

	; Yellow CHANNELER #3: Unused
	def_trainer CHANNELER_MONA, "Mona"
	tr_mon 23, GASTLY
	tr_mon 23, GASTLY
	end_trainer

	; Yellow CHANNELER #4: Unused
	def_trainer CHANNELER_NORA, "Nora"
	tr_mon 24, GASTLY
	end_trainer

	; Yellow CHANNELER #5: Pokémon Tower 3F
	def_trainer CHANNELER_ORA, "Ora"
	tr_mon 23, GASTLY
	end_trainer

	; Yellow CHANNELER #6: Pokémon Tower 3F
	def_trainer CHANNELER_PIA, "Pia"
	tr_mon 24, GASTLY
	end_trainer

	; Yellow CHANNELER #7: Unused
	def_trainer CHANNELER_ROSE, "Rose"
	tr_mon 24, HAUNTER
	end_trainer

	; Yellow CHANNELER #8: Pokémon Tower 3F
	def_trainer SKY, "Sky"
	tr_mon 22, GASTLY
	end_trainer

	; Yellow CHANNELER #9: Pokémon Tower 4F
	def_trainer CHANNELER_TARA, "Tara"
	tr_mon 24, GASTLY
	end_trainer

	; Yellow CHANNELER #10: Pokémon Tower 4F
	def_trainer UMA, "Uma"
	tr_mon 23, GASTLY
	tr_mon 23, GASTLY
	end_trainer

	; Yellow CHANNELER #11: Unused
	def_trainer VIV, "Viv"
	tr_mon 24, GASTLY
	end_trainer

	; Yellow CHANNELER #12: Pokémon Tower 4F
	def_trainer WILLA, "Willa"
	tr_mon 22, GASTLY
	end_trainer

	; Yellow CHANNELER #13: Unused
	def_trainer ABBY, "Abby"
	tr_mon 24, GASTLY
	end_trainer

	; Yellow CHANNELER #14: Pokémon Tower 5F
	def_trainer BONNIE, "Bonnie"
	tr_mon 23, HAUNTER
	end_trainer

	; Yellow CHANNELER #15: Unused
	def_trainer CELIA, "Celia"
	tr_mon 24, GASTLY
	end_trainer

	; Yellow CHANNELER #16: Pokémon Tower 5F
	def_trainer DAISY, "Daisy"
	tr_mon 22, GASTLY
	end_trainer

	; Yellow CHANNELER #17: Pokémon Tower 5F
	def_trainer ELSA, "Elsa"
	tr_mon 24, GASTLY
	end_trainer

	; Yellow CHANNELER #18: Pokémon Tower 5F
	def_trainer FLORA, "Flora"
	tr_mon 22, HAUNTER
	end_trainer

	; Yellow CHANNELER #19: Pokémon Tower 6F
	def_trainer CHANNELER_GRACE, "Grace"
	tr_mon 22, GASTLY
	tr_mon 22, GASTLY
	tr_mon 22, GASTLY
	end_trainer

	; Yellow CHANNELER #20: Pokémon Tower 6F
	def_trainer HAZEL, "Hazel"
	tr_mon 24, GASTLY
	end_trainer

	; Yellow CHANNELER #21: Pokémon Tower 6F
	def_trainer IRENE, "Irene"
	tr_mon 24, GASTLY
	end_trainer

	; Yellow CHANNELER #22: Saffron Gym
	def_trainer JUNE, "June"
	tr_mon 34, GASTLY
	tr_mon 34, HAUNTER
	end_trainer

	; Yellow CHANNELER #23: Saffron Gym
	def_trainer CHANNELER_KARA, "Kara"
	tr_mon 38, HAUNTER
	end_trainer

	; Yellow CHANNELER #24: Saffron Gym
	def_trainer LARA, "Lara"
	tr_mon 33, GASTLY
	tr_mon 33, GASTLY
	tr_mon 33, HAUNTER
	end_trainer


SECTION "GamblerGroup", ROMX
GamblerGroup:

	def_trainer_class GAMBLER

	; Yellow GAMBLER #1: Route 11
	def_trainer GAMBLER_NOLAN, "Nolan"
	tr_mon 18, POLIWAG
	tr_mon 18, HORSEA
	end_trainer

	; Yellow GAMBLER #2: Route 11
	def_trainer GAMBLER_OTTO, "Otto"
	tr_mon 18, BELLSPROUT
	tr_mon 18, ODDISH
	end_trainer

	; Yellow GAMBLER #3: Route 11
	def_trainer GAMBLER_PAUL, "Paul"
	tr_mon 18, VOLTORB
	tr_mon 18, MAGNEMITE
	end_trainer

	; Yellow GAMBLER #4: Route 11
	def_trainer GAMBLER_QUINN, "Quinn"
	tr_mon 18, GROWLITHE
	tr_mon 18, VULPIX
	end_trainer

	; Yellow GAMBLER #5: Route 8
	def_trainer GAMBLER_RAY, "Ray"
	tr_mon 22, POLIWAG
	tr_mon 22, POLIWAG
	tr_mon 22, POLIWHIRL
	end_trainer

	; Yellow GAMBLER #6: Unused
	def_trainer GAMBLER_REED, "Reed"
	tr_mon 22, ONIX
	tr_mon 22, GEODUDE
	tr_mon 22, GRAVELER
	end_trainer

	; Yellow GAMBLER #7: Route 8
	def_trainer GAMBLER_ROD, "Rod"
	tr_mon 24, GROWLITHE
	tr_mon 24, VULPIX
	end_trainer


SECTION "BlueRival1Group", ROMX
BlueRival1Group:

	def_trainer_class BLUE_RIVAL1

	; Yellow RIVAL1 #1: Oak's Lab
	def_trainer RIVAL1_OAKS_LAB, "<RIVAL>"
	tr_mon 5, EEVEE @ ORAN_BERRY
		tr_moves TACKLE, LEER
	end_trainer

	; Yellow RIVAL1 #2: Route 22
	def_trainer RIVAL1_ROUTE_22, "<RIVAL>"
	tr_mon 9, SPEAROW @ ORAN_BERRY
		tr_moves PECK, GROWL, LEER
	tr_mon 8, EEVEE
		tr_moves TACKLE, LEER, MUD_SLAP
	end_trainer

	; Yellow RIVAL1 #3: Cerulean City
	def_trainer RIVAL1_CERULEAN, "<RIVAL>"
	tr_mon 18, SPEAROW @ ORAN_BERRY
		tr_moves PECK, GROWL, LEER, FURY_STRIKES
	tr_mon 15, SANDSHREW
		tr_moves SCRATCH, MUD_SLAP
	tr_mon 15, RATTATA
		tr_moves TACKLE, LEER, QUICK_ATTACK, HYPER_FANG
	tr_mon 17, EEVEE
		tr_moves TACKLE, LEER, MUD_SLAP, GROWL
	end_trainer


SECTION "BlueRival2Group", ROMX
BlueRival2Group:

	def_trainer_class BLUE_RIVAL2

	; Yellow RIVAL2 #1: SS Anne 2F
	def_trainer RIVAL2_SS_ANNE, "<RIVAL>"
	tr_mon 19, SPEAROW
		tr_moves PECK, GROWL, LEER, FURY_STRIKES
	tr_mon 16, RATTATA
		tr_moves TACKLE, LEER, QUICK_ATTACK, HYPER_FANG
	tr_mon 18, SANDSHREW
		tr_moves SCRATCH, MUD_SLAP, SLASH
	tr_mon 20, EEVEE @ SITRUS_BERRY
		tr_moves TACKLE, LEER, MUD_SLAP, GROWL
	end_trainer

	; Yellow RIVAL2 #2: Pokémon Tower 2F
	def_trainer RIVAL2_TOWER_JOLTEON, "<RIVAL>"
	tr_mon 25, FEAROW
		tr_moves GROWL, LEER, FURY_STRIKES, AERIAL_ACE
	tr_mon 23, SHELLDER
		tr_moves TACKLE, DEFENSE_CURL, SUPERSONIC, WHIRLPOOL
	tr_mon 22, VULPIX
		tr_moves EMBER, LEER, QUICK_ATTACK, ROAR
	tr_mon 20, SANDSHREW
		tr_moves SCRATCH, MUD_SLAP, SLASH
	tr_mon 25, EEVEE @ SITRUS_BERRY
		tr_moves LEER, MUD_SLAP, GROWL, QUICK_ATTACK
	end_trainer

	; Yellow RIVAL2 #3: Pokémon Tower 2F
	def_trainer RIVAL2_TOWER_FLAREON, "<RIVAL>"
	tr_mon 25, FEAROW
		tr_moves GROWL, LEER, FURY_STRIKES, AERIAL_ACE
	tr_mon 23, MAGNEMITE
		tr_moves TACKLE, SONIC_BOOM
	tr_mon 22, SHELLDER
		tr_moves TACKLE, DEFENSE_CURL, SUPERSONIC
	tr_mon 20, SANDSHREW
		tr_moves SCRATCH, MUD_SLAP, SLASH
	tr_mon 25, EEVEE @ SITRUS_BERRY
		tr_moves LEER, MUD_SLAP, GROWL, QUICK_ATTACK
	end_trainer

	; Yellow RIVAL2 #4: Pokémon Tower 2F
	def_trainer RIVAL2_TOWER_VAPOREON, "<RIVAL>"
	tr_mon 25, FEAROW
		tr_moves GROWL, LEER, FURY_STRIKES, AERIAL_ACE
	tr_mon 23, VULPIX
		tr_moves EMBER, LEER, QUICK_ATTACK, ROAR
	tr_mon 22, MAGNEMITE
		tr_moves TACKLE, SONIC_BOOM
	tr_mon 20, SANDSHREW
		tr_moves SCRATCH, MUD_SLAP, SLASH
	tr_mon 25, EEVEE @ SITRUS_BERRY
		tr_moves LEER, MUD_SLAP, GROWL, QUICK_ATTACK
	end_trainer

	; Yellow RIVAL2 #5: Silph Co. 7F
	def_trainer RIVAL2_SILPH_JOLTEON, "<RIVAL>"
	tr_mon 38, SANDSLASH
		tr_moves MUD_SLAP, SLASH, POISON_STING, SWIFT
	tr_mon 35, NINETALES
		tr_moves EMBER, LEER, QUICK_ATTACK, ROAR
	tr_mon 37, CLOYSTER
		tr_moves DEFENSE_CURL, SUPERSONIC, WHIRLPOOL, AURORA_BEAM
	tr_mon 35, KADABRA
		tr_moves CONFUSION, DISABLE, PSYBEAM, RECOVER
	tr_mon 40, JOLTEON @ SITRUS_BERRY
		tr_moves THUNDERSHOCK, MUD_SLAP, DOUBLE_KICK, PIN_MISSILE
	end_trainer

	; Yellow RIVAL2 #6: Silph Co. 7F
	def_trainer RIVAL2_SILPH_FLAREON, "<RIVAL>"
	tr_mon 38, SANDSLASH
		tr_moves MUD_SLAP, SLASH, POISON_STING, SWIFT
	tr_mon 35, CLOYSTER
		tr_moves DEFENSE_CURL, SUPERSONIC, WHIRLPOOL, AURORA_BEAM
	tr_mon 37, MAGNETON
		tr_moves TACKLE, SONIC_BOOM, THUNDERSHOCK, SUPERSONIC
	tr_mon 35, KADABRA
		tr_moves CONFUSION, DISABLE, PSYBEAM, RECOVER
	tr_mon 40, FLAREON @ SITRUS_BERRY
		tr_moves EMBER, MUD_SLAP, BITE, FIRE_SPIN
	end_trainer

	; Yellow RIVAL2 #7: Silph Co. 7F
	def_trainer RIVAL2_SILPH_VAPOREON, "<RIVAL>"
	tr_mon 38, SANDSLASH
		tr_moves MUD_SLAP, SLASH, POISON_STING, SWIFT
	tr_mon 35, MAGNETON
		tr_moves TACKLE, SONIC_BOOM, THUNDERSHOCK, SUPERSONIC
	tr_mon 37, NINETALES
		tr_moves EMBER, LEER, QUICK_ATTACK, ROAR
	tr_mon 35, KADABRA
		tr_moves CONFUSION, DISABLE, PSYBEAM, RECOVER
	tr_mon 40, VAPOREON @ SITRUS_BERRY
		tr_moves WATER_GUN, MUD_SLAP, BITE, AURORA_BEAM
	end_trainer

	; Yellow RIVAL2 #8: Route 22
	def_trainer RIVAL2_ROUTE22_JOLTEON, "<RIVAL>"
	tr_mon 47, SANDSLASH
		tr_moves SLASH, POISON_STING, SWIFT, FURY_STRIKES
	tr_mon 45, EXEGGCUTE
		tr_moves LEECH_SEED, STUN_SPORE, POISONPOWDER, SOLAR_BEAM
	tr_mon 45, NINETALES
		tr_moves EMBER, LEER, QUICK_ATTACK, ROAR
	tr_mon 47, CLOYSTER
		tr_moves DEFENSE_CURL, SUPERSONIC, WHIRLPOOL, AURORA_BEAM
	tr_mon 50, KADABRA
		tr_moves PSYBEAM, RECOVER, PSYCHIC_M, REFLECT
	tr_mon 53, JOLTEON @ SITRUS_BERRY
		tr_moves PIN_MISSILE, THUNDER_WAVE, AGILITY, THUNDER
	end_trainer

	; Yellow RIVAL2 #9: Route 22
	def_trainer RIVAL2_ROUTE22_FLAREON, "<RIVAL>"
	tr_mon 47, SANDSLASH
		tr_moves SLASH, POISON_STING, SWIFT, FURY_STRIKES
	tr_mon 45, EXEGGCUTE
		tr_moves LEECH_SEED, STUN_SPORE, POISONPOWDER, SOLAR_BEAM
	tr_mon 45, CLOYSTER
		tr_moves DEFENSE_CURL, SUPERSONIC, WHIRLPOOL, AURORA_BEAM
	tr_mon 47, MAGNETON
		tr_moves THUNDERSHOCK, SUPERSONIC, THUNDER_WAVE, SWIFT
	tr_mon 50, KADABRA
		tr_moves PSYBEAM, RECOVER, PSYCHIC_M, REFLECT
	tr_mon 53, FLAREON @ SITRUS_BERRY
		tr_moves FIRE_SPIN, ACID, LEER, FLAMETHROWER
	end_trainer

	; Yellow RIVAL2 #10: Route 22
	def_trainer RIVAL2_ROUTE22_VAPOREON, "<RIVAL>"
	tr_mon 47, SANDSLASH
		tr_moves SLASH, POISON_STING, SWIFT, FURY_STRIKES
	tr_mon 45, EXEGGCUTE
		tr_moves LEECH_SEED, STUN_SPORE, POISONPOWDER, SOLAR_BEAM
	tr_mon 45, MAGNETON
		tr_moves SONIC_BOOM, THUNDERSHOCK, SUPERSONIC, THUNDER_WAVE
	tr_mon 47, NINETALES
		tr_moves EMBER, LEER, QUICK_ATTACK, ROAR
	tr_mon 50, KADABRA
		tr_moves PSYBEAM, RECOVER, PSYCHIC_M, REFLECT
	tr_mon 53, VAPOREON @ SITRUS_BERRY
		tr_moves HAZE, BARRIER, HYDRO_PUMP
	end_trainer


SECTION "BlueChampionGroup", ROMX
BlueChampionGroup:

	def_trainer_class BLUE_CHAMPION

	; Yellow RIVAL3 #1: Champion's Room
	def_trainer CHAMPION_JOLTEON, "<RIVAL>"
	tr_mon 61, SANDSLASH @ SOFT_SAND
		tr_moves SLASH, POISON_STING, EARTHQUAKE, FURY_STRIKES
	tr_mon 59, ALAKAZAM @ TWISTEDSPOON
		tr_moves PSYBEAM, RECOVER, PSYCHIC_M, CALM_MIND
	tr_mon 61, EXEGGUTOR @ MIRACLE_SEED
		tr_moves FURY_STRIKES, HYPNOSIS, STOMP, LEECH_SEED
	tr_mon 61, CLOYSTER @ MYSTIC_WATER
		tr_moves ICE_BEAM, WHIRLPOOL, AURORA_BEAM, ICICLE_SPEAR
	tr_mon 63, NINETALES @ CHARCOAL
		tr_moves CONFUSE_RAY, LEER, QUICK_ATTACK, FIRE_SPIN
	tr_mon 65, JOLTEON @ LEFTOVERS
		tr_moves PIN_MISSILE, THUNDER_WAVE, QUICK_ATTACK, THUNDER
	end_trainer

	; Yellow RIVAL3 #2: Champion's Room
	def_trainer CHAMPION_FLAREON, "<RIVAL>"
	tr_mon 61, SANDSLASH @ SOFT_SAND
		tr_moves SLASH, POISON_STING, EARTHQUAKE, FURY_STRIKES
	tr_mon 59, ALAKAZAM @ TWISTEDSPOON
		tr_moves PSYBEAM, RECOVER, PSYCHIC_M, CALM_MIND
	tr_mon 61, EXEGGUTOR @ MIRACLE_SEED
		tr_moves FURY_STRIKES, HYPNOSIS, STOMP, LEECH_SEED
	tr_mon 61, MAGNETON @ MAGNET
		tr_moves THUNDERBOLT, THUNDER_WAVE, SWIFT, SCREECH
	tr_mon 63, CLOYSTER @ MYSTIC_WATER
		tr_moves ICE_BEAM, WHIRLPOOL, AURORA_BEAM, ICICLE_SPEAR
	tr_mon 65, FLAREON @ LEFTOVERS
		tr_moves FIRE_SPIN, REFLECT, QUICK_ATTACK, FLAMETHROWER
	end_trainer

	; Yellow RIVAL3 #3: Champion's Room
	def_trainer CHAMPION_VAPOREON, "<RIVAL>"
	tr_mon 61, SANDSLASH @ SOFT_SAND
		tr_moves SLASH, POISON_STING, EARTHQUAKE, FURY_STRIKES
	tr_mon 59, ALAKAZAM @ TWISTEDSPOON
		tr_moves PSYBEAM, RECOVER, PSYCHIC_M, CALM_MIND
	tr_mon 61, EXEGGUTOR @ MIRACLE_SEED
		tr_moves FURY_STRIKES, HYPNOSIS, STOMP, LEECH_SEED
	tr_mon 61, NINETALES @ CHARCOAL
		tr_moves CONFUSE_RAY, LEER, QUICK_ATTACK, FIRE_SPIN
	tr_mon 63, MAGNETON @ MAGNET
		tr_moves THUNDERBOLT, THUNDER_WAVE, SWIFT, SCREECH
	tr_mon 65, VAPOREON @ LEFTOVERS
		tr_moves AURORA_BEAM, HAZE, QUICK_ATTACK, HYDRO_PUMP
	end_trainer
