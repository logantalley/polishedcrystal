; yellow-import: generated sha1 650d02c0a96b97f7216179eecf6c7fe33a0910f0 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 5 item(s); see utils/yellow/README.md
Route22_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  8,  5, ROUTE_22_GATE, 1

	def_coord_events

	def_bg_events
	bg_event  7, 11, BGEVENT_JUMPTEXT, Route22PokemonLeagueSignText

	def_object_events
	object_event 25,  5, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route22Rival1TodoText, EVENT_TOGGLE_ROUTE_22_RIVAL_1
	object_event 25,  5, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route22Rival2TodoText, EVENT_TOGGLE_ROUTE_22_RIVAL_2

	object_const_def
	const ROUTE22_RIVAL1
	const ROUTE22_RIVAL2

Route22Rival1TodoText:
	; TODO(yellow): placeholder; farcall Route22PrintRival1Text; checks EVENT_BEAT_ROUTE22_RIVAL_1ST_BATTLE
	text "…"
	done

Route22Rival2TodoText:
	; TODO(yellow): placeholder; farcall Route22PrintRival2Text; checks EVENT_BEAT_ROUTE22_RIVAL_2ND_BATTLE
	text "…"
	done

Route22PokemonLeagueSignText:
	text "#mon League"
	line "Front Gate"
	done

Route22Rival1DefeatedText:
	text "Awww!"
	line "You just lucked"
	cont "out!"
	prompt

Route22Rival1VictoryText:
	text "<RIVAL>: What?"
	line "Why do I have 2"
	cont "#mon?"

	para "You should catch"
	cont "some more too!"
	prompt

Route22Rival2DefeatedText:
	text "What!?"

	para "I was just"
	line "careless!"
	prompt

Route22Rival2VictoryText:
	text "<RIVAL>: Hahaha!"
	line "<PLAYER>! That's"
	cont "your best? You're"
	cont "nowhere near as"
	cont "good as me, pal!"

	para "Go train some"
	line "more! You loser!"
	prompt

Route22RivalBeforeBattleText1:
	text "<RIVAL>: Hey!"
	line "<PLAYER>!"

	para "You're going to"
	line "#mon League?"

	para "Forget it! You"
	line "probably don't"
	cont "have any BADGEs!"

	para "The guard won't"
	line "let you through!"

	para "By the way, did"
	line "your #mon"
	cont "get any stronger?"
	done

Route22RivalAfterBattleText1:
	text "I heard #mon"
	line "League has many"
	cont "tough trainers!"

	para "I have to figure"
	line "out how to get"
	cont "past them!"

	para "You should quit"
	line "dawdling and get"
	cont "a move on!"
	done

Route22RivalBeforeBattleText2:
	text "<RIVAL>: What?"
	line "<PLAYER>! What a"
	cont "surprise to see"
	cont "you here!"

	para "So you're going to"
	line "#mon League?"

	para "You collected all"
	line "the BADGEs too?"
	cont "That's cool!"

	para "Then I'll whip"
	line "you, <PLAYER>, as"
	cont "a warmup for"
	cont "#mon League!"

	para "Come on!"
	done

Route22RivalAfterBattleText2:
	text "That loosened me"
	line "up! I'm ready for"
	cont "#mon League!"

	para "<PLAYER>, you need"
	line "more practice!"

	para "But hey, you know"
	line "that! I'm out of"
	cont "here. Smell ya!"
	done
