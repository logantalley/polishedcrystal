DEF __trainer_class__ = 0

MACRO trainerclass
	DEF \1 EQU __trainer_class__
	DEF __trainer_class__ += 1
	const_def 1
ENDM

; trainer class ids
; `trainerclass` indexes are for:
; - TrainerClassNames (see data/trainers/class_names.asm)
; - TrainerClassAttributes (see data/trainers/attributes.asm)
; - TrainerClassDVsAndPersonality (see data/trainers/dvs.asm)
; - TrainerGroups (see data/trainers/party_pointers.asm)
; - TrainerEncounterMusic (see data/trainers/encounter_music.asm)
; - TrainerPicPointers (see data/trainers/pic_pointers.asm)
; - TrainerPalettes (see data/trainers/palettes.asm)
; - BTTrainerClassSprites (see data/trainers/sprites.asm)
; - BTTrainerClassGenders (see data/trainers/genders.asm)
; trainer constants are indexes for the sub-tables of TrainerGroups (see data/trainers/parties.asm)
	trainerclass TRAINER_NONE
	const PHONECONTACT_MOM
	const PHONECONTACT_BIKESHOP
	const PHONECONTACT_BILL
	const PHONECONTACT_ELM
	const PHONECONTACT_LYRA
	const PHONECONTACT_BUENA
DEF NUM_NONTRAINER_PHONECONTACTS EQU const_value - 1

DEF CHRIS EQU __trainer_class__
	trainerclass CAL

DEF KRIS EQU __trainer_class__
	trainerclass CARRIE

DEF CRYS EQU __trainer_class__
	trainerclass JACKY

DEF BETA EQU __trainer_class__
	trainerclass EUNA

	trainerclass FALKNER

	trainerclass BUGSY

	trainerclass WHITNEY

	trainerclass MORTY

	trainerclass CHUCK

	trainerclass JASMINE

	trainerclass PRYCE

	trainerclass CLAIR

	trainerclass WILL

	trainerclass KOGA

	trainerclass BRUNO

	trainerclass KAREN

	trainerclass CHAMPION

	trainerclass BROCK

	trainerclass MISTY

	trainerclass LT_SURGE

	trainerclass ERIKA

	trainerclass JANINE

	trainerclass SABRINA

	trainerclass BLAINE

	trainerclass BLUE

	trainerclass RED

	trainerclass LEAF

	trainerclass RIVAL0

	trainerclass RIVAL1
	const RIVAL1_4
	const RIVAL1_5
	const RIVAL1_6
	const RIVAL1_7
	const RIVAL1_8
	const RIVAL1_9
	const RIVAL1_10
	const RIVAL1_11
	const RIVAL1_12
	const RIVAL1_13
	const RIVAL1_14
	const RIVAL1_15

	trainerclass RIVAL2

	trainerclass LYRA1
	const LYRA1_1
	const LYRA1_2
	const LYRA1_3
	const LYRA1_4
	const LYRA1_5
	const LYRA1_6
	const LYRA1_7
	const LYRA1_8
	const LYRA1_9
	const LYRA1_10
	const LYRA1_11
	const LYRA1_12

	trainerclass LYRA2

	trainerclass YOUNGSTER
	const REGIS
	const JIMMY
	const YOUNGSTER_ROBBY
	const GENE
	const ANDY
	const BRENT
	const CHAD
	const COREY
	const OWEN
	const JASON
	const ALFIE
	const DALE
	const DEREK
	const DREW

	trainerclass BUG_CATCHER
	const BUG_CATCHER_TROY
	const VERN
	const WYATT
	const BEN
	const CALVIN
	const DAN
	const JOEY
	const DILLON
	const EDDIE
	const GREG
	const JOSH
	const KENT
	const RICK
	const BUG_CATCHER_DOUG
	const SAMMY

	trainerclass CAMPER
	const TODD1
	const TODD2
	const TODD3
	const TODD4
	const TODD5
	const ROLAND
	const IVAN
	const BARRY
	const LLOYD
	const DEAN
	const SID
	const TED
	const JOHN
	const JERRY
	const SPENCER
	const QUENTIN
	const GRANT ; custom pal
	const CRAIG
	const FELIX
	const TANNER
	const CLARK
	const PEDRO
	const AMOS

	trainerclass PICNICKER
	const LIZ1
	const LIZ2
	const LIZ3
	const LIZ4
	const LIZ5
	const GINA1
	const GINA2
	const GINA3
	const GINA4
	const GINA5
	const ERIN1
	const ERIN2
	const ERIN3
	const TIFFANY1
	const TIFFANY2
	const TIFFANY3
	const TIFFANY4
	const KIM
	const CINDY
	const HOPE
	const SHARON
	const DEBRA
	const HEIDI
	const EDNA
	const TANYA
	const LILY
	const PIPER
	const GINGER
	const CHEYENNE
	const ADRIAN
	const ZANE

	trainerclass TWINS
	const AMYANDMIMI1
	const AMYANDMIMI2
	const ANNANDANNE1
	const ANNANDANNE2
	const JOANDZOE1
	const JOANDZOE2
	const MEGANDPEG1
	const MEGANDPEG2
	const LEAANDPIA1
	const LEAANDPIA2
	const DAYANDDANI1
	const DAYANDDANI2
	const KAYANDTIA1
	const KAYANDTIA2

	trainerclass FISHER
	const YURI
	const ZEKE
	const KYLE
	const MARTIN
	const STEPHEN
	const BARNEY
	const MURPHY
	const LIAM
	const ARNOLD
	const GIDEON
	const KYLER

	trainerclass BIRD_KEEPER
	const PERRY
	const BRET
	const BIRD_KEEPER_DAN
	const BIRD_KEEPER_JOEY
	const BIRD_KEEPER_DILLON
	const BIRD_KEEPER_EDDIE
	const BIRD_KEEPER_GREG
	const BORIS
	const BOB
	const BIRD_KEEPER_KENT
	const BERT
	const BIRD_KEEPER_RICK
	const BIRD_KEEPER_DOUG
	const ROY
	const BIRD_KEEPER_JOSH
	const BIRD_KEEPER_SAMMY
	const BIRD_KEEPER_ROBBY

	trainerclass HIKER
	const MARCOS
	const HIKER_COREY
	const HIKER_DALE
	const HIKER_DEREK
	const HIKER_DREW
	const CLARKE
	const JIM
	const EARL
	const FLOYD
	const GLEN
	const EOIN
	const SEAMUS
	const HANK
	const IRA

	trainerclass GRUNTM
	const GRUNTM_EDDIE
	const GRUNTM_GREG
	const GRUNTM_JOSH
	const GRUNTM_KENT
	const GRUNTM_RICK
	const GRUNT
	const GRUNTM_DOUG
	const GRUNTM_SAMMY
	const GRUNTM_ROBBY
	const GRUNTM_GENE
	const GRUNTM_ANDY
	const GRUNTM_BRENT
	const GRUNTM_CHAD
	const GRUNTM_COREY
	const GRUNTM_DALE
	const GRUNTM_DEREK
	const GRUNTM_DREW
	const GRUNTM_EARL
	const GRUNTM_FLOYD
	const GRUNTM_GLEN
	const GRUNTM_HANK
	const GRUNTM_IRA
	const JACK
	const JEFF
	const KIRK
	const LANE
	const GRUNTM_LOU
	const MARCO
	const MILO
	const GRUNTM_NED
	const GRUNTM_NOLAN
	const OTTO
	const GRUNTM_PAUL
	const QUINN
	const GRUNTM_RAY
	const REED
	const ROD
	const GRUNTM_ROSS
	const RUSS
	const SETH
	const SHANE
	const STAN
	const GRUNTM_TED
	const TIM
	const TONY

	trainerclass GRUNTF

	trainerclass POKEFANM
	const DEREK1
	const DEREK2
	const DEREK3
	const WILLIAM
	const ROBERT
	const JOSHUA
	const CARTER
	const TREVOR
	const BRANDON
	const JEREMY
	const COLIN
	const ALEX
	const REX
	const ALLAN

	trainerclass POKEFANF
	const BEVERLY1
	const BEVERLY2
	const BEVERLY3
	const RUTH
	const GEORGIA
	const JAIME ; custom pal
	const BOONE
	const ELEANOR

	trainerclass OFFICERM
	const KEITH
	const DIRK

	trainerclass OFFICERF
	const JAMIE
	const MARA
	const JENNY

	trainerclass NURSE
	const BEATRICE
	const KEIKO
	const JOY
	const WINIFRED

	trainerclass POKEMANIAC
	const POKEMANIAC_DREW
	const POKEMANIAC_EARL
	const POKEMANIAC_FLOYD
	const POKEMANIAC_GLEN
	const POKEMANIAC_HANK
	const POKEMANIAC_IRA
	const POKEMANIAC_JACK

	trainerclass COSPLAYER
	const CLARA
	const CHLOE
	const BROOKE
	const KUROKO
	const LYRIC

	trainerclass SUPER_NERD
	const JOVAN
	const MIGUEL
	const SAM
	const TYRONE
	const KARL
	const SUPER_NERD_LYLE
	const SUPER_NERD_MITCH
	const NEIL
	const ORSON
	const PHIL
	const SUPER_NERD_ROY
	const TAD

	trainerclass LASS
	const FERN
	const GWEN
	const LASS_HOLLY
	const JENNIFER
	const MIRIAM
	const IRIS
	const IDA
	const LASS_JOY
	const ELLEN
	const LAURA
	const KATE
	const LASS_LILY
	const MEADOW
	const MONA
	const NORA
	const ORA
	const MICHELLE
	const PIA
	const ROSE

	trainerclass BEAUTY
	const JULIA
	const DEE
	const BEAUTY_EVE
	const FAYE
	const GAIL
	const BEAUTY_HOPE
	const IVY
	const BEAUTY_JILL
	const BEAUTY_KIM
	const LOLA
	const MAE
	const NELL
	const OPAL
	const PEG
	const RAE

	trainerclass BUG_MANIAC
	const LOU
	const ROB
	const ED
	const DOUG
	const DANE
	const DION
	const STACEY
	const ELLIS
	const ABNER
	const KENTA
	const ROBBY
	const PIERRE
	const DYLAN
	const KAI

	trainerclass RUIN_MANIAC
	const JONES
	const LELAND
	const PETRY
	const GLYN
	const SMILTE

	trainerclass FIREBREATHER
	const OTIS
	const DICK
	const NED
	const BURT
	const BILL
	const WALT
	const RAY
	const LYLE
	const JAY
	const OLEG
	const TALA
	const CYD

	trainerclass JUGGLER
	const DAVE
	const ERNIE
	const FRED
	const GIL
	const HAL
	const JUGGLER_IVAN
	const JUGGLER_JAY
	const KEN
;	const IRWIN2
;	const IRWIN3
;	const IRWIN4
	const FRITZ
	const HORTON

	trainerclass SCHOOLBOY
	const JACK1
	const JACK2
	const JACK3
	const JACK4
	const JACK5
	const ALAN1
	const ALAN2
	const ALAN3
	const ALAN4
	const ALAN5
	const CHAD1
	const CHAD2
	const CHAD3
	const CHAD4
	const CHAD5
	const KIPP
	const JOHNNY
	const DANNY
	const TOMMY
	const DUDLEY
	const JOE
	const BILLY
	const NATE
	const RICKY
	const SHERMAN
	const SCHOOLBOY_CONNOR
	const TORIN
	const TRAVIS

	trainerclass SCHOOLGIRL
	const MOLLY
	const ELIZA
	const FAITH
	const SARAH
	const ISABEL
	const IMOGEN ; custom pal

	trainerclass PSYCHIC_T
	const LEON
	const JARED
	const FRANKLIN
	const PSYCHIC_T_DAN

	trainerclass HEX_MANIAC
	const TAMARA
	const ASHLEY
	const AMY
	const LUNA
	const NATALIE
	const VIVIAN
	const ESTHER
	const MATILDA
	const BETHANY
	const CORYN

	trainerclass SAGE
	const CHOW
	const NICO
	const JIN
	const TROY
	const JEFFREY
	const PING
	const EDMOND
	const NEAL

	trainerclass MEDIUM
	const MARTHA
	const GRACE
	const REBECCA
	const DORIS

	trainerclass KIMONO_GIRL
	const NAOKO
	const SAYO ; custom pal
	const ZUKI ; custom pal
	const KUNI ; custom pal
	const MIKI ; custom pal
	const MAKO ; custom pal
	const AMI ; custom pal
	const MINA ; custom pal

	trainerclass ELDER
	const LI
	const GAKU ; custom pal
	const MASA ; custom pal
	const KOJI ; custom pal

	trainerclass SR_AND_JR
	const JOANDCATH1
	const JOANDCATH2
	const IVYANDAMY1
	const IVYANDAMY2
	const BEAANDMAY1
	const BEAANDMAY2

	trainerclass COUPLE
	const GAILANDELI1
	const GAILANDELI2
	const DUFFANDEDA1
	const DUFFANDEDA2
	const FOXANDRAE1
	const FOXANDRAE2
	const MOEANDLULU1
	const MOEANDLULU2
	const VICANDTARA1
	const VICANDTARA2
	const TIMANDSUE1
	const TIMANDSUE2
	const JOEANDJO1 ; custom pal
	const JOEANDJO2 ; custom pal
	const ERIKANDSARA1
	const ERIKANDSARA2

	trainerclass GENTLEMAN
	const GENTLEMAN_DEAN
	const ELI
	const GREGORY
	const GENTLEMAN_FRITZ
	const GUS

	trainerclass RICH_BOY
	const WINSTON
	const GERALD
	const IRVING
	const TOBIN ; custom pal

	trainerclass LADY
	const JESSICA

	trainerclass BREEDER
	const JULIE
	const THERESA
	const JODY
	const CARLENE
	const SOPHIE
	const BRENDA

	trainerclass BAKER
	const CHELSIE
	const SHARYN
	const MARGARET
	const OLGA

	trainerclass COWGIRL
	const ANNIE
	const APRIL
	const DANIELA

	trainerclass SAILOR
	const HUGO
	const IKE
	const JUDE
	const SAILOR_KYLE
	const SAILOR_LLOYD
	const SAILOR_MAX
	const NOEL
	const SAILOR_OWEN

	trainerclass SWIMMERM
	const SWIMMERM_OTTO
	const TUCKER
	const JEROME
	const HAROLD
	const SWIMMERM_PAUL
	const SWIMMERM_QUINN
	const SWIMMERM_RAY
	const SWIMMERM_REED
	const FRANKIE
	const LUIS
	const ELMO
	const ESTEBAN
	const DUANE
	const TYSON
	const SWIMMERM_ROD

	trainerclass SWIMMERF
	const ELAINE
	const PAULA
	const KAYLEE
	const SUSIE
	const DENISE
	const KARA
	const WENDY
	const MARY
	const DAWN
	const NICOLE
	const LORI
	const NIKKI
	const DIANA
	const BRIANA
	const VIOLA
	const KATIE ; custom pal
	const JILL
	const LISA
	const ALISON
	const STEPHANIE
	const CAROLINE
	const NATALIA
	const BARBARA
	const SALLY
	const TARA ; custom pal
	const MAYU
	const LEONA
	const CHELAN
	const KENDRA
	const WODA
	const RACHEL ; custom pal
	const MARINA ; custom pal

	trainerclass BURGLAR
	const CLIFF
	const BURGLAR_DAVE
	const BURGLAR_ERNIE
	const BURGLAR_FRED
	const BURGLAR_GIL
	const BURGLAR_HAL
	const BURGLAR_IVAN
	const BURGLAR_JAY
	const BURGLAR_KEN

	trainerclass PI
	const LOOKER

	trainerclass SCIENTIST
	const SCIENTIST_HUGO
	const SCIENTIST_IKE
	const SCIENTIST_JUDE
	const SCIENTIST_KYLE
	const SCIENTIST_LLOYD
	const SCIENTIST_MAX
	const SCIENTIST_NOEL
	const SCIENTIST_OWEN
	const PAT
	const RUDY
	const SAUL
	const SCIENTIST_TROY
	const BRAYDON

	trainerclass ROCKET_SCIENTIST
	const ROSS
	const MITCH
	const JED
	const MARC
	const RICH

	trainerclass BOARDER
	const RONALD
	const BRAD
	const DOUGLAS
	const SHAUN
	const BRYCE
	const STEFAN
	const MAX

	trainerclass SKIER
	const ROXANNE
	const CLARISSA
	const CADY
	const MARIA
	const BECKY

	trainerclass BLACKBELT_T
	const BLACKBELT_T_TROY
	const BLACKBELT_T_VERN
	const BLACKBELT_T_WYATT
	const BLACKBELT_T_BEN
	const BLACKBELT_T_CALVIN
	const BLACKBELT_T_DAN
	const BLACKBELT_T_JOEY
	const BLACKBELT_T_DILLON
	const BLACKBELT_T_EDDIE
;	const KENJI2
;	const KENJI3
	const YOSHI
	const LAO
	const NOB
	const LUNG
	const WAI
	const INIGO
	const MANFORD
	const ANDER
	const TAKEO
	const RYLAN

	trainerclass BATTLE_GIRL
	const SUBARU
	const DIANE
	const KAGAMI
	const NOZOMI
	const RONDA
	const PADMA
	const EMY
	const SASHA
	const MEI

	trainerclass DRAGON_TAMER
	const PAUL
	const DARIN
	const ADAM
	const ERICK
	const KAZU
	const AEGON

	trainerclass ENGINEER
	const ENGINEER_WYATT
	const BERNIE
	const CAMDEN

	trainerclass TEACHER_F
	const COLETTE
	const HILLARY ; custom pal
	const SHIRLEY
	const KATHRYN
	const CLARICE
	const SERENA

	trainerclass TEACHER_M
	const NOLAN

	trainerclass GUITARISTM
	const VINCENT
	const GUITARISTM_REX

	trainerclass GUITARISTF
	const JANET
	const MORGAN
	const RITSUKO
	const WANDA
	const JACLYN

	trainerclass BIKER
	const BIKER_SAMMY
	const BIKER_ROBBY
	const BIKER_GENE
	const BIKER_ANDY
	const BIKER_BRENT
	const BIKER_CHAD
	const BIKER_COREY
	const REILLY
	const JOEL
	const GLENN
	const BIKER_DALE
	const JACOB
	const BIKER_DEREK
	const BIKER_DREW
	const BIKER_EARL

	trainerclass ROUGHNECK
	const ROUGHNECK_PHIL
	const ROUGHNECK_ROY
	const ROUGHNECK_SAM
	const BRIAN
	const THERON
	const MARKEY
	const ROUGHNECK_TAD
	const UGO
	const VAN

	trainerclass TAMER
	const TAMER_GLEN
	const TAMER_HANK
	const TAMER_IRA
	const TAMER_JACK
	const TAMER_JEFF
	const TAMER_KIRK

	trainerclass ARTIST
	const REINA
	const ALINA
	const MARLENE
	const RIN

	trainerclass AROMA_LADY
	const DAHLIA
	const BRYONY
	const HEATHER
	const HOLLY
	const PEONY

	trainerclass SOLDIER

	trainerclass WAITER
	const DAVID

	trainerclass WAITRESS

	trainerclass SIGHTSEERM
	const JASKA
	const BLAISE
	const GARETH
	const CHESTER
	const HARI

	trainerclass SIGHTSEERF
	const ROSIE
	const KAMILA
	const NOELLE
	const PILAR
	const LENIE

	trainerclass SIGHTSEERS
	const LIANDSU1
	const LIANDSU2
	const CYANDVI1
	const CYANDVI2

	trainerclass COOLTRAINERM
	const COOLTRAINERM_MITCH
	const COOLTRAINERM_NEIL
	const COOLTRAINERM_ORSON
	const COOLTRAINERM_PHIL
	const COOLTRAINERM_ROY
	const COOLTRAINERM_SAM
	const COOLTRAINERM_TAD
	const COOLTRAINERM_UGO
	const COOLTRAINERM_VAN
	const WADE

	trainerclass COOLTRAINERF
	const VAL
	const BREE
	const CLEO
	const DOT
	const EDIE
	const COOLTRAINERF_FERN
	const COOLTRAINERF_GWEN
	const COOLTRAINERF_HOLLY

	trainerclass ACE_DUO
	const ELANANDIDA1
	const ELANANDIDA2
	const ARAANDBELA1
	const ARAANDBELA2
	const THOMANDKAE1
	const THOMANDKAE2
	const ZACANDJEN1
	const ZACANDJEN2
	const JAKEANDBRI1
	const JAKEANDBRI2
	const DANANDCARA1
	const DANANDCARA2

	trainerclass VETERANM
	const MATT
	const REMY
	const BARKHORN
	const EN

	trainerclass VETERANF
	const JOANNE
	const JONET
	const LITVYAK
	const MADOKA

	trainerclass PROTON
	const PROTON1
	const PROTON2

	trainerclass PETREL
	const PETREL1
	const PETREL2

	trainerclass ARCHER
	const ARCHER1
	const ARCHER2

	trainerclass ARIANA
	const ARIANA1
	const ARIANA2

	trainerclass GIOVANNI
	const GIOVANNI_HIDEOUT
	const GIOVANNI_SILPH
	const GIOVANNI_GYM

	trainerclass PROF_OAK

	trainerclass PROF_ELM

	trainerclass PROF_IVY

	trainerclass MYSTICALMAN
	const EUSINE

	trainerclass KARATE_KING
	const KIYO

	trainerclass TOWERTYCOON

	trainerclass FACTORYHEAD

	trainerclass JESSIE_JAMES
	const JESSIE_JAMES_MT_MOON
	const JESSIE_JAMES_HIDEOUT
	const JESSIE_JAMES_TOWER
	const JESSIE_JAMES_SILPH

	trainerclass LORELEI

	trainerclass AGATHA

	trainerclass STEVEN

	trainerclass CYNTHIA

	trainerclass INVER

	trainerclass CHERYL

	trainerclass RILEY

	trainerclass BUCK

	trainerclass MARLEY

	trainerclass MIRA

	trainerclass ANABEL

	trainerclass DARACH

	trainerclass CAITLIN

	trainerclass CANDELA

	trainerclass BLANCHE

	trainerclass SPARK_T

	trainerclass FLANNERY

	trainerclass MAYLENE

	trainerclass MARLON

	trainerclass VALERIE

	trainerclass KUKUI

	trainerclass PIERS

	trainerclass LARRY

	trainerclass VICTOR  ; 8e

	trainerclass BILL_T

	trainerclass YELLOW

	trainerclass WALKER

	trainerclass IMAKUNI

	trainerclass LAWRENCE

	trainerclass REI

	trainerclass FIREBREATHER_ASHES

; Yellow classes

	trainerclass JR_TRAINER_M
	const JR_TRAINER_M_ROBBY
	const JR_TRAINER_M_GENE
	const JR_TRAINER_M_ANDY
	const JR_TRAINER_M_BRENT
	const JR_TRAINER_M_CHAD
	const JR_TRAINER_M_COREY
	const JR_TRAINER_M_DALE
	const JR_TRAINER_M_DEREK
	const JR_TRAINER_M_DREW
	const JR_TRAINER_M_EARL

	trainerclass JR_TRAINER_F
	const CRISSY
	const HALEY
	const ANN
	const DANA
	const JR_TRAINER_F_IRIS
	const RELI
	const ALI
	const JR_TRAINER_F_ELLEN
	const KAY
	const LEA
	const MIA
	const NINA
	const OLIVE
	const PAM
	const RITA
	const SUE
	const TINA
	const UNA
	const VERA
	const JR_TRAINER_F_WENDY
	const YOKO
	const ZOE
	const JR_TRAINER_F_AMY
	const BETH
	const CARA

	trainerclass CHANNELER
	const CHANNELER_KATE
	const CHANNELER_LILY
	const CHANNELER_MONA
	const CHANNELER_NORA
	const CHANNELER_ORA
	const CHANNELER_PIA
	const CHANNELER_ROSE
	const SKY
	const CHANNELER_TARA
	const UMA
	const VIV
	const WILLA
	const ABBY
	const BONNIE
	const CELIA
	const DAISY
	const ELSA
	const FLORA
	const CHANNELER_GRACE
	const HAZEL
	const IRENE
	const JUNE
	const CHANNELER_KARA
	const LARA

	trainerclass GAMBLER
	const GAMBLER_NOLAN
	const GAMBLER_OTTO
	const GAMBLER_PAUL
	const GAMBLER_QUINN
	const GAMBLER_RAY
	const GAMBLER_REED
	const GAMBLER_ROD

	trainerclass BLUE_RIVAL1
	const RIVAL1_OAKS_LAB
	const RIVAL1_ROUTE_22
	const RIVAL1_CERULEAN

	trainerclass BLUE_RIVAL2
	const RIVAL2_SS_ANNE
	const RIVAL2_TOWER_JOLTEON
	const RIVAL2_TOWER_FLAREON
	const RIVAL2_TOWER_VAPOREON
	const RIVAL2_SILPH_JOLTEON
	const RIVAL2_SILPH_FLAREON
	const RIVAL2_SILPH_VAPOREON
	const RIVAL2_ROUTE22_JOLTEON
	const RIVAL2_ROUTE22_FLAREON
	const RIVAL2_ROUTE22_VAPOREON

	trainerclass BLUE_CHAMPION
	const CHAMPION_JOLTEON
	const CHAMPION_FLAREON
	const CHAMPION_VAPOREON

DEF NUM_TRAINER_CLASSES EQU __trainer_class__ - 1

	trainerclass OMASTAR_FOSSIL

	trainerclass KABUTOPS_FOSSIL

	trainerclass AERODACTYL_FOSSIL

	trainerclass CUBONE_ARMOR

	trainerclass METEORITE

	trainerclass SILHOUETTE

DEF NUM_TRAINER_CLASS_PICS EQU __trainer_class__ - 1

DEF __trainer_pal__ = 0

MACRO trainerpal
	DEF TRAINERPAL_\1 = __trainer_pal__
	DEF __trainer_pal__ += 1
ENDM

	trainerpal NONE

; kimono girls
	trainerpal SAYO
	trainerpal ZUKI
	trainerpal KUNI
	trainerpal MIKI
	trainerpal MAKO
	trainerpal AMI
	trainerpal MINA

; elders (wise trio)
	trainerpal GAKU
	trainerpal MASA
	trainerpal KOJI

; bikers (kanto pokemon federation)
	trainerpal BIKER_DWAYNE
	trainerpal BIKER_HARRIS
	trainerpal BIKER_ZEKE

; dark-skinned or tanned trainers
	trainerpal DARK_CAMPER
	trainerpal DARK_BIRD_KEEPER
	trainerpal DARK_POKEFANF
	trainerpal DARK_LASS
	trainerpal DARK_BEAUTY
	trainerpal DARK_SCHOOLGIRL
	trainerpal DARK_COUPLE
	trainerpal DARK_RICH_BOY
	trainerpal DARK_SAILOR
	trainerpal DARK_SWIMMERM
	trainerpal DARK_SWIMMERF
	trainerpal DARK_SCIENTIST
	trainerpal DARK_TEACHER_F
	trainerpal DARK_GUITARIST_M

DEF NUM_TRAINER_PALS EQU __trainer_pal__ - 1
