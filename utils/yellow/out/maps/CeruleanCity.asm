; yellow-import: generated sha1 2bec30acc1e928b92dfe7895ce816b6c878dcee8 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 7 item(s); see utils/yellow/README.md
CeruleanCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CeruleanCityFlyPoint

	def_warp_events
	warp_event 27, 11, CERULEAN_TRASHED_HOUSE, 1
	warp_event 13, 15, CERULEAN_MELANIES_HOUSE, 1
	warp_event 19, 17, CERULEAN_POKECENTER, 1
	warp_event 30, 19, CERULEAN_GYM, 1
	warp_event 13, 25, BIKE_SHOP, 1
	warp_event 25, 25, CERULEAN_MART, 1
	warp_event  4, 11, CERULEAN_CAVE_1F, 1
	warp_event 27,  9, CERULEAN_TRASHED_HOUSE, 3
	warp_event  9, 11, CERULEAN_BADGE_HOUSE, 2
	warp_event  9,  9, CERULEAN_BADGE_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 23, 19, BGEVENT_JUMPTEXT, CeruleanCitySignText
	bg_event 17, 29, BGEVENT_JUMPTEXT, CeruleanCityTrainerTipsText
	bg_event 26, 25, BGEVENT_JUMPSTD, martsign
	bg_event 20, 17, BGEVENT_JUMPSTD, pokecentersign
	bg_event 11, 25, BGEVENT_JUMPTEXT, CeruleanCityBikeShopSign
	bg_event 27, 21, BGEVENT_JUMPTEXT, CeruleanCityGymSign
	bg_event 15,  8, BGEVENT_ITEM + RARE_CANDY, EVENT_CERULEAN_CITY_HIDDEN_RARE_CANDY

	def_object_events
	object_event 20,  2, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanCityRivalPreBattleText, EVENT_TOGGLE_CERULEAN_RIVAL
	object_event 30,  8, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeruleanCityRocketScript, EVENT_TOGGLE_CERULEAN_ROCKET ; trainer GRUNTM, GRUNTM_RICK
	object_event 31, 20, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanCityCooltrainerMText, -1
	object_event 15, 18, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanCitySuperNerd1Text, -1
	object_event  9, 21, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanCitySuperNerd2Text, -1
	object_event 28, 12, SPRITE_OFFICER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanCityGuardText, EVENT_TOGGLE_CERULEAN_GUARD_1
	object_event 29, 26, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanCityCooltrainerF1ElectrodeUseSonicboomText, -1
	object_event 28, 26, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_COMMAND, jumptext, CeruleanCityElectrodeTookASnoozeText, -1
	object_event  9, 27, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanCityCooltrainerF2Text, -1
	object_event  4, 12, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanCitySuperNerd3Text, EVENT_TOGGLE_CERULEAN_CAVE_GUY
	object_event 27, 12, SPRITE_OFFICER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanCityGuardText, EVENT_TOGGLE_CERULEAN_GUARD_2

	object_const_def
	const CERULEANCITY_RIVAL
	const CERULEANCITY_ROCKET
	const CERULEANCITY_COOLTRAINER_M
	const CERULEANCITY_SUPER_NERD1
	const CERULEANCITY_SUPER_NERD2
	const CERULEANCITY_GUARD1
	const CERULEANCITY_COOLTRAINER_F1
	const CERULEANCITY_ELECTRODE
	const CERULEANCITY_COOLTRAINER_F2
	const CERULEANCITY_SUPER_NERD3
	const CERULEANCITY_GUARD2

CeruleanCityFlyPoint:
	setflag ENGINE_FLYPOINT_CERULEAN
	endcallback

CeruleanCityRocketScript:
; TODO(yellow): scripted in Yellow (CeruleanCityRocketText): checks EVENT_BEAT_CERULEAN_ROCKET_THIEF; text .Text; text .IGiveUpText; call SaveEndBattleTextPointers; call EngageMapTrainer; call InitBattleEnemyParameters; text .IllReturnTheTMText; gives TM_DIG, 1; text .TM28NoRoomT…
	jumptext CeruleanCityRocketText

CeruleanCityRivalPreBattleText:
	text "<RIVAL>: Yo!"
	line "<PLAYER>!"

	para "You're still"
	line "struggling along"
	cont "back here?"

	para "I'm doing great!"
	line "I caught a bunch"
	cont "of strong and"
	cont "smart #mon!"

	para "Here, let me see"
	line "what you caught,"
	cont "<PLAYER>!"
	done

CeruleanCityRocketText:
	text "Hey! Stay out!"
	line "It's not your"
	cont "yard! Huh? Me?"

	para "I'm an innocent"
	line "bystander! Don't"
	cont "you believe me?"
	done

CeruleanCityCooltrainerMText:
	text "You're a trainer"
	line "too? Collecting,"
	cont "fighting, it's a"
	cont "tough life."
	done

CeruleanCitySuperNerd1Text:
	text "That bush in"
	line "front of the shop"
	cont "is in the way."

	para "There might be a"
	line "way around."
	done

CeruleanCitySuperNerd2Text:
	text "You're making an"
	line "encyclopedia on"
	cont "#mon? That"
	cont "sounds amusing."
	done

CeruleanCityGuardText:
	text "These poor people"
	line "here were robbed."

	para "We're positive"
	line "that Team Rocket"
	cont "is behind this"
	cont "terrible deed."

	para "Even our Police"
	line "Force has trouble"
	cont "with the ROCKETs!"
	done

CeruleanCityCooltrainerF1ElectrodeUseSonicboomText:
	text "OK! Electrode!"
	line "Use Sonicboom!"
	cont "Please Electrode,"
	cont "pay attention!"
	done

CeruleanCityElectrodeTookASnoozeText:
	text "Electrode took a"
	line "snooze..."
	done

CeruleanCityCooltrainerF2Text:
	text "I want a bright"
	line "red Bicycle!"

	para "I'll keep it at"
	line "home, so it won't"
	cont "get dirty!"
	done

CeruleanCitySuperNerd3Text:
	text "This is Cerulean"
	line "Cave! Horribly"
	cont "strong #mon"
	cont "live in there!"

	para "The #mon League"
	line "champion is the"
	cont "only person who"
	cont "is allowed in!"
	done

CeruleanCitySignText:
	text "Cerulean City"
	line "A Mysterious,"
	cont "Blue Aura"
	cont "Surrounds It"
	done

CeruleanCityTrainerTipsText:
	text "Trainer Tips"

	para "Pressing B Button"
	line "during evolution"
	cont "cancels the whole"
	cont "process."
	done

CeruleanCityBikeShopSign:
	text "Grass and caves"
	line "handled easily!"
	cont "Bike Shop"
	done

CeruleanCityGymSign:
	text "Cerulean City"
	line "#mon Gym"
	cont "Leader: Misty"

	para "The Tomboyish"
	line "Mermaid!"
	done

CeruleanCityRivalDefeatedText:
	text "Hey!"
	line "Take it easy!"
	cont "You won already!"
	prompt

CeruleanCityRivalVictoryText:
	text "Heh!"
	line "You're no match"
	cont "for my genius!"
	prompt

CeruleanCityRivalIWentToBillsText:
	text "<RIVAL>: Hey,"
	line "guess what?"

	para "I went to Bill's"
	line "and got him to"
	cont "show me his rare"
	cont "#mon!"

	para "That added a lot"
	line "of pages to my"
	cont "#Dex!"

	para "After all, Bill's"
	line "world famous as a"
	cont "#Maniac!"

	para "He invented the"
	line "#mon Storage"
	cont "System on PC!"

	para "Since you're using"
	line "his system, go"
	cont "thank him!"

	para "Well, I better"
	line "get rolling!"
	cont "Smell ya later!"
	done

CeruleanCityRocketReceivedTM28Text:
	text "<PLAYER> recovered"
	line "TM28!@"
	text_end

CeruleanCityRocketIBetterGetMovingText:
	text ""

	para "I better get"
	line "moving! Bye!@"
	text_end

CeruleanCityRocketTM28NoRoomText:
	text "Make room for"
	line "this!"

	para "I can't run until"
	line "I give it to you!"
	done

CeruleanCityRocketIGiveUpText:
	text "Stop!"
	line "I give up! I'll"
	cont "leave quietly!"
	prompt

CeruleanCityRocketIllReturnTheTMText:
	text "OK! I'll return"
	line "the TM I stole!"
	prompt

CeruleanCityCooltrainerF1ElectrodePunchText:
	text "Electrode, Tackle!"
	line "No! You blew it"
	cont "again!"
	done

CeruleanCityCooltrainerF1ElectrodeWithdrawText:
	text "Electrode, Swift!"
	line "No! That's wrong!"

	para "Training #mon"
	line "is difficult!"

	para "Your #mon's"
	line "obedience depends"
	cont "on your abilities"
	cont "as a trainer!"
	done

CeruleanCityElectrodeIsLoafingAroundText:
	text "Electrode is"
	line "loafing around..."
	done

CeruleanCityElectrodeTurnedAwayText:
	text "Electrode turned"
	line "away..."
	done

CeruleanCityElectrodeIgnoredOrdersText:
	text "Electrode"
	line "ignored orders..."
	done
