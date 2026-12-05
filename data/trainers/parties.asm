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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Falkner"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "BugsyGroup", ROMX
BugsyGroup:

	def_trainer_class BUGSY
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Bugsy"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "WhitneyGroup", ROMX
WhitneyGroup:

	def_trainer_class WHITNEY
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Whitney"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "MortyGroup", ROMX
MortyGroup:

	def_trainer_class MORTY
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Morty"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "ChuckGroup", ROMX
ChuckGroup:

	def_trainer_class CHUCK
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Chuck"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "JasmineGroup", ROMX
JasmineGroup:

	def_trainer_class JASMINE
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Jasmine"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "PryceGroup", ROMX
PryceGroup:

	def_trainer_class PRYCE
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Pryce"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "ClairGroup", ROMX
ClairGroup:

	def_trainer_class CLAIR
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Clair"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "WillGroup", ROMX
WillGroup:

	def_trainer_class WILL
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Will"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Karen"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Janine"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Blue"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "RedGroup", ROMX
RedGroup:

	def_trainer_class RED
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Red"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "LeafGroup", ROMX
LeafGroup:

	def_trainer_class LEAF
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Green"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "Rival0Group", ROMX
Rival0Group:

	def_trainer_class RIVAL0
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "boy"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "Rival1Group", ROMX
Rival1Group:

	; For EV spreads, keep continuity until pre-E4 (need Surf to lose EVs).
	def_trainer_class RIVAL1
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "Rival2Group", ROMX
Rival2Group:

	def_trainer_class RIVAL2
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "<RIVAL>"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "Lyra1Group", ROMX
Lyra1Group:

	def_trainer_class LYRA1
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "Lyra2Group", ROMX
Lyra2Group:

	def_trainer_class LYRA2
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Lyra"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "PicnickerGroup", ROMX
PicnickerGroup:

	def_trainer_class PICNICKER
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "TwinsGroup", ROMX
TwinsGroup:

	def_trainer_class TWINS
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Grunt"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "PokefanMGroup", ROMX
PokefanMGroup:

	def_trainer_class POKEFANM
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "PokefanFGroup", ROMX
PokefanFGroup:

	def_trainer_class POKEFANF
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "NurseGroup", ROMX
NurseGroup:

	def_trainer_class NURSE
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "RuinManiacGroup", ROMX
RuinManiacGroup:

	def_trainer_class RUIN_MANIAC
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "FirebreatherGroup", ROMX
FirebreatherGroup:

	def_trainer_class FIREBREATHER
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "SchoolgirlGroup", ROMX
SchoolgirlGroup:

	def_trainer_class SCHOOLGIRL
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "SageGroup", ROMX
SageGroup:

	def_trainer_class SAGE
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "MediumGroup", ROMX
MediumGroup:

	def_trainer_class MEDIUM
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "KimonoGirlGroup", ROMX
KimonoGirlGroup:

	def_trainer_class KIMONO_GIRL
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "ElderGroup", ROMX
ElderGroup:

	def_trainer_class ELDER
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "SrAndJrGroup", ROMX
SrAndJrGroup:

	def_trainer_class SR_AND_JR
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "CoupleGroup", ROMX
CoupleGroup:

	def_trainer_class COUPLE
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "LadyGroup", ROMX
LadyGroup:

	def_trainer_class LADY
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "BreederGroup", ROMX
BreederGroup:

	def_trainer_class BREEDER
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "BakerGroup", ROMX
BakerGroup:

	def_trainer_class BAKER
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "CowgirlGroup", ROMX
CowgirlGroup:

	def_trainer_class COWGIRL
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "BoarderGroup", ROMX
BoarderGroup:

	def_trainer_class BOARDER
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "SkierGroup", ROMX
SkierGroup:

	def_trainer_class SKIER
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "DragonTamerGroup", ROMX
DragonTamerGroup:

	def_trainer_class DRAGON_TAMER
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "TeacherMGroup", ROMX
TeacherMGroup:

	def_trainer_class TEACHER_M
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "AromaLadyGroup", ROMX
AromaLadyGroup:

	def_trainer_class AROMA_LADY
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "SoldierGroup", ROMX
SoldierGroup:

	def_trainer_class SOLDIER
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "WaiterGroup", ROMX
WaiterGroup:

	def_trainer_class WAITER
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "WaitressGroup", ROMX
WaitressGroup:

	def_trainer_class WAITRESS
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "SightseerMGroup", ROMX
SightseerMGroup:

	def_trainer_class SIGHTSEERM
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "SightseerFGroup", ROMX
SightseerFGroup:

	def_trainer_class SIGHTSEERF
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "SightseersGroup", ROMX
SightseersGroup:

	def_trainer_class SIGHTSEERS
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "VeteranMGroup", ROMX
VeteranMGroup:

	def_trainer_class VETERANM
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "VeteranFGroup", ROMX
VeteranFGroup:

	def_trainer_class VETERANF
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "ProtonGroup", ROMX
ProtonGroup:

	def_trainer_class PROTON
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "PetrelGroup", ROMX
PetrelGroup:

	def_trainer_class PETREL
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "ArcherGroup", ROMX
ArcherGroup:

	def_trainer_class ARCHER
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "ArianaGroup", ROMX
ArianaGroup:

	def_trainer_class ARIANA
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Elm"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "ProfIvyGroup", ROMX
ProfIvyGroup:

	def_trainer_class PROF_IVY
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Ivy"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "MysticalmanGroup", ROMX
MysticalmanGroup:

	def_trainer_class MYSTICALMAN
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "KarateKingGroup", ROMX
KarateKingGroup:

	def_trainer_class KARATE_KING
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "TowerTycoonGroup", ROMX
TowerTycoonGroup:

	; unused
	def_trainer_class TOWERTYCOON
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Palmer"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "FactoryHeadGroup", ROMX
FactoryHeadGroup:

	def_trainer_class FACTORYHEAD
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Thorton"
	tr_mon 5, MAGIKARP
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
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Steven"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "CynthiaGroup", ROMX
CynthiaGroup:

	def_trainer_class CYNTHIA
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Cynthia"
	tr_mon 5, MAGIKARP
	end_trainer

INCLUDE "data/trainers/psychic_inver.asm"


SECTION "CherylGroup", ROMX
CherylGroup:

	def_trainer_class CHERYL
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Cheryl"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "RileyGroup", ROMX
RileyGroup:

	def_trainer_class RILEY
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Riley"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "BuckGroup", ROMX
BuckGroup:

	def_trainer_class BUCK
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Buck"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "MarleyGroup", ROMX
MarleyGroup:

	def_trainer_class MARLEY
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Marley"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "MiraGroup", ROMX
MiraGroup:

	def_trainer_class MIRA
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Mira"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "AnabelGroup", ROMX
AnabelGroup:

	def_trainer_class ANABEL
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Anabel"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "DarachGroup", ROMX
DarachGroup:

	def_trainer_class DARACH
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Darach"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "CaitlinGroup", ROMX
CaitlinGroup:

	def_trainer_class CAITLIN
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Caitlin"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "CandelaGroup", ROMX
CandelaGroup:

	def_trainer_class CANDELA
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Candela"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "BlancheGroup", ROMX
BlancheGroup:

	def_trainer_class BLANCHE
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Blanche"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "SparkGroup", ROMX
SparkGroup:

	def_trainer_class SPARK_T
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Spark"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "FlanneryGroup", ROMX
FlanneryGroup:

	def_trainer_class FLANNERY
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Flannery"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "MayleneGroup", ROMX
MayleneGroup:

	def_trainer_class MAYLENE
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Maylene"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "MarlonGroup", ROMX
MarlonGroup:

	def_trainer_class MARLON
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Marlon"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "ValerieGroup", ROMX
ValerieGroup:

	def_trainer_class VALERIE
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Valerie"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "KukuiGroup", ROMX
KukuiGroup:

	def_trainer_class KUKUI
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Kukui"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "PiersGroup", ROMX
PiersGroup:

	def_trainer_class PIERS
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Piers"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "LarryGroup", ROMX
LarryGroup:

	def_trainer_class LARRY
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Larry"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "VictorGroup", ROMX
VictorGroup:

	def_trainer_class VICTOR
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Victor"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "BillGroup", ROMX
BillGroup:

	def_trainer_class BILL_T
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Bill"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "YellowGroup", ROMX
YellowGroup:

	def_trainer_class YELLOW
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Yellow"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "WalkerGroup", ROMX
WalkerGroup:

	def_trainer_class WALKER
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Walker"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "ImakuniGroup", ROMX
ImakuniGroup:

	def_trainer_class IMAKUNI
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Imakuni"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "LawrenceGroup", ROMX
LawrenceGroup:

	def_trainer_class LAWRENCE
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Lawrence"
	tr_mon 5, MAGIKARP
	end_trainer



SECTION "ReiGroup", ROMX
ReiGroup:

	def_trainer_class REI
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "Maiden Rei"
	tr_mon 5, MAGIKARP
	end_trainer



	def_trainer_class FIREBREATHER_ASHES
	; not used by Yellow content: one placeholder party keeps the class valid
	def_trainer 1, "?"
	tr_mon 5, MAGIKARP
	end_trainer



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
