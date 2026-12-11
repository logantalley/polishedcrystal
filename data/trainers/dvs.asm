TrainerClassDVsAndPersonality:
; entries correspond to trainer classes (see constants/trainer_constants.asm)
	table_width 5
	;  EVs  HP   Def  SAt
	;  *    Atk  Spe  SDf  Gender
	db 252, PERFECT_DVS,   MALE   ; cal
	db 252, PERFECT_DVS,   FEMALE ; carrie
	db 252, PERFECT_DVS,   MALE   ; jacky
	db 252, PERFECT_DVS,   FEMALE ; euna
	db 252, $BB, $BB, $BB, MALE   ; falkner
	db 252, $BB, $BB, $BB, MALE   ; bugsy
	db 252, $CC, $CC, $CC, FEMALE ; whitney
	db 252, $CC, $CC, $CC, MALE   ; morty
	db 252, $DD, $DD, $DD, MALE   ; chuck
	db 252, $DD, $DD, $DD, FEMALE ; jasmine
	db 252, $EE, $EE, $EE, MALE   ; pryce
	db 252, $EE, $EE, $EE, FEMALE ; clair
	db 252, PERFECT_DVS,   MALE   ; will
	db   0, $89, $88, $88, MALE   ; koga
	db   0, $89, $88, $88, MALE   ; bruno
	db 252, PERFECT_DVS,   FEMALE ; karen
	db   0, $89, $88, $88, MALE   ; champion
	db   0, $89, $88, $88, MALE   ; brock
	db   0, $89, $88, $88, FEMALE ; misty
	db   0, $89, $88, $88, MALE   ; lt surge
	db   0, $89, $88, $88, FEMALE ; erika
	db 252, PERFECT_DVS,   FEMALE ; janine
	db   0, $89, $88, $88, FEMALE ; sabrina
	db   0, $89, $88, $88, MALE   ; blaine
	db 252, PERFECT_DVS,   MALE   ; blue
	db 252, PERFECT_DVS,   MALE   ; red
	db 252, PERFECT_DVS,   FEMALE ; leaf
	db   0, $89, $88, $88, MALE   ; rival0: Gen 1 trainer DVs (Atk 9, rest 8)
	db   0, $89, $88, $88, MALE   ; rival1
	db   0, $89, $88, $88, MALE   ; rival2
	db   0, $BB, $BB, $BB, FEMALE ; lyra1
	db 252, $BB, $BB, $BB, FEMALE ; lyra2
	db   0, $89, $88, $88, MALE   ; youngster
	db   0, $89, $88, $88, MALE   ; bug catcher
	db   0, $89, $88, $88, MALE   ; camper
	db   0, $89, $88, $88, FEMALE ; picnicker
	db  16, $88, $88, $88, FEMALE ; twins
	db   0, $89, $88, $88, MALE   ; fisher
	db   0, $89, $88, $88, MALE   ; bird keeper
	db   0, $89, $88, $88, MALE   ; hiker
	db   0, $89, $88, $88, MALE   ; gruntm
	db  32, $AA, $AA, $AA, FEMALE ; gruntf
	db   0, $89, $88, $88, MALE   ; pokefanm
	db  32, $AA, $AA, $AA, FEMALE ; pokefanf
	db  48, $DD, $BB, $DB, MALE   ; officerm
	db  48, $7B, $DB, $FF, FEMALE ; officerf
	db  48, $E5, $FA, $D6, FEMALE ; nurse
	db   0, $89, $88, $88, MALE   ; pokemaniac
	db  40, $BB, $BB, $BB, FEMALE ; cosplayer
	db   0, $89, $88, $88, MALE   ; super nerd
	db   0, $89, $88, $88, FEMALE ; lass
	db   0, $89, $88, $88, FEMALE ; beauty
	db  48, $CC, $CC, $CC, MALE   ; bug maniac
	db  48, $CC, $CC, $CC, MALE   ; ruin maniac
	db  48, $CC, $CC, $CC, MALE   ; firebreather
	db   0, $89, $88, $88, MALE   ; juggler
	db  48, $CC, $CC, $CC, MALE   ; schoolboy
	db  48, $CC, $CC, $CC, FEMALE ; schoolgirl
	db   0, $89, $88, $88, MALE   ; psychic
	db  48, $AA, $CC, $EE, FEMALE ; hex maniac
	db  48, $CC, $CC, $CC, MALE   ; sage
	db   0, $89, $88, $88, FEMALE ; medium
	db  56, $DD, $DD, $DD, FEMALE ; kimono girl
	db  56, $DD, $DD, $DD, MALE   ; elder
	db  48, $CC, $CC, $CC, FEMALE ; sr&jr
	db  48, $CC, $CC, $CC, MALE   ; couple
	db   0, $89, $88, $88, MALE   ; gentleman
	db 100, $CC, $CC, $CC, MALE   ; rich boy (high EVs from vitamins)
	db  48, $CC, $CC, $CC, FEMALE ; lady
	db  56, $DD, $DD, $DD, FEMALE ; breeder (low EVs due to breeding)
	db  48, $CC, $CC, $CC, FEMALE ; baker
	db  48, $CC, $CC, $CC, FEMALE ; cowgirl
	db   0, $89, $88, $88, MALE   ; sailor
	db   0, $89, $88, $88, MALE   ; swimmerm
	db  48, $CC, $CC, $CC, FEMALE ; swimmerf
	db   0, $89, $88, $88, MALE   ; burglar
	db  56, $DD, $DD, $DD, MALE   ; pi
	db   0, $89, $88, $88, MALE   ; scientist
	db  56, $DD, $DD, $DD, MALE   ; rocket scientist
	db  56, $DD, $DD, $DD, MALE   ; boarder
	db  56, $DD, $DD, $DD, FEMALE ; skier
	db   0, $89, $88, $88, MALE   ; blackbelt
	db  64, $FF, $DD, $DD, FEMALE ; battle girl
	db  72, $DF, $DF, $DD, MALE   ; dragon tamer
	db   0, $89, $88, $88, MALE   ; engineer
	db  72, $DD, $DD, $DD, FEMALE ; teacher_f
	db  72, $DD, $DD, $DD, MALE   ; teacher_m
	db   0, $89, $88, $88, MALE   ; guitaristm
	db  72, $DD, $DD, $DD, FEMALE ; guitaristf
	db   0, $89, $88, $88, MALE   ; biker
	db   0, $89, $88, $88, MALE   ; roughneck
	db   0, $89, $88, $88, MALE   ; tamer
	db  72, $DD, $DD, $DD, FEMALE ; artist
	db  72, $DD, $DD, $DD, FEMALE ; aroma lady
	db  72, $DD, $DD, $DD, MALE   ; soldier
	db  72, $DD, $DD, $DD, MALE   ; waiter
	db  72, $DD, $DD, $DD, FEMALE ; waitress
	db  72, $DD, $DD, $DD, MALE   ; sightseerm
	db  72, $DD, $DD, $DD, FEMALE ; sightseerf
	db  72, $EE, $EE, $EE, MALE   ; sightseers
	db   0, $89, $88, $88, MALE   ; cooltrainerm
	db   0, $89, $88, $88, FEMALE ; cooltrainerf
	db  72, $EE, $EE, $EE, MALE   ; ace duo
	db 128, PERFECT_DVS,   MALE   ; veteranm
	db 128, PERFECT_DVS,   FEMALE ; veteranf
	db  80, $BB, $BB, $BB, MALE   ; proton
	db  96, $CC, $CC, $CC, MALE   ; petrel
	db 128, $EE, $EE, $EE, MALE   ; archer
	db 112, $DD, $DD, $DD, FEMALE ; ariana
	db   0, $89, $88, $88, MALE   ; giovanni
	db 252, PERFECT_DVS,   MALE   ; prof oak
	db  32, $BB, $BB, $BB, MALE   ; prof elm
	db 252, PERFECT_DVS,   FEMALE ; prof ivy
	db  88, $DD, $DD, $DD, MALE   ; mysticalman
	db  88, PERFECT_DVS,   MALE   ; karate king
	db 252, PERFECT_DVS,   MALE   ; towertycoon
	db 252, PERFECT_DVS,   MALE   ; factoryhead
	db  88, $BB, $B8, $BB, MALE   ; jessie&james
	db   0, $89, $88, $88, FEMALE ; lorelei
	db   0, $89, $88, $88, FEMALE ; agatha
	db 252, PERFECT_DVS,   MALE   ; steven
	db 252, PERFECT_DVS,   FEMALE ; cynthia
	db 252, PERFECT_DVS,   MALE   ; inver
	db 192, $EE, $EE, $EE, FEMALE ; cheryl
	db 192, $EE, $EE, $EE, MALE   ; riley
	db 192, $EE, $EE, $EE, MALE   ; buck
	db 192, $EE, $EE, $EE, FEMALE ; marley
	db 192, $EE, $EE, $EE, FEMALE ; mira
	db 192, $EE, $EE, $EE, FEMALE ; anabel
	db 252, PERFECT_DVS,   MALE   ; darach
	db 252, PERFECT_DVS,   FEMALE ; caitlin
	db 252, PERFECT_DVS,   FEMALE ; candela
	db 252, PERFECT_DVS,   FEMALE ; blanche
	db 252, PERFECT_DVS,   MALE   ; spark
	db 252, PERFECT_DVS,   FEMALE ; flannery
	db 252, PERFECT_DVS,   FEMALE ; maylene
	db 252, PERFECT_DVS,   MALE   ; marlon
	db 252, PERFECT_DVS,   FEMALE ; valerie
	db 252, PERFECT_DVS,   MALE   ; kukui
	db 252, $DD, $DD, $DD, MALE   ; piers
	db 252, $DD, $DD, $DD, MALE   ; larry
	db 192, $EE, $EE, $EE, MALE   ; victor
	db 252, PERFECT_DVS,   MALE   ; bill
	db 252, $EE, $EE, $EE, FEMALE ; yellow
	db 252, $EE, $EE, $EE, MALE   ; walker
	db 192, $EE, $EE, $EE, MALE   ; imakuni
	db 252, PERFECT_DVS,   MALE   ; lawrence
	db 252, $EE, $EE, $EE, FEMALE ; rei
	db  48, $CC, $CC, $CC, MALE   ; firebreather ashes
	assert_table_length NUM_TRAINER_CLASSES
