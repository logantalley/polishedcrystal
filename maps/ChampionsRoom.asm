ChampionsRoom_MapScriptHeader:
	def_scene_scripts
	scene_script .EnterScene, SCENE_CHAMPIONSROOM_ENTER
	scene_const SCENE_CHAMPIONSROOM_NOOP

	def_callbacks

INCLUDE "data/maps/yellow_warps/ChampionsRoom.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 2, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .RivalAfterBattleText, -1
	object_event 3, 7, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .OakComeWithMeText, EVENT_HIDE_CHAMPIONS_ROOM_OAK

	object_const_def
	const CHAMPIONSROOM_RIVAL
	const CHAMPIONSROOM_OAK

; The player walks up to the rival; after the battle Oak arrives and leads
; the way to the Hall of Fame. Yellow's joypad lists, played last-first.
.EnterScene:
	sdefer .Champion
	end

.Champion:
	applymovement PLAYER, .WalkToRival
	showtext .RivalIntroText
	winlosstext .RivalDefeatedText, .RivalVictoryText
	load_rival RIVAL2, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CHAMPION_RIVAL
	showtext .RivalAfterBattleText
	setscene SCENE_CHAMPIONSROOM_NOOP
	showtext .OakText
	appear CHAMPIONSROOM_OAK
	applymovement CHAMPIONSROOM_OAK, .OakUp5
	turnobject PLAYER, LEFT
	turnobject CHAMPIONSROOM_RIVAL, LEFT
	turnobject CHAMPIONSROOM_OAK, DOWN
	showtext .OakCongratulatesText
	turnobject CHAMPIONSROOM_OAK, RIGHT
	showtext .OakDisappointedText
	turnobject CHAMPIONSROOM_OAK, DOWN
	showtext .OakComeWithMeText
	applymovement CHAMPIONSROOM_OAK, .OakUp2
	disappear CHAMPIONSROOM_OAK
	applymovement PLAYER, .FollowOak
	warpfacing UP, HALL_OF_FAME, 4, 7
	end

.WalkToRival:
	step_up
	step_up
	step_up
	step_right
	step_up
	step_end

.OakUp5:
	step_up
	step_up
	step_up
.OakUp2:
	step_up
	step_up
	step_end

.FollowOak: ; onto the Hall of Fame warp; Yellow's 4th step triggers it
	step_left
	step_up
	step_up
	step_up
	step_end

.RivalIntroText:
	text "<RIVAL>: Hey!"

	para "I was looking"
	line "forward to seeing"
	cont "you, <PLAYER>!"

	para "My rival should"
	line "be strong to keep"
	cont "me sharp!"

	para "While working on"
	line "POKéDEX, I looked"
	cont "all over for"
	cont "powerful POKéMON!"

	para "Not only that, I"
	line "assembled teams"
	cont "that would beat"
	cont "any POKéMON type!"

	para "And now!"

	para "I'm the POKéMON"
	line "LEAGUE champion!"

	para "<PLAYER>! Do you"
	line "know what that"
	cont "means?"

	para "I'll tell you!"

	para "I am the most"
	line "powerful trainer"
	cont "in the world!"
	done

.RivalDefeatedText:
	text "NO!"
	line "That can't be!"
	cont "You beat my best!"

	para "After all that"
	line "work to become"
	cont "LEAGUE champ?"

	para "My reign is over"
	line "already?"
	cont "It's not fair!"
	done

.RivalAfterBattleText:
	text "Why?"
	line "Why did I lose?"

	para "I never made any"
	line "mistakes raising"
	cont "my POKéMON..."

	para "Darn it! You're"
	line "the new POKéMON"
	cont "LEAGUE champion!"

	para "Although I don't"
	line "like to admit it."
	done

.OakText:
	text "OAK: <PLAYER>!"
	done

.OakCongratulatesText:
	text "OAK: So, you won!"
	line "Congratulations!"
	cont "You're the new"
	cont "POKéMON LEAGUE"
	cont "champion!"

	para "You've grown up so"
	line "much since you"
	cont "first left with"
	cont "PIKACHU!"
	done

.OakDisappointedText:
	text "OAK: <RIVAL>! I'm"
	line "disappointed!"

	para "I came when I"
	line "heard you beat"
	cont "the ELITE FOUR!"

	para "But, when I got"
	line "here, you had"
	cont "already lost!"

	para "<RIVAL>! Do you"
	line "understand why"
	cont "you lost?"

	para "You have forgotten"
	line "to treat your"
	cont "POKéMON with"
	cont "trust and love!"

	para "Without them, you"
	line "will never become"
	cont "a champ again!"
	done

.OakComeWithMeText:
	text "OAK: <PLAYER>!"

	para "You understand"
	line "that your victory"
	cont "was not just your"
	cont "own doing!"

	para "The bond you share"
	line "with your POKéMON"
	cont "is marvelous!"

	para "<PLAYER>!"
	line "Come with me!"
	done

.RivalVictoryText:
	text "Hahaha!"
	line "I won, I won!"

	para "I'm too good for"
	line "you, <PLAYER>!"

	para "You did well to"
	line "even reach me,"
	cont "<RIVAL>, the"
	cont "POKéMON genius!"

	para "Nice try, loser!"
	line "Hahaha!"
	done
