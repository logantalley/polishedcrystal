OaksLab_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript
	scene_script OaksLabOakEntersScene
	scene_script DoNothingScript
	scene_script DoNothingScript
	scene_script DoNothingScript

	def_callbacks

	def_warp_events
	warp_event  4, 11, PALLET_TOWN, 3
	warp_event  5, 11, PALLET_TOWN, 3

	def_coord_events
	coord_event  4,  6, SCENE_OAKSLAB_CANT_LEAVE, OaksLabDontGoAwayScript
	coord_event  5,  6, SCENE_OAKSLAB_CANT_LEAVE, OaksLabDontGoAwayScript
	coord_event  4,  6, SCENE_OAKSLAB_RIVAL_CHALLENGE, OaksLabRivalChallengeScript
	coord_event  5,  6, SCENE_OAKSLAB_RIVAL_CHALLENGE, OaksLabRivalChallengeScript

	def_bg_events
	bg_event  4,  0, BGEVENT_JUMPTEXT, OaksLabPushStartText
	bg_event  5,  0, BGEVENT_READ, OaksLabRightPosterScript
	bg_event  0,  1, BGEVENT_JUMPTEXT, OaksLabEmailText
	bg_event  1,  1, BGEVENT_JUMPTEXT, OaksLabEmailText

	def_object_events
	object_event  4,  3, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, OaksLabRivalScript, EVENT_TOGGLE_OAKS_LAB_RIVAL
	object_event  7,  3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, OaksLabEeveePokeBallScript, EVENT_TOGGLE_STARTER_BALL_1
	object_event  5,  2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, OaksLabOakScript, EVENT_TOGGLE_OAKS_LAB_OAK_1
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

; Oak walks in ahead of you (Yellow OAK_ENTERS_LAB .. OAK_CHOOSE_MON_SPEECH)
OaksLabOakEntersScene:
	sdefer .Script
	end

.Script:
	appear OAKSLAB_OAK2
	applymovement OAKSLAB_OAK2, OaksLabOakEntryMovement
	disappear OAKSLAB_OAK2
	appear OAKSLAB_OAK1
	turnobject OAKSLAB_RIVAL, DOWN
	applymovement PLAYER, OaksLabPlayerEntryMovement
	setevent EVENT_FOLLOWED_OAK_INTO_LAB
	setevent EVENT_FOLLOWED_OAK_INTO_LAB_2
	turnobject OAKSLAB_RIVAL, UP
	playmapmusic
	setevent EVENT_OAK_ASKED_TO_CHOOSE_MON
	showtext OaksLabRivalFedUpWithWaitingText
	showtext OaksLabOakChooseMonText
	turnobject OAKSLAB_RIVAL, UP
	showtext OaksLabRivalWhatAboutMeText
	showtext OaksLabOakBePatientText
	setscene SCENE_OAKSLAB_CANT_LEAVE
	end

OaksLabDontGoAwayScript:
	turnobject OAKSLAB_OAK1, DOWN
	turnobject OAKSLAB_RIVAL, DOWN
	showtext OaksLabOakDontGoAwayYetText
	applyonemovement PLAYER, step_up
	end

OaksLabRivalScript:
	checkevent EVENT_FOLLOWED_OAK_INTO_LAB_2
	iffalse_jumptextfaceplayer OaksLabRivalGrampsIsntAroundText
	checkevent EVENT_GOT_STARTER
	iffalse_jumptextfaceplayer OaksLabRivalIllGetABetterPokemonThanYou
	jumptextfaceplayer OaksLabRivalMyPokemonLooksStrongerText

OaksLabEeveePokeBallScript:
	checkevent EVENT_OAK_ASKED_TO_CHOOSE_MON
	iffalse_jumptext OaksLabThatsAPokeball
	; Blue snatches the Eevee ball (Yellow CHOSE_STARTER .. RIVAL_TAKES_POKEBALL)
	showemote EMOTE_SHOCK, OAKSLAB_RIVAL, 15
	applymovement OAKSLAB_RIVAL, OaksLabRivalRushesToBallMovement
	readvar VAR_YCOORD
	ifnotequal 4, .not_in_the_way
	applymovement PLAYER, OaksLabPlayerPushedAsideMovement
.not_in_the_way
	applyonemovement OAKSLAB_RIVAL, big_step_right
	turnobject OAKSLAB_RIVAL, UP
	disappear OAKSLAB_EEVEE_POKE_BALL
	opentext
	writetext OaksLabRivalTakesText1
	writetext OaksLabRivalTakesText2
	playsound SFX_KEY_ITEM
	waitsfx
	writetext OaksLabRivalTakesText3
	writetext OaksLabRivalTakesText4
	writetext OaksLabRivalTakesText5
	waitbutton
	closetext
	loadmem wRivalStarter, RIVAL_STARTER_JOLTEON
	readvar VAR_YCOORD
	ifnotequal 4, .step_left
	applymovement PLAYER, OaksLabPlayerWalksToOakMovement
	sjumpfwd .give_pikachu
.step_left
	applyonemovement PLAYER, step_left
.give_pikachu
	turnobject PLAYER, UP
	; Yellow PLAYER_RECEIVES_PIKACHU
	opentext
	writetext OaksLabOakGivesText
	; the starter Pikachu: level 5, your own OT, no item (Yellow sets its catch
	; rate byte to LIGHT_BALL_GSC for Gen 2 trades; not ported). Later code finds
	; it the way Yellow does: species PIKACHU with the player's OT name and ID.
	; Yellow asks for no nickname here
	setevent EVENT_GIFT_MON_NO_NICKNAME
	givepoke PIKACHU, 5
	clearevent EVENT_GIFT_MON_NO_NICKNAME
	closetext
	setevent EVENT_GOT_STARTER
	setscene SCENE_OAKSLAB_RIVAL_CHALLENGE
	end

OaksLabRivalChallengeScript:
	turnobject PLAYER, UP
	turnobject OAKSLAB_RIVAL, DOWN
	playmusic MUSIC_LOOK_RIVAL_RBY
	showtext OaksLabRivalIllTakeYouOnText
	readvar VAR_XCOORD
	ifequalfwd 4, .left
	applymovement OAKSLAB_RIVAL, OaksLabRivalToPlayerRightMovement
	sjumpfwd .battle
.left
	applymovement OAKSLAB_RIVAL, OaksLabRivalToPlayerLeftMovement
.battle
	turnobject OAKSLAB_RIVAL, DOWN
	turnobject PLAYER, UP
	winlosstext OaksLabRivalIPickedTheWrongPokemonText, OaksLabRivalAmIGreatOrWhatText
	setlasttalked OAKSLAB_RIVAL
	loadtrainer BLUE_RIVAL1, RIVAL1_OAKS_LAB
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	; Yellow: beat him here -> Flareon (Jolteon if you also win on Route 22);
	; lose -> Vaporeon
	iftruefwd .lost
	loadmem wRivalStarter, RIVAL_STARTER_FLAREON
	sjumpfwd .after_battle
.lost
	loadmem wRivalStarter, RIVAL_STARTER_VAPOREON
.after_battle
	special HealParty
	setevent EVENT_BATTLED_RIVAL_IN_OAKS_LAB
	pause 20
	showtext OaksLabRivalSmellYouLaterText
	playmusic MUSIC_LOOK_RIVAL_ALT_START_RBY
	readvar VAR_XCOORD
	ifequalfwd 4, .exit_right
	applyonemovement OAKSLAB_RIVAL, step_left
	sjumpfwd .exit
.exit_right
	applyonemovement OAKSLAB_RIVAL, step_right
.exit
	turnobject PLAYER, DOWN
	applymovement OAKSLAB_RIVAL, OaksLabRivalExitMovement
	disappear OAKSLAB_RIVAL
	playmapmusic
	; Yellow PIKACHU_ESCAPES_POKEBALL / PIKACHU_DISLIKES_POKEBALLS
	; Pikachu pops out of its ball and follows you from now on
	turnobject PLAYER, UP
	special PikachuFollowerAppear
	cry PIKACHU
	waitsfx
	showtext OaksLabPikachuDislikesPokeballsText1
	showtext OaksLabPikachuDislikesPokeballsText2
	setscene SCENE_OAKSLAB_NOOP
	end

OaksLabOakScript:
	faceplayer
	opentext
	checkevent EVENT_PALLET_AFTER_GETTING_POKEBALLS
	iftruefwd .dex_rating
	special YellowCountDexOwned
	ifgreater 1, .dex_rating
	checkitem POKE_BALL
	iftruefwd .come_see_me
	checkevent EVENT_BEAT_ROUTE22_RIVAL_1ST_BATTLE
	iftruefwd .give_poke_balls
	checkevent EVENT_GOT_POKEDEX
	iftruefwd .around_the_world
	checkevent EVENT_BATTLED_RIVAL_IN_OAKS_LAB
	iftruefwd .check_parcel
	checkevent EVENT_GOT_STARTER
	iftruefwd .can_fight
	writetext OaksLabOak1GoAheadItsYours
	waitendtext

.can_fight
	writetext OaksLabOak1YourPokemonCanFightText
	waitendtext

.check_parcel
	checkkeyitem OAKS_PARCEL
	iftruefwd .deliver_parcel
	writetext OaksLabOak1YouShouldTalkToIt
	waitendtext

.around_the_world
	writetext OaksLabOak1PokemonAroundTheWorldText
	waitendtext

.give_poke_balls
	checkevent EVENT_GOT_POKEBALLS_FROM_OAK
	iftruefwd .come_see_me
	setevent EVENT_GOT_POKEBALLS_FROM_OAK
	giveitems_unsafe POKE_BALL, 5
	writetext OaksLabOak1ReceivedPokeballsText
	playsound SFX_KEY_ITEM
	waitsfx
	writetext OaksLabGivePokeballsExplanationText
	waitendtext

.come_see_me
	writetext OaksLabOak1ComeSeeMeSometimesText
	waitendtext

.dex_rating
	writetext OaksLabOak1HowIsYourPokedexComingText
	special ProfOaksPCBoot
	endtext

.deliver_parcel
	writetext OaksLabOak1DeliverParcelText
	playsound SFX_KEY_ITEM
	waitsfx
	takekeyitem OAKS_PARCEL
	writetext OaksLabOak1ParcelThanksText
	waitbutton
	closetext
	; Yellow RIVAL_ARRIVES_AT_OAKS_REQUEST .. RIVAL_LEAVES_WITH_POKEDEX
	playmusic MUSIC_LOOK_RIVAL_ALT_START_RBY
	showtext OaksLabRivalGrampsText
	moveobject OAKSLAB_RIVAL, 4, 7
	appear OAKSLAB_RIVAL
	applymovement OAKSLAB_RIVAL, OaksLabRivalWalksToOakMovement
	playmapmusic
	turnobject OAKSLAB_RIVAL, UP
	turnobject OAKSLAB_OAK1, DOWN
	showtext OaksLabRivalMyPokemonHasGrownStrongerText
	showtext OaksLabOakIHaveARequestText
	showtext OaksLabOakMyInventionPokedexText
	opentext
	writetext OaksLabOakGotPokedexText
	playsound SFX_KEY_ITEM
	waitsfx
	waitbutton
	closetext
	disappear OAKSLAB_POKEDEX1
	disappear OAKSLAB_POKEDEX2
	setflag ENGINE_POKEDEX
	showtext OaksLabOakThatWasMyDreamText
	turnobject OAKSLAB_RIVAL, RIGHT
	showtext OaksLabRivalLeaveItAllToMeText
	setevent EVENT_GOT_POKEDEX
	setmapscene VIRIDIAN_CITY, SCENE_VIRIDIANCITY_AFTER_POKEDEX
	setevent EVENT_OAK_GOT_PARCEL
	setevent EVENT_TOGGLE_LYING_OLD_MAN
	clearevent EVENT_TOGGLE_OLD_MAN_2
	playmusic MUSIC_LOOK_RIVAL_ALT_START_RBY
	applymovement OAKSLAB_RIVAL, OaksLabRivalLeavesMovement
	disappear OAKSLAB_RIVAL
	playmapmusic
	setevent EVENT_1ST_ROUTE22_RIVAL_BATTLE
	clearevent EVENT_2ND_ROUTE22_RIVAL_BATTLE
	setevent EVENT_ROUTE22_RIVAL_WANTS_BATTLE
	clearevent EVENT_TOGGLE_ROUTE_22_RIVAL_1
	end

OaksLabRightPosterScript:
	special YellowCountDexOwned
	ifgreater 1, .strengths
	jumptext OaksLabSaveOptionText

.strengths
	jumptext OaksLabStrengthsAndWeaknessesText

OaksLabOakEntryMovement:
	step_up
	step_up
	step_up
	step_end

OaksLabPlayerEntryMovement:
rept 8
	step_up
endr
	step_end

OaksLabRivalRushesToBallMovement:
	step_down
	big_step_right
	big_step_right
	step_end

OaksLabPlayerPushedAsideMovement:
	turn_head_left
	fix_facing
	big_step_right
	big_step_right
	remove_fixed_facing
	step_end

OaksLabPlayerWalksToOakMovement:
	step_left
	step_down
	step_left
	step_left
	step_left
	step_up
	step_up
	step_end

OaksLabRivalToPlayerLeftMovement:
	step_down
	step_left
	step_left
	step_left
	step_end

OaksLabRivalToPlayerRightMovement:
	step_down
	step_left
	step_left
	step_end

OaksLabRivalExitMovement:
	step_down
	big_step_down
	big_step_down
	big_step_down
	big_step_down
	big_step_down
	step_end

OaksLabRivalWalksToOakMovement:
	step_up
	step_up
	step_up
	step_up
	step_end

OaksLabRivalLeavesMovement:
rept 8
	step_down
endr
	step_end

OaksLabPushStartText:
	text "Push START to"
	line "open the MENU!"
	done

OaksLabSaveOptionText:
	text "The SAVE option is"
	line "on the MENU"
	cont "screen."
	done

OaksLabStrengthsAndWeaknessesText:
	text "All #mon types"
	line "have strong and"
	cont "weak points"
	cont "against others."
	done

OaksLabEmailText:
	text "There's an e-mail"
	line "message here!"

	para "…"

	para "Calling all"
	line "#mon trainers!"

	para "The elite trainers"
	line "of #mon League"
	cont "are ready to take"
	cont "on all comers!"

	para "Bring your best"
	line "#mon and see"
	cont "how you rate as a"
	cont "trainer!"

	para "#mon League HQ"
	line "Indigo Plateau"

	para "PS: Prof.Oak,"
	line "please visit us!"
	cont "…"
	done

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
	done

OaksLabRivalAmIGreatOrWhatText:
	text "<RIVAL>: Yeah! Am"
	line "I great or what?"
	done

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
