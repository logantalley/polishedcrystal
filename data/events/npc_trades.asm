NPCTrades:
	table_width NPCTRADE_STRUCT_LENGTH
; NPC_TRADE_GURIO in Route 11 Gate 2F
	db TRADE_DIALOGSET_CASUAL
	dp LICKITUNG, NO_FORM ; wants
	dp DUGTRIO, MALE ; gives
	rawchar "Gurio@@@@@@"
	db $EE, $EE, $EE, ABILITY_1 | NAT_NEUTRAL, POKE_BALL, NO_ITEM
	dw 10461
	rawchar "Trainer", $00
; NPC_TRADE_MILES in Route 2 Trade House
	db TRADE_DIALOGSET_CASUAL
	dp CLEFAIRY, NO_FORM ; wants
	dp MR__MIME, MALE ; gives
	rawchar "Miles@@@@@@"
	db $EE, $EE, $EE, ABILITY_1 | NAT_NEUTRAL, POKE_BALL, NO_ITEM
	dw 38523
	rawchar "Trainer", $00
; NPC_TRADE_STICKY in Cinnabar Lab Fossil Room
	db TRADE_DIALOGSET_CASUAL
	dp KANGASKHAN, NO_FORM ; wants
	dp MUK, MALE ; gives
	rawchar "Sticky@@@@@"
	db $EE, $EE, $EE, ABILITY_1 | NAT_NEUTRAL, POKE_BALL, NO_ITEM
	dw 51120
	rawchar "Trainer", $00
; NPC_TRADE_SPIKE in Route 18 Gate 2F
	db TRADE_DIALOGSET_CASUAL
	dp TANGELA, NO_FORM ; wants
	dp PARASECT, MALE ; gives
	rawchar "Spike@@@@@@"
	db $EE, $EE, $EE, ABILITY_1 | NAT_NEUTRAL, POKE_BALL, NO_ITEM
	dw 27394
	rawchar "Trainer", $00
; NPC_TRADE_BUFFY in Cinnabar Lab Trade Room
	db TRADE_DIALOGSET_EVOLUTION
	dp GOLDUCK, NO_FORM ; wants
	dp RHYDON, MALE ; gives
	rawchar "Buffy@@@@@@"
	db $EE, $EE, $EE, ABILITY_1 | NAT_NEUTRAL, POKE_BALL, NO_ITEM
	dw 60082
	rawchar "Trainer", $00
; NPC_TRADE_CEZANNE in Cinnabar Lab Trade Room
	db TRADE_DIALOGSET_HAPPY
	dp GROWLITHE, NO_FORM ; wants
	dp DEWGONG, FEMALE ; gives
	rawchar "Cezanne@@@@"
	db $EE, $EE, $EE, ABILITY_1 | NAT_NEUTRAL, POKE_BALL, NO_ITEM
	dw 13757
	rawchar "Trainer", $00
; NPC_TRADE_RICKY in Underground Path Route 5
	db TRADE_DIALOGSET_HAPPY
	dp CUBONE, NO_FORM ; wants
	dp MACHOKE, MALE ; gives
	rawchar "Ricky@@@@@@"
	db $EE, $EE, $EE, ABILITY_1 | NAT_NEUTRAL, POKE_BALL, NO_ITEM
	dw 44609
	rawchar "Trainer", $00
	assert_table_length NUM_NPC_TRADES
