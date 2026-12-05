; yellow-import: generated sha1 307219112822c518dadc91f2ea529f8e01ff2915 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
ChampionsRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, LANCES_ROOM, 2
	warp_event  4,  7, LANCES_ROOM, 3
	warp_event  3,  0, HALL_OF_FAME, 1
	warp_event  4,  0, HALL_OF_FAME, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  2, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ChampionsRoomRivalIntroText, -1
	object_event  3,  7, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ChampionsRoomOakText, EVENT_TOGGLE_CHAMPIONS_ROOM_OAK

	object_const_def
	const CHAMPIONSROOM_RIVAL
	const CHAMPIONSROOM_OAK

ChampionsRoomRivalIntroText:
	text "<RIVAL>: Hey!"

	para "I was looking"
	line "forward to seeing"
	cont "you, <PLAYER>!"

	para "My rival should"
	line "be strong to keep"
	cont "me sharp!"

	para "While working on"
	line "#Dex, I looked"
	cont "all over for"
	cont "powerful #mon!"

	para "Not only that, I"
	line "assembled teams"
	cont "that would beat"
	cont "any #mon type!"

	para "And now!"

	para "I'm the #mon"
	line "League champion!"

	para "<PLAYER>! Do you"
	line "know what that"
	cont "means?"

	para "I'll tell you!"

	para "I am the most"
	line "powerful trainer"
	cont "in the world!"
	done

ChampionsRoomOakText:
	text "Oak: <PLAYER>!"
	done

RivalDefeatedText:
	text "No!"
	line "That can't be!"
	cont "You beat my best!"

	para "After all that"
	line "work to become"
	cont "League champ?"

	para "My reign is over"
	line "already?"
	cont "It's not fair!"
	prompt

RivalVictoryText:
	text "Hahaha!"
	line "I won, I won!"

	para "I'm too good for"
	line "you, <PLAYER>!"

	para "You did well to"
	line "even reach me,"
	cont "<RIVAL>, the"
	cont "#mon genius!"

	para "Nice try, loser!"
	line "Hahaha!"
	prompt

ChampionsRoomRivalAfterBattleText:
	text "Why?"
	line "Why did I lose?"

	para "I never made any"
	line "mistakes raising"
	cont "my #mon..."

	para "Darn it! You're"
	line "the new #mon"
	cont "League champion!"

	para "Although I don't"
	line "like to admit it."
	done

ChampionsRoomOakCongratulatesPlayerText:
	; TODO(yellow): text_ram wNameBuffer -> wStringBuffer1 (verify)
	text "Oak: So, you won!"
	line "Congratulations!"
	cont "You're the new"
	cont "#mon League"
	cont "champion!"

	para "You've grown up so"
	line "much since you"
	cont "first left with"
	cont "@"
	text_ram wStringBuffer1
	text "!"

	para "<PLAYER>, you have"
	line "come of age!"
	done

ChampionsRoomOakDisappointedWithRivalText:
	text "Oak: <RIVAL>! I'm"
	line "disappointed!"

	para "I came when I"
	line "heard you beat"
	cont "the Elite Four!"

	para "But, when I got"
	line "here, you had"
	cont "already lost!"

	para "<RIVAL>! Do you"
	line "understand why"
	cont "you lost?"

	para "You have forgotten"
	line "to treat your"
	cont "#mon with"
	cont "trust and love!"

	para "Without them, you"
	line "will never become"
	cont "a champ again!"
	done

ChampionsRoomOakComeWithMeText:
	text "Oak: <PLAYER>!"

	para "You understand"
	line "that your victory"
	cont "was not just your"
	cont "own doing!"

	para "The bond you share"
	line "with your #mon"
	cont "is marvelous!"

	para "<PLAYER>!"
	line "Come with me!"
	done
