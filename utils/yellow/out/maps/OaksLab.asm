; yellow-import: generated sha1 df4464d2d0d3756a77648df6e5740311cac2d5f1 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 8 item(s); see utils/yellow/README.md
OaksLab_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, PALLET_TOWN, 3
	warp_event  5, 11, PALLET_TOWN, 3

	def_coord_events

	def_bg_events
	bg_event  4,  0, BGEVENT_READ, OaksLabHiddenDisplayOakLabLeftPosterScript
	bg_event  5,  0, BGEVENT_READ, OaksLabHiddenDisplayOakLabRightPosterScript
	bg_event  0,  1, BGEVENT_READ, OaksLabHiddenDisplayOakLabEmailTextScript
	bg_event  1,  1, BGEVENT_READ, OaksLabHiddenDisplayOakLabEmailText_2Script

	def_object_events
	object_event  4,  3, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, OaksLabRivalScript, EVENT_TOGGLE_OAKS_LAB_RIVAL ; trainer BLUE_RIVAL1, RIVAL1_OAKS_LAB
	object_event  7,  3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_COMMAND, jumptext, OaksLabThatsAPokeball, EVENT_TOGGLE_STARTER_BALL_1
	object_event  5,  2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksLabOak1GoAheadItsYours, EVENT_TOGGLE_OAKS_LAB_OAK_1
	object_event  2,  1, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, OaksLabPokedexText, EVENT_TOGGLE_POKEDEX_1
	object_event  3,  1, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, OaksLabPokedexText, EVENT_TOGGLE_POKEDEX_2
	object_event  5, 10, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksLabOak2Text, EVENT_TOGGLE_OAKS_LAB_OAK_2
	object_event  1,  9, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksLabGirlText, -1
	object_event  2, 10, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksLabScientistText, -1
	object_event  8, 10, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksLabScientistText, -1

	object_const_def
	const OAKSLAB_RIVAL
	const OAKSLAB_EEVEE_POKE_BALL
	const OAKSLAB_OAK1
	const OAKSLAB_POKEDEX1
	const OAKSLAB_POKEDEX2
	const OAKSLAB_OAK2
	const OAKSLAB_GIRL
	const OAKSLAB_SCIENTIST1
	const OAKSLAB_SCIENTIST2

; yellow: OaksLab_Script also calls: OaksLabLoadTextPointers2Script

OaksLabRivalScript:
; TODO(yellow): scripted in Yellow (OaksLabRivalText): checks EVENT_FOLLOWED_OAK_INTO_LAB_2; text .GrampsIsntAroundText; checks EVENT_GOT_STARTER; text .MyPokemonLooksStrongerText; text _OaksLabRivalGrampsIsntAroundText; text _OaksLabRivalIllGetABetterPokemonThanYou; text _…
	jumptext OaksLabRivalGrampsIsntAroundText

OaksLabHiddenDisplayOakLabLeftPosterScript:
; TODO(yellow): hidden event DisplayOakLabLeftPoster, SPRITE_FACING_UP
	end

OaksLabHiddenDisplayOakLabRightPosterScript:
; TODO(yellow): hidden event DisplayOakLabRightPoster, SPRITE_FACING_UP
	end

OaksLabHiddenDisplayOakLabEmailTextScript:
; TODO(yellow): hidden event DisplayOakLabEmailText, SPRITE_FACING_UP
	end

OaksLabHiddenDisplayOakLabEmailText_2Script:
; TODO(yellow): hidden event DisplayOakLabEmailText, SPRITE_FACING_UP
	end

OaksLabRivalGrampsIsntAroundText:
	text "<RIVAL>: Yo"
	line "<PLAYER>! Gramps"
	cont "isn't around!"

	para "I ran here 'cos"
	line "he said he had a"
	cont "#mon for me."
	done

OaksLabThatsAPokeball:
	text "That's a #"
	line "Ball. There's a"
	cont "#mon inside!"
	done

OaksLabOak1GoAheadItsYours:
	text "Oak: Go ahead,"
	line "it's yours!"
	done

OaksLabPokedexText:
	text "It's encyclopedia-"
	line "like, but the"
	cont "pages are blank!"
	done

OaksLabOak2Text:
	text "?"
	done

OaksLabGirlText:
	text "Prof.Oak is the"
	line "authority on"
	cont "#mon!"

	para "Many #mon"
	line "trainers hold him"
	cont "in high regard!"
	done

OaksLabScientistText:
	text "I study #mon as"
	line "Prof.Oak's Aide."
	done

OaksLabRivalIllGetABetterPokemonThanYou:
	text "<RIVAL>: Humph!"
	line "I'll get a better"
	cont "#mon than you!"
	done

OaksLabRivalMyPokemonLooksStrongerText:
	text "<RIVAL>: Heh, my"
	line "#mon looks a"
	cont "lot stronger."
	done

OaksLabOak1YourPokemonCanFightText:
	text "Oak: If a wild"
	line "#mon appears,"
	cont "your #mon can"
	cont "fight against it!"

	para "Afterward, go on"
	line "to the next town."
	done

OaksLabOak1YouShouldTalkToIt:
	text "Oak: You should"
	line "talk to it and"
	cont "see how it feels."
	done

OaksLabOak1DeliverParcelText:
	text "Oak: Oh, <PLAYER>!"

	para "How is my old"
	line "#mon?"

	para "Well, it seems to"
	line "like you a lot."

	para "You must be"
	line "talented as a"
	cont "#mon trainer!"

	para "What? You have"
	line "something for me?"

	para "<PLAYER> delivered"
	line "Oak's Parcel.@"
	text_end

OaksLabOak1ParcelThanksText:
	text ""

	para "Ah! This is the"
	line "custom # Ball"
	cont "I ordered!"
	cont "Thanks, <PLAYER>!"

	para "By the way, I must"
	line "ask you to do"
	cont "something for me."
	done

OaksLabOak1PokemonAroundTheWorldText:
	text "#mon around the"
	line "world wait for"
	cont "you, <PLAYER>!"
	done

OaksLabOak1ReceivedPokeballsText:
	text "Oak: You can't get"
	line "detailed data on"
	cont "#mon by just"
	cont "seeing them."

	para "You must catch"
	line "them! Use these"
	cont "to capture wild"
	cont "#mon."

	para "<PLAYER> got 5"
	line "# BALLs!@"
	text_end

OaksLabGivePokeballsExplanationText:
	text ""

	para "When a wild"
	line "#mon appears,"
	cont "it's fair game."

	para "Just like I showed"
	line "you, throw a #"
	cont "Ball at it and try"
	cont "to catch it!"

	para "This won't always"
	line "work, though."

	para "A healthy #mon"
	line "could escape. You"
	cont "have to be lucky!"
	done

OaksLabOak1ComeSeeMeSometimesText:
	text "Oak: Come see me"
	line "sometimes."

	para "I want to know how"
	line "your #Dex is"
	cont "coming along."
	done

OaksLabOak1HowIsYourPokedexComingText:
	text "Oak: Good to see "
	line "you! How is your "
	cont "#Dex coming? "
	cont "Here, let me take"
	cont "a look!"
	prompt

OaksLabRivalFedUpWithWaitingText:
	text "<RIVAL>: Gramps!"
	line "I'm fed up with"
	cont "waiting!"
	done

OaksLabOakChooseMonText:
	text "Oak: Hmm? <RIVAL>?"
	line "Why are you here"
	cont "already?"

	para "I said for you to"
	line "come by later..."

	para "Ah, whatever!"
	line "Just wait there."

	para "Look, <PLAYER>! Do"
	line "you see that ball"
	cont "on the table?"

	para "It's called a #"
	line "Ball. It holds a"
	cont "#mon inside."

	para "You may have it!"
	line "Go on, take it!"
	done

OaksLabRivalWhatAboutMeText:
	text "<RIVAL>: Hey!"
	line "Gramps! What"
	cont "about me?"
	done

OaksLabOakBePatientText:
	text "Oak: Be patient,"
	line "<RIVAL>, I'll give"
	cont "you one later."
	done

OaksLabRivalTakesText1:
	text "<RIVAL>: No way!"
	line "<PLAYER>, I want"
	cont "this #mon!"
	prompt

OaksLabRivalTakesText2:
	text "<RIVAL> snatched"
	line "the #mon!@"
	text_end

OaksLabRivalTakesText3:
	text "Oak: <RIVAL>! What"
	line "are you doing?"
	prompt

OaksLabRivalTakesText4:
	text "<RIVAL>: Gramps, I"
	line "want this one!"
	prompt

OaksLabRivalTakesText5:
	text "Oak: But, I... Oh,"
	line "all right then."
	cont "That #mon is"
	cont "yours."

	para "I was going to"
	line "give you one"
	cont "anyway..."

	para "<PLAYER>, come over"
	line "here."
	done

OaksLabOakGivesText:
	text "Oak: <PLAYER>, this"
	line "is the #mon I"
	cont "caught earlier."

	para "You can have it."
	line "I caught it in"
	cont "the wild and it's"
	cont "not tame yet."
	prompt

OaksLabReceivedText:
	; TODO(yellow): text_ram wNameBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "a @"
	text_ram wStringBuffer1
	text "!@"
	text_end

OaksLabOakDontGoAwayYetText:
	text "Oak: Hey! Don't go"
	line "away yet!"
	done

OaksLabRivalIllTakeYouOnText:
	text "<RIVAL>: Wait"
	line "<PLAYER>!"
	cont "Let's check out"
	cont "our #mon!"

	para "Come on, I'll take"
	line "you on!"
	done

OaksLabRivalIPickedTheWrongPokemonText:
	text "What?"
	line "Unbelievable!"
	cont "I picked the"
	cont "wrong #mon!"
	prompt

OaksLabRivalAmIGreatOrWhatText:
	text "<RIVAL>: Yeah! Am"
	line "I great or what?"
	prompt

OaksLabRivalSmellYouLaterText:
	text "<RIVAL>: Okay!"
	line "I'll make my"
	cont "#mon fight to"
	cont "toughen it up!"

	para "<PLAYER>! Gramps!"
	line "Smell you later!"
	done

OaksLabPikachuDislikesPokeballsText1:
	text "Oak: What?"
	done

OaksLabPikachuDislikesPokeballsText2:
	text "Oak: Would you"
	line "look at that!"

	para "It's odd, but it"
	line "appears that your"
	cont "Pikachu dislikes"
	cont "# BALLs."

	para "You should just"
	line "keep it with you."

	para "That should make"
	line "it happy!"

	para "You can talk to it"
	line "and see how it"
	cont "feels about you."
	done

OaksLabRivalGrampsText:
	text "<RIVAL>: Gramps!"
	done

OaksLabRivalMyPokemonHasGrownStrongerText:
	text "<RIVAL>: Gramps,"
	line "my #mon has"
	cont "grown stronger!"
	cont "Check it out!"
	done

OaksLabOakIHaveARequestText:
	text "Oak: Ah, <RIVAL>,"
	line "good timing!"

	para "I needed to ask"
	line "both of you to do"
	cont "something for me."
	done

OaksLabOakMyInventionPokedexText:
	text "On the desk there"
	line "is my invention,"
	cont "#Dex!"

	para "It automatically"
	line "records data on"
	cont "#mon you've"
	cont "seen or caught!"

	para "It's a hi-tech"
	line "encyclopedia!"
	done

OaksLabOakGotPokedexText:
	text "Oak: <PLAYER> and"
	line "<RIVAL>! Take"
	cont "these with you!"

	para "<PLAYER> got"
	line "#Dex from Oak!@"
	text_end

OaksLabOakThatWasMyDreamText:
	text "To make a complete"
	line "guide on all the"
	cont "#mon in the"
	cont "world..."

	para "That was my dream!"

	para "But, I'm too old!"
	line "I can't do it!"

	para "So, I want you two"
	line "to fulfill my"
	cont "dream for me!"

	para "Get moving, you"
	line "two!"

	para "This is a great"
	line "undertaking in"
	cont "#mon history!"
	done

OaksLabRivalLeaveItAllToMeText:
	text "<RIVAL>: Alright"
	line "Gramps! Leave it"
	cont "all to me!"

	para "<PLAYER>, I hate to"
	line "say it, but I"
	cont "don't need you!"

	para "I know! I'll"
	line "borrow a Town Map"
	cont "from my sis!"

	para "I'll tell her not"
	line "to lend you one,"
	cont "<PLAYER>! Hahaha!"
	done
