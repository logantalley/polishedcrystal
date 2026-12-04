NPCTrades:
	table_width NPCTRADE_STRUCT_LENGTH
; NPC_TRADE_GURIO in Route 11 Gate 2F (Yellow)
	db TRADE_DIALOGSET_HAPPY
	dp LICKITUNG, NO_FORM ; wants
	dp DUGTRIO, MALE      ; gives
	rawchar "Gurio@@@@@@"
	db $EE, $EE, $EE, NAT_ATK_UP_SATK_DOWN,  POKE_BALL,    NO_ITEM
	dw 25643
	rawchar "Trainer", $00
; NPC_TRADE_MILES in Route 2 Trade House (Yellow)
	db TRADE_DIALOGSET_NEWBIE
	dp CLEFAIRY, NO_FORM ; wants
	dp MR__MIME, MALE    ; gives
	rawchar "Miles@@@@@@"
	db $EE, $EE, $EE, ABILITY_1 | NAT_SATK_UP_ATK_DOWN,   POKE_BALL,    NO_ITEM
	dw 23516
	rawchar "Trainer", $00
; NPC_TRADE_STICKY in Cinnabar Lab Fossil Room (Yellow)
	db TRADE_DIALOGSET_HAPPY
	dp KANGASKHAN, NO_FORM ; wants
	dp MUK, MALE           ; gives
	rawchar "Sticky@@@@@"
	db $EE, $EE, $EE, NAT_DEF_UP_ATK_DOWN,   POKE_BALL,    NO_ITEM
	dw 31734
	rawchar "Trainer", $00
; NPC_TRADE_SPIKE in Route 18 Gate 2F (Yellow)
	db TRADE_DIALOGSET_HAPPY
	dp TANGELA, NO_FORM   ; wants
	dp PARASECT, MALE     ; gives
	rawchar "Spike@@@@@@"
	db $EE, $EE, $EE, NAT_ATK_UP_SATK_DOWN,  POKE_BALL,    NO_ITEM
	dw 41377
	rawchar "Trainer", $00
; NPC_TRADE_BUFFY in Cinnabar Lab Trade Room (Yellow)
	db TRADE_DIALOGSET_NEWBIE
	dp GOLDUCK, NO_FORM   ; wants
	dp RHYDON, MALE       ; gives
	rawchar "Buffy@@@@@@"
	db $EE, $EE, $EE, NAT_ATK_UP_SATK_DOWN,  POKE_BALL,    NO_ITEM
	dw 18027
	rawchar "Trainer", $00
; NPC_TRADE_CEZANNE in Cinnabar Lab Trade Room (Yellow)
	db TRADE_DIALOGSET_HAPPY
	dp GROWLITHE, NO_FORM ; wants
	dp DEWGONG, MALE      ; gives
	rawchar "Cezanne@@@@"
	db $EE, $EE, $EE, NAT_SATK_UP_ATK_DOWN,  POKE_BALL,    NO_ITEM
	dw 50271
	rawchar "Trainer", $00
; NPC_TRADE_RICKY in Underground Path Route 5 (Yellow)
	db TRADE_DIALOGSET_HAPPY
	dp CUBONE, NO_FORM    ; wants
	dp MACHOKE, MALE      ; gives
	rawchar "Ricky@@@@@@"
	db $EE, $EE, $EE, NAT_ATK_UP_SATK_DOWN,  POKE_BALL,    NO_ITEM
	dw 37081
	rawchar "Trainer", $00
	assert_table_length NUM_NPC_TRADES
