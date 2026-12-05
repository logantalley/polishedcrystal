SafariZoneGate_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_SAFARIZONEGATE_DEFAULT
	scene_script SafariZoneGateLeavingScene, SCENE_SAFARIZONEGATE_LEAVING

	def_callbacks

	def_warp_events
	warp_event  3,  5, FUCHSIA_CITY, 5
	warp_event  4,  5, FUCHSIA_CITY, 5
	warp_event  3,  0, SAFARI_ZONE_CENTER, 1
	warp_event  4,  0, SAFARI_ZONE_CENTER, 2

	def_coord_events
	coord_event  3,  2, SCENE_SAFARIZONEGATE_DEFAULT, SafariZoneGateWelcomeLeftScript
	coord_event  4,  2, SCENE_SAFARIZONEGATE_DEFAULT, SafariZoneGateWelcomeScript

	def_bg_events
	bg_event 10,  1, BGEVENT_ITEM + NUGGET, EVENT_SAFARI_ZONE_GATE_HIDDEN_NUGGET

	def_object_events
	object_event  6,  2, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneGateSafariZoneWorker1Text, -1
	object_event  1,  4, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SafariZoneGateWorker2Script, -1

	object_const_def
	const SAFARIZONEGATE_SAFARI_ZONE_WORKER1
	const SAFARIZONEGATE_SAFARI_ZONE_WORKER2

SafariZoneGateWorker2Script:
	faceplayer
	opentext
	writetext SafariZoneGateSafariZoneWorker2FirstTimeHereText
	yesorno
	iffalse_jumpopenedtext SafariZoneGateSafariZoneWorker2YoureARegularHereText
	jumpopenedtext SafariZoneGateSafariZoneWorker2SafariZoneExplanationText

SafariZoneGateWelcomeLeftScript:
	showtext SafariZoneGateSafariZoneWorker1Text
	applyonemovement PLAYER, step_right
	sjumpfwd SafariZoneGateWouldYouLikeToJoinScript

SafariZoneGateWelcomeScript:
	showtext SafariZoneGateSafariZoneWorker1Text
SafariZoneGateWouldYouLikeToJoinScript:
	turnobject PLAYER, RIGHT
	opentext
	special PlaceMoneyTopRight
	writetext SafariZoneGateSafariZoneWorker1WouldYouLikeToJoinText
	yesorno
	iffalsefwd .PleaseComeAgain
	checkmoney YOUR_MONEY, 500
	ifequalfwd HAVE_LESS, .NotEnoughMoney
	takemoney YOUR_MONEY, 500
	special PlaceMoneyTopRight
	playsound SFX_TRANSACTION
	writetext SafariZoneGateSafariZoneWorker1ThatllBe500PleaseText
	playsound SFX_GOT_SAFARI_BALLS
	waitsfx
	writetext SafariZoneGateSafariZoneWorker1CallYouOnThePAText
	waitbutton
	closetext
	special Special_YellowStartSafariGame
	sjumpfwd .Enter

.NotEnoughMoney:
	; Yellow's low-cost admission (SafariZoneGate_2.asm)
	checkmoney YOUR_MONEY, 1
	ifequalfwd HAVE_LESS, .NoMoney
	writetext SafariZoneGateSafariZoneWorker1NotEnoughMoneyText
	promptbutton
	special Special_YellowSafariPayWhatYouHave
	special PlaceMoneyTopRight
	writetext SafariZoneGateLowCostPayWhatYouHaveText
	waitbutton
	closetext
	sjumpfwd .Enter

.NoMoney:
	special Special_YellowSafariNoMoney
	ifequalfwd 0, .NoMoney0
	ifequalfwd 1, .NoMoney1
	ifequalfwd 2, .NoMoney2
	writetext SafariZoneGateLowCostReadMyLipsText
	promptbutton
	writetext SafariZoneGateLowCostPersistentText
	playsound SFX_GOT_SAFARI_BALLS
	waitsfx
	waitbutton
	closetext
.Enter:
	setevent EVENT_IN_SAFARI_ZONE
	clearevent EVENT_SAFARI_GAME_OVER
	setscene SCENE_SAFARIZONEGATE_LEAVING
	; two steps onto the warp row, then take it: the top warps are edge
	; warps that only player-controlled steps trigger (a scripted third step
	; would leave the map at y = -1 and the leaving scene would end the game)
	applymovement PLAYER, SafariZoneGateUp2Movement
	warpfacing UP, SAFARI_ZONE_CENTER, 15, 25
	end

.NoMoney0:
	writetext SafariZoneGateLowCostHaveToPayText
	sjumpfwd .WalkDown

.NoMoney1:
	writetext SafariZoneGateLowCostCantEnterText
	sjumpfwd .WalkDown

.NoMoney2:
	writetext SafariZoneGateLowCostNoMoneyNoEntryText
	sjumpfwd .WalkDown

.PleaseComeAgain:
	writetext SafariZoneGateSafariZoneWorker1PleaseComeAgainText
.WalkDown:
	waitbutton
	closetext
	applyonemovement PLAYER, step_down
	end

SafariZoneGateLeavingScene:
	sdefer SafariZoneGateLeavingScript
	end

SafariZoneGateLeavingScript:
	readvar VAR_YCOORD
	ifgreater 1, .NotFromSafari ; came in from Fuchsia (Fly, whiteout, ...)
	checkevent EVENT_SAFARI_GAME_OVER
	iftruefwd .GameOver
	opentext
	writetext SafariZoneGateSafariZoneWorker1LeavingEarlyText
	yesorno
	iffalsefwd .NotReady
	writetext SafariZoneGateSafariZoneWorker1ReturnSafariBallsText
	waitbutton
	closetext
	special Special_YellowEndSafariGame
	sjumpfwd .Leave

.NotReady:
	writetext SafariZoneGateSafariZoneWorker1GoodLuckText
	waitbutton
	closetext
	applyonemovement PLAYER, step_up
	end

.GameOver:
	turnobject PLAYER, DOWN
	showtext SafariZoneGateSafariZoneWorker1GoodHaulComeAgainText
.Leave:
	clearevent EVENT_IN_SAFARI_ZONE
	clearevent EVENT_SAFARI_GAME_OVER
	setscene SCENE_SAFARIZONEGATE_DEFAULT
	applymovement PLAYER, SafariZoneGateDown3Movement
	end

.NotFromSafari:
	special Special_YellowEndSafariGame
	clearevent EVENT_IN_SAFARI_ZONE
	clearevent EVENT_SAFARI_GAME_OVER
	setscene SCENE_SAFARIZONEGATE_DEFAULT
	end

SafariZoneGateUp2Movement:
	step_up
	step_up
	step_end

SafariZoneGateDown3Movement:
	step_down
	step_down
	step_down
	step_end

SafariZoneGateSafariZoneWorker1Text:
	text "Welcome to the"
	line "Safari Zone!"
	done

SafariZoneGateSafariZoneWorker2FirstTimeHereText:
	text "Hi! Is it your"
	line "first time here?"
	done

SafariZoneGateSafariZoneWorker1LeavingEarlyText:
	text "Leaving early?"
	done

SafariZoneGateSafariZoneWorker1ReturnSafariBallsText:
	text "Please return any"
	line "Safari Balls you"
	cont "have left."
	done

SafariZoneGateSafariZoneWorker1GoodLuckText:
	text "Good Luck!"
	done

SafariZoneGateSafariZoneWorker1GoodHaulComeAgainText:
	text "Did you get a"
	line "good haul?"
	cont "Come again!"
	done

SafariZoneGateSafariZoneWorker1WouldYouLikeToJoinText:
	text "For just ¥500,"
	line "you can catch all"
	cont "the #mon you"
	cont "want in the park!"

	para "Would you like to"
	line "join the hunt?"
	done

SafariZoneGateSafariZoneWorker1ThatllBe500PleaseText:
	text "That'll be ¥500,"
	line "please!"

	para "We only use a"
	line "special # Ball"
	cont "here."

	para "<PLAYER> received"
	line "30 Safari Balls!"
	prompt

SafariZoneGateSafariZoneWorker1CallYouOnThePAText:
	text "We'll call you on"
	line "the Pa when you"
	cont "run out of time"
	cont "or Safari Balls!"
	done

SafariZoneGateSafariZoneWorker1PleaseComeAgainText:
	text "OK! Please come"
	line "again!"
	done

SafariZoneGateSafariZoneWorker1NotEnoughMoneyText:
	text "Oops! Not enough"
	line "money!"
	done

SafariZoneGateSafariZoneWorker2SafariZoneExplanationText:
	text "Safari Zone has 4"
	line "zones in it."

	para "Each zone has"
	line "different kinds"
	cont "of #mon. Use"
	cont "Safari Balls to"
	cont "catch them!"

	para "When you run out"
	line "of time or Safari"
	cont "BALLs, it's game"
	cont "over for you!"

	para "Before you go,"
	line "open an unused"
	cont "#mon Box so"
	cont "there's room for"
	cont "new #mon!"
	done

SafariZoneGateSafariZoneWorker2YoureARegularHereText:
	text "Sorry, you're a"
	line "regular here!"
	done

SafariZoneGateLowCostPayWhatYouHaveText:
	text "Oh, all right, pay"
	line "me what you have."

	para "But, I can't give"
	line "you all 30 Balls."
	done

SafariZoneGateLowCostPersistentText:
	text "You're persistent,"
	line "aren't you?"

	para "OK, you can go in"
	line "for free, but"
	cont "just this once!"
	done

SafariZoneGateLowCostHaveToPayText:
	text "I'm sorry, but you"
	line "have to pay to"
	cont "enter."
	done

SafariZoneGateLowCostCantEnterText:
	text "You can't enter"
	line "without paying!"
	done

SafariZoneGateLowCostNoMoneyNoEntryText:
	text "I said, no money,"
	line "no entry!"
	done

SafariZoneGateLowCostReadMyLipsText:
	text "Read my lips, NO!"
	line "Get it?"
	done
