; Yellow's Pikachu follower (see docs/yellow/pikachu.md)

; the follower always uses the last map object slot
; (the largest Yellow map has 14 object events)
DEF PIKACHU_FOLLOWER_MAPOBJ EQU NUM_OBJECTS - 1

DEF PIKACHU_QUEUE_LENGTH EQU 8

; wPikachuFollowFlags bits
	const_def
	const PIKAFOLLOW_ACTIVE_F       ; 0: slot 20 holds the follower's struct
	const PIKAFOLLOW_HIDDEN_F       ; 1: spawned on the player's tile, invisible
	const PIKAFOLLOW_SPAWN_BEHIND_F ; 2: next spawn goes behind the player (map connection)
	const PIKAFOLLOW_RESET_F        ; 3: queue overflowed; respawn at the next idle frame
	const PIKAFOLLOW_ASLEEP_F       ; 4: asleep where it stands (Jigglypuff in Pewter)

; wPikachuMood: Yellow's neutral mood
DEF PIKACHU_MOOD_NEUTRAL EQU $80

; Pikachu emotions (Yellow's PikaPicAnimScript_* / PikachuEmotion*)
	const_def
	const PIKAEMO_ANGRY_BOLT ; 00
	const PIKAEMO_SIDE_BLINK ; 01
	const PIKAEMO_SIDE       ; 02
	const PIKAEMO_BACK_TURN  ; 03
	const PIKAEMO_SAD        ; 04
	const PIKAEMO_BORED      ; 05
	const PIKAEMO_EAR_TWITCH ; 06
	const PIKAEMO_BLINK      ; 07
	const PIKAEMO_SMILE      ; 08
	const PIKAEMO_HAPPY      ; 09
	const PIKAEMO_FIST_PUMP  ; 0a
	const PIKAEMO_MAD        ; 0b
	const PIKAEMO_JUMP       ; 0c
	const PIKAEMO_EXCITED    ; 0d
	const PIKAEMO_HEART      ; 0e
	const PIKAEMO_JOY        ; 0f
	const PIKAEMO_2_HEARTS   ; 10
	const PIKAEMO_LOVE       ; 11
	const PIKAEMO_SLEEP      ; 12
	const PIKAEMO_CRY        ; 13
	const PIKAEMO_SCARED     ; 14
	const PIKAEMO_WAKE_UP    ; 15
DEF NUM_PIKAEMOS EQU const_value
