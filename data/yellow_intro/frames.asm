; Ported from pokeyellow data/sprite_anims/intro_frames.asm

YI_FramesData:
; entries correspond to YI_FRAMESET_* constants (defined in engine/movie/yellow_intro.asm)
	table_width 2
	dw .Frameset_00
	dw .Frameset_PikachuFar
	dw .Frameset_PikachuMid
	dw .Frameset_PikachuNear
	dw .Frameset_PikachuUnused
	dw .Frameset_PikachuSurfing
	dw .Frameset_PikachuFlying
	dw .Frameset_PikachuThunder
	dw .Frameset_SpeedBar
	dw .Frameset_PikachuEyes
	dw .Frameset_CheekSparks
	assert_table_length NUM_YI_FRAMESETS

.Frameset_00:
	yi_frame YI_OAMSET_00, 32
	yi_endanim

.Frameset_PikachuFar:
	yi_frame YI_OAMSET_PIKACHU_FAR_1, 4
	yi_frame YI_OAMSET_PIKACHU_FAR_2, 4
	yi_frame YI_OAMSET_PIKACHU_FAR_3, 4
	yi_dorestart

.Frameset_PikachuMid:
	yi_frame YI_OAMSET_PIKACHU_MID_1, 4
	yi_frame YI_OAMSET_PIKACHU_MID_2, 4
	yi_frame YI_OAMSET_PIKACHU_MID_3, 4
	yi_dorestart

.Frameset_PikachuNear:
	yi_frame YI_OAMSET_PIKACHU_NEAR_1, 4
	yi_frame YI_OAMSET_PIKACHU_NEAR_2, 4
	yi_frame YI_OAMSET_PIKACHU_NEAR_3, 4
	yi_dorestart

.Frameset_PikachuUnused:
	yi_frame YI_OAMSET_PIKACHU_UNUSED, 32
	yi_endanim

.Frameset_PikachuSurfing:
	yi_frame YI_OAMSET_PIKACHU_SURFING, 32
	yi_endanim

.Frameset_PikachuFlying:
	yi_frame YI_OAMSET_PIKACHU_FLYING, 32
	yi_endanim

.Frameset_PikachuThunder:
	yi_frame YI_OAMSET_PIKACHU_THUNDER, 32
	yi_endanim

.Frameset_SpeedBar:
	yi_frame YI_OAMSET_SPEED_BAR, 32
	yi_endanim

.Frameset_PikachuEyes:
	yi_frame YI_OAMSET_PIKACHU_EYES_1, 31
	yi_frame YI_OAMSET_PIKACHU_EYES_3, 2
	yi_frame YI_OAMSET_PIKACHU_EYES_1, 2
	yi_frame YI_OAMSET_PIKACHU_EYES_3, 2
	yi_frame YI_OAMSET_PIKACHU_EYES_1, 31
	yi_frame YI_OAMSET_PIKACHU_EYES_3, 2
	yi_frame YI_OAMSET_PIKACHU_EYES_1, 23
	yi_frame YI_OAMSET_PIKACHU_EYES_2, 32
	yi_endanim

.Frameset_CheekSparks:
	yi_frame YI_OAMSET_CHEEK_SPARKS_1, 4
	yi_frame YI_OAMSET_CHEEK_SPARKS_2, 4
	yi_dorestart
