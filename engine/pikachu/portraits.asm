; Yellow's Pikachu emotion portraits (gfx/pikachu/, 40x40, column-major)
; and the emote bubble shown over the follower for each PIKAEMO_*.

PikachuPortraits:
; frame 1, frame 2 (the same for a still portrait), emote
	table_width 5
	dw PikachuAngryBolt1Portrait, PikachuAngryBolt2Portrait
	db EMOTE_BOLT ; PIKAEMO_ANGRY_BOLT
	dw PikachuSideBlink1Portrait, PikachuSideBlink1Portrait
	db EMOTE_SAD ; PIKAEMO_SIDE_BLINK
	dw PikachuSide1Portrait, PikachuSide2Portrait
	db -1 ; PIKAEMO_SIDE
	dw PikachuBackTurn1Portrait, PikachuBackTurn1Portrait
	db EMOTE_SAD ; PIKAEMO_BACK_TURN
	dw PikachuSad1Portrait, PikachuSad1Portrait
	db EMOTE_SAD ; PIKAEMO_SAD
	dw PikachuBored1Portrait, PikachuBored2Portrait
	db -1 ; PIKAEMO_BORED
	dw PikachuEarTwitch1Portrait, PikachuEarTwitch1Portrait
	db -1 ; PIKAEMO_EAR_TWITCH
	dw PikachuBlink1Portrait, PikachuBlink1Portrait
	db -1 ; PIKAEMO_BLINK
	dw PikachuSmile1Portrait, PikachuSmile1Portrait
	db EMOTE_HAPPY ; PIKAEMO_SMILE
	dw PikachuHappy1Portrait, PikachuHappy1Portrait
	db EMOTE_HAPPY ; PIKAEMO_HAPPY
	dw PikachuFistPump1Portrait, PikachuFistPump2Portrait
	db EMOTE_HAPPY ; PIKAEMO_FIST_PUMP
	dw PikachuMad1Portrait, PikachuMad2Portrait
	db EMOTE_BOLT ; PIKAEMO_MAD
	dw PikachuJump1Portrait, PikachuJump2Portrait
	db EMOTE_HAPPY ; PIKAEMO_JUMP
	dw PikachuExcited1Portrait, PikachuExcited1Portrait
	db EMOTE_HAPPY ; PIKAEMO_EXCITED
	dw PikachuHeart1Portrait, PikachuHeart2Portrait
	db EMOTE_HEART ; PIKAEMO_HEART
	dw PikachuJoy1Portrait, PikachuJoy2Portrait
	db EMOTE_HEART ; PIKAEMO_JOY
	dw Pikachu2Hearts1Portrait, Pikachu2Hearts2Portrait
	db EMOTE_HEART ; PIKAEMO_2_HEARTS
	dw PikachuLove1Portrait, PikachuLove2Portrait
	db EMOTE_HEART ; PIKAEMO_LOVE
	dw PikachuSleep1Portrait, PikachuSleep2Portrait
	db EMOTE_SLEEP ; PIKAEMO_SLEEP
	dw PikachuCry1Portrait, PikachuCry2Portrait
	db EMOTE_SAD ; PIKAEMO_CRY
	dw PikachuScared1Portrait, PikachuScared2Portrait
	db EMOTE_SHOCK ; PIKAEMO_SCARED
	dw PikachuWakeUp1Portrait, PikachuWakeUp2Portrait
	db EMOTE_SHOCK ; PIKAEMO_WAKE_UP
	assert_table_length NUM_PIKAEMOS
