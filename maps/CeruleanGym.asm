CeruleanGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 13, CERULEAN_CITY, 4
	warp_event  5, 13, CERULEAN_CITY, 4

	def_coord_events

	def_bg_events
	bg_event  3, 11, BGEVENT_READ, CeruleanGymStatue
	bg_event  6, 11, BGEVENT_READ, CeruleanGymStatue

	def_object_events
	object_event  4,  2, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeruleanGymMistyScript, -1 ; trainer MISTY, 1
	object_event  2,  3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerCeruleanGymCooltrainerF, -1
	object_event  8,  7, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerCeruleanGymSwimmer, -1
	object_event  7, 10, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeruleanGymGymGuideScript, -1

	object_const_def
	const CERULEANGYM_MISTY
	const CERULEANGYM_COOLTRAINER_F
	const CERULEANGYM_SWIMMER
	const CERULEANGYM_GYM_GUIDE

; yellow: CeruleanGym_Script also calls: .LoadNames

CeruleanGymMistyScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_MISTY
	iftruefwd .FightDone
	writetext CeruleanGymMistyPreBattleText
	waitbutton
	closetext
	winlosstext CeruleanGymMistyReceivedCascadeBadgeText, 0
	loadtrainer MISTY, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_MISTY
	setevent EVENT_BEAT_CERULEAN_GYM_TRAINER_0
	setevent EVENT_BEAT_CERULEAN_GYM_TRAINER_1
	opentext
	givebadge CASCADEBADGE
.FightDone:
	checkevent EVENT_GOT_TM11
	iftrue_jumpopenedtext CeruleanGymMistyTM11ExplanationText
	writetext CeruleanGymMistyCascadeBadgeInfoText
	promptbutton
	verbosegivetmhm TM_WATER_PULSE ; Yellow: TM11 Bubblebeam
	setevent EVENT_GOT_TM11
	endtext

CeruleanGymGymGuideScript:
	checkevent EVENT_BEAT_MISTY
	iftrue_jumptextfaceplayer CeruleanGymGymGuideBeatMistyText
	jumptextfaceplayer CeruleanGymGymGuideChampInMakingText

GenericTrainerCeruleanGymCooltrainerF:
	generictrainer JR_TRAINER_F, CRISSY, EVENT_BEAT_CERULEAN_GYM_TRAINER_0, .SeenText, .BeatenText

	text "You have to face"
	line "other trainers to"
	cont "find out how good"
	cont "you really are."
	done

.SeenText:
	text "I'm more than good"
	line "enough for you!"

	para "Misty can wait!"
	done

.BeatenText:
	text "You"
	line "overwhelmed me!"
	done

GenericTrainerCeruleanGymSwimmer:
	generictrainer SWIMMERM, SWIMMERM_OTTO, EVENT_BEAT_CERULEAN_GYM_TRAINER_1, .SeenText, .BeatenText

	text "Misty is going to"
	line "keep improving!"

	para "She won't lose to"
	line "someone like you!"
	done

.SeenText:
	text "Splash!"

	para "I'm first up!"
	line "Let's do it!"
	done

.BeatenText:
	text "That"
	line "can't be!"
	done

CeruleanGymStatue:
	gettrainername MISTY, 1, STRING_BUFFER_4
	checkflag ENGINE_CASCADEBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	jumpstd gymstatue2

CeruleanGymMistyPreBattleText:
	text "Hi, you're a new"
	line "face!"

	para "What's your policy"
	line "on #mon? What"
	cont "is your approach?"

	para "My policy is an"
	line "all-out offensive"
	cont "with water-type"
	cont "#mon!"

	para "Misty, the world-"
	line "famous beauty, is"
	cont "your host!"

	para "Are you ready,"
	line "sweetie?"
	done

CeruleanGymGymGuideChampInMakingText:
	text "Yo! Champ in"
	line "making!"

	para "Here's my advice!"

	para "The Leader, Misty,"
	line "is a pro who uses"
	cont "water #mon!"

	para "You can drain all"
	line "their water with"
	cont "plant #mon!"

	para "Or, zap them with"
	line "electricity!"
	done

CeruleanGymMistyTM11ExplanationText:
	text "TM63 teaches"
	line "Water Pulse!"

	para "Use it on an"
	line "aquatic #mon!"
	done

CeruleanGymMistyCascadeBadgeInfoText:
	text "The Cascadebadge"
	line "makes all #mon"
	cont "up to L30 obey!"

	para "That includes"
	line "even outsiders!"

	para "There's more, you"
	line "can now use Cut"
	cont "anytime!"

	para "You can Cut down"
	line "small bushes to"
	cont "open new paths!"

	para "You can also have"
	line "my favorite TM!"
	done

CeruleanGymMistyReceivedCascadeBadgeText:
	text "I can't"
	line "believe I lost!"

	para "All right!"

	para "You can have the"
	line "Cascadebadge to"
	cont "show you beat me!"
	done

CeruleanGymGymGuideBeatMistyText:
	text "You beat Misty!"
	line "What'd I tell ya?"

	para "You and me, kid,"
	line "we make a pretty"
	cont "darn good team!"
	done
