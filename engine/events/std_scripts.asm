StdScripts::
; entries correspond to std constants; all scripts must be in this bank
	table_width 2
	dw PokeCenterNurseScript
	dw DifficultBookshelfScript
	dw PictureBookshelfScript
	dw MagazineBookshelfScript
	dw TeamRocketOathScript
	dw IncenseBurnerScript
	dw MerchandiseShelfScript
	dw TownMapScript
	dw WindowScript
	dw TVScript
	dw Radio1Script
	dw Radio2Script
	dw TrashCanScript
	dw StrengthBoulderScript
	dw SmashRockScript
	dw PokeCenterSignScript
	dw MartSignScript
	dw ElevatorButtonScript
	dw DayToTextScript
	dw BugContestResultsWarpScript
	dw BugContestResultsScript
	dw GymStatue0Script
	dw GymStatue1Script
	dw GymStatue2Script
	dw GymStatue3Script
	dw PCScript
	dw GameCornerCoinVendorScript
	dw HappinessCheckScript
	dw CutTreeScript
	dw RefrigeratorScript
	dw SinkScript
	dw StoveScript
	dw VendingMachineScript
	dw CableClubReceptionistScript
	assert_table_length NUM_STDSCRIPTS

CableClubReceptionistScript: ; Yellow's line with no link cable
	faceplayer
	farjumptext _CableClubReservedText

PokeCenterNurseScript:
	opentext
	checkevent EVENT_NURSE_SAW_TRAINER_STAR
	iftruefwd .star_center
	checktime 1 << MORN
	iftruefwd .morn
	checktime 1 << DAY
	iftruefwd .day
	checktime 1 << EVE
	iftruefwd .eve
	checktime 1 << NITE
	iftruefwd .nite
	sjumpfwd .ok

.morn
	checkevent EVENT_WELCOMED_TO_POKECOM_CENTER
	iftruefwd .morn_center
	checkevent EVENT_WELCOMING_TO_POKECOM_CENTER
	iffalsefwd .morn_center
	farwritetext PokeComNurseMornText
	promptbutton
	setevent EVENT_WELCOMED_TO_POKECOM_CENTER
	sjumpfwd .ok
.morn_center
	farwritetext NurseMornText
	promptbutton
	sjumpfwd .ok

.day
	checkevent EVENT_WELCOMED_TO_POKECOM_CENTER
	iftruefwd .day_center
	checkevent EVENT_WELCOMING_TO_POKECOM_CENTER
	iffalsefwd .day_center
	farwritetext PokeComNurseDayText
	promptbutton
	setevent EVENT_WELCOMED_TO_POKECOM_CENTER
	sjumpfwd .ok
.day_center
	farwritetext NurseDayText
	promptbutton
	sjumpfwd .ok

.eve
	checkevent EVENT_WELCOMED_TO_POKECOM_CENTER
	iftruefwd .eve_center
	checkevent EVENT_WELCOMING_TO_POKECOM_CENTER
	iffalsefwd .eve_center
	farwritetext PokeComNurseEveText
	promptbutton
	setevent EVENT_WELCOMED_TO_POKECOM_CENTER
	sjumpfwd .ok
.eve_center
	farwritetext NurseEveText
	promptbutton
	sjumpfwd .ok

.nite
	checkevent EVENT_WELCOMED_TO_POKECOM_CENTER
	iftruefwd .nite_center
	checkevent EVENT_WELCOMING_TO_POKECOM_CENTER
	iffalsefwd .nite_center
	farwritetext PokeComNurseNiteText
	promptbutton
	setevent EVENT_WELCOMED_TO_POKECOM_CENTER
	sjumpfwd .ok
.nite_center
	farwritetext NurseNiteText
	promptbutton
	; fallthrough

.ok
	readvar VAR_TRAINER_STARS
	ifequalfwd 0, .ask_heal
	farwritetext NurseTrainerStarText
	setevent EVENT_NURSE_SAW_TRAINER_STAR
	sjumpfwd .answer_heal

.ask_heal
	farwritetext NurseAskHealText
.answer_heal
	yesorno
	iffalsefwd .goodbye
	sjumpfwd .heal_pokemon

.star_center
	farwritetext NurseTheUsualText
	yesorno
	iffalsefwd .goodbye
.heal_pokemon
	farwritetext NurseTakePokemonText
	pause 20
	turnobject LAST_TALKED, LEFT
	pause 10
	special HealParty
	callasm RefreshFollowingPikachu
	special SaveMusic
	playmusic MUSIC_NONE
	setval 0 ; Machine is at a Pokemon Center
	special HealMachineAnim
	pause 30
	special RestoreMusic
	turnobject LAST_TALKED, DOWN
	pause 10

	checkphonecall ; elm already called about pokerus
	iftruefwd .no
	checkflag ENGINE_CAUGHT_POKERUS ; nurse already talked about pokerus
	iftruefwd .no
	special SpecialCheckPokerus
	iftruefwd .pokerus
.no

	farwritetext NurseReturnPokemonText
	pause 20

.goodbye
	farwritetext NurseGoodbyeText

	turnobject LAST_TALKED, UP
	pause 10
	turnobject LAST_TALKED, DOWN
	pause 10

	waitbutton
	closetext
	sjumpfwd .done

.pokerus
	; already cleared earlier in the script
	checkevent EVENT_WELCOMED_TO_POKECOM_CENTER
	iftruefwd .pokerus_comcenter
	farwritetext NursePokerusText
	waitbutton
	closetext
	sjumpfwd .pokerus_done

.pokerus_comcenter
	farwritetext PokeComNursePokerusText
	waitbutton
	closetext

.pokerus_done
	setflag ENGINE_CAUGHT_POKERUS
	specialphonecall SPECIALCALL_POKERUS
.done
	turnobject PLAYER, DOWN
	end

DifficultBookshelfScript:
	farjumptext DifficultBookshelfText

PictureBookshelfScript:
	farjumptext PictureBookshelfText

MagazineBookshelfScript:
	farjumptext MagazineBookshelfText

TeamRocketOathScript:
	farjumptext TeamRocketOathText

IncenseBurnerScript:
	farjumptext IncenseBurnerText

MerchandiseShelfScript:
	farjumptext MerchandiseShelfText

RefrigeratorScript:
	farjumptext RefrigeratorText

SinkScript:
	farjumptext SinkText

StoveScript:
	farjumptext StoveText

TownMapScript:
	opentext
	farwritetext TownMapText
	waitbutton
	special Special_TownMap
	endtext

WindowScript:
	farjumptext WindowText

TVScript:
	readvar VAR_FACING
	ifnotequal UP, WrongSideScript
	farjumptext TVText

WrongSideScript:
	farjumptext WrongSideText

Radio1Script:
	callasm IsKantoRadioOffAir
	iftruefwd RadioOffAirScript
	opentext
	setval MAPRADIO_POKEMON_CHANNEL
	special MapRadio
	endtext

Radio2Script:
	callasm IsKantoRadioOffAir
	iftruefwd RadioOffAirScript
	opentext
	setval MAPRADIO_LUCKY_CHANNEL
	special MapRadio
	endtext

RadioOffAirScript:
	farjumptext RadioOffAirText

IsKantoRadioOffAir:
	call RegionCheck
	ld a, e
	cp KANTO_REGION
	jr nz, .no
	ld a, [wPokegearFlags]
	bit 3, a
	ld a, TRUE
	jr z, .ok
.no
	xor a ; ld a, FALSE
.ok
	ldh [hScriptVar], a
	ret

TrashCanScript:
	farjumptext TrashCanText

PCScript:
	readvar VAR_FACING
	ifnotequal UP, WrongSideScript
	opentext
	special PokemonCenterPC
	callasm RefreshFollowingPikachu ; deposited or withdrawn
	endtext

ElevatorButtonScript:
	pause 15
	playsound SFX_ELEVATOR_END
	end

StrengthBoulderScript:
	farsjump AskStrengthScript

SmashRockScript:
	farsjump AskRockSmashScript

PokeCenterSignScript:
	farjumptext PokeCenterSignText

MartSignScript:
	farjumptext MartSignText

DayToTextScript:
	readvar VAR_WEEKDAY
	ifequalfwd MONDAY, .Monday
	ifequalfwd TUESDAY, .Tuesday
	ifequalfwd WEDNESDAY, .Wednesday
	ifequalfwd THURSDAY, .Thursday
	ifequalfwd FRIDAY, .Friday
	ifequalfwd SATURDAY, .Saturday
	getstring .SundayText, STRING_BUFFER_3
	end
.Monday:
	getstring .MondayText, STRING_BUFFER_3
	end
.Tuesday:
	getstring .TuesdayText, STRING_BUFFER_3
	end
.Wednesday:
	getstring .WednesdayText, STRING_BUFFER_3
	end
.Thursday:
	getstring .ThursdayText, STRING_BUFFER_3
	end
.Friday:
	getstring .FridayText, STRING_BUFFER_3
	end
.Saturday:
	getstring .SaturdayText, STRING_BUFFER_3
	end
.SundayText:
	db "Sunday@"
.MondayText:
	db "Monday@"
.TuesdayText:
	db "Tuesday@"
.WednesdayText:
	db "Wednesday@"
.ThursdayText:
	db "Thursday@"
.FridayText:
	db "Friday@"
.SaturdayText:
	db "Saturday@"

; No Bug Contest in Kanto: a stray timer just aborts the contest.
BugContestResultsWarpScript:
BugContestResultsScript:
	farsjump Script_AbortBugContest

GymStatue0Script:
	getcurlandmarkname STRING_BUFFER_3
	opentext
	farwritetext GymStatue_CityGymText
	waitendtext

GymStatue1Script:
	getcurlandmarkname STRING_BUFFER_3
	opentext
	farwritetext GymStatue_CityGymText
	promptbutton
	farwritetext GymStatue_WinningTrainersText
	waitendtext

GymStatue2Script:
	getcurlandmarkname STRING_BUFFER_3
	opentext
	farwritetext GymStatue_CityGymText
	promptbutton
	farwritetext GymStatue_TwoWinningTrainersText
	waitendtext

GymStatue3Script:
	getcurlandmarkname STRING_BUFFER_3
	opentext
	farwritetext GymStatue_CityGymText
	promptbutton
	farwritetext GymStatue_ThreeWinningTrainersText
	waitendtext

GameCornerCoinVendorScript:
	faceplayer
	opentext
	farwritetext CoinVendor_WelcomeText
	promptbutton
	checkkeyitem COIN_CASE
	iftruefwd CoinVendor_IntroScript
	farwritetext CoinVendor_NoCoinCaseText
	waitendtext

CoinVendor_IntroScript:
	farwritetext CoinVendor_IntroText

.loop
	special Special_DisplayMoneyAndCoinBalance
	loadmenu .MenuDataHeader
	verticalmenu
	closewindow
	ifequalfwd $1, .Buy50
	ifequalfwd $2, .Buy500
	sjumpfwd .Cancel

.Buy50:
	checkcoins MAX_COINS - 50
	ifequalfwd HAVE_MORE, .CoinCaseFull
	checkmoney YOUR_MONEY, 1000
	ifequalfwd HAVE_LESS, .NotEnoughMoney
	givecoins 50
	takemoney YOUR_MONEY, 1000
	waitsfx
	playsound SFX_TRANSACTION
	farwritetext CoinVendor_Buy50CoinsText
	waitbutton
	sjump .loop

.Buy500:
	checkcoins MAX_COINS - 500
	ifequalfwd HAVE_MORE, .CoinCaseFull
	checkmoney YOUR_MONEY, 10000
	ifequalfwd HAVE_LESS, .NotEnoughMoney
	givecoins 500
	takemoney YOUR_MONEY, 10000
	waitsfx
	playsound SFX_TRANSACTION
	farwritetext CoinVendor_Buy500CoinsText
	waitbutton
	sjump .loop

.NotEnoughMoney:
	farwritetext CoinVendor_NotEnoughMoneyText
	waitendtext

.CoinCaseFull:
	farwritetext CoinVendor_CoinCaseFullText
	waitendtext

.Cancel:
	farwritetext CoinVendor_CancelText
	waitendtext

.MenuDataHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 4, 15, 11
	dw .MenuData2
	db 1 ; default option

.MenuData2:
	db $80 ; flags
	db 3 ; items
	db " 50 :  ¥1000@"
	db "500 : ¥10000@"
	db "Cancel@"

HappinessCheckScript:
	faceplayer
	opentext
	special GetFirstPokemonHappiness
	ifless 50, .Unhappy
	ifless 150, .KindaHappy
	farwritetext HappinessText3
	waitendtext

.KindaHappy:
	farwritetext HappinessText2
	waitendtext

.Unhappy:
	farwritetext HappinessText1
	waitendtext

CutTreeScript:
	farsjump AskCutTreeScript

VendingMachineScript:
	opentext
	farwritetext VendingMachineText
.Start:
	special PlaceMoneyTopRight
	loadmenu .MenuData
	verticalmenu
	closewindow
	ifequalfwd $1, .FreshWater
	ifequalfwd $2, .SodaPop
	ifequalfwd $3, .Lemonade
	endtext

.FreshWater:
	checkmoney YOUR_MONEY, 200
	ifequalfwd HAVE_LESS, .NotEnoughMoney
	giveitem FRESH_WATER, iffalsefwd .NotEnoughSpace
	takemoney YOUR_MONEY, 200
	getitemname FRESH_WATER, STRING_BUFFER_3
	scall .VendItem
	random $20
	ifnotequal $0, .Start
	giveitem FRESH_WATER, iffalse .Start
	getitemname FRESH_WATER, STRING_BUFFER_3
	sjumpfwd .ExtraItem

.SodaPop:
	checkmoney YOUR_MONEY, 300
	ifequalfwd HAVE_LESS, .NotEnoughMoney
	giveitem SODA_POP, iffalsefwd .NotEnoughSpace
	takemoney YOUR_MONEY, 300
	getitemname SODA_POP, STRING_BUFFER_3
	scall .VendItem
	random $20
	ifnotequal $0, .Start
	giveitem SODA_POP, iffalse .Start
	getitemname SODA_POP, STRING_BUFFER_3
	sjumpfwd .ExtraItem

.Lemonade:
	checkmoney YOUR_MONEY, 350
	ifequalfwd HAVE_LESS, .NotEnoughMoney
	giveitem LEMONADE, iffalsefwd .NotEnoughSpace
	takemoney YOUR_MONEY, 350
	getitemname LEMONADE, STRING_BUFFER_3
	scall .VendItem
	random $20
	ifnotequal $0, .Start
	giveitem LEMONADE, iffalse .Start
	getitemname LEMONADE, STRING_BUFFER_3
	sjumpfwd .ExtraItem

.VendItem:
	pause 10
	playsound SFX_ENTER_DOOR
	farwritetext VendingMachineClangText
	special ShowItemIcon
	promptbutton
	itemnotify
	end

.ExtraItem:
	pause 10
	playsound SFX_ENTER_DOOR
	farwritetext VendingMachineScoreText
	special ShowItemIcon
	promptbutton
	itemnotify
	sjump .Start

.NotEnoughMoney:
	farwritetext VendingMachineNoMoneyText
	waitbutton
	sjump .Start

.NotEnoughSpace:
	farwritetext VendingMachineNoSpaceText
	waitbutton
	sjump .Start

.MenuData:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 19, 11
	dw .MenuData2
	db 1 ; default option

.MenuData2:
	db $80 ; flags
	db 4 ; items
	db "Fresh Water  ¥200@"
	db "Soda Pop     ¥300@"
	db "Lemonade     ¥350@"
	db "Cancel@"
