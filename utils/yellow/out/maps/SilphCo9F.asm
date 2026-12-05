; yellow-import: generated sha1 b06f06f8979ca24301773a327e443fb3277839f5 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
SilphCo9F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 14,  0, SILPH_CO_10F, 1
	warp_event 16,  0, SILPH_CO_8F, 1
	warp_event 18,  0, SILPH_CO_ELEVATOR, 1
	warp_event  9,  3, SILPH_CO_3F, 8
	warp_event 17, 15, SILPH_CO_5F, 5

	def_coord_events

	def_bg_events
	bg_event  2, 15, BGEVENT_ITEM + MAX_POTION, EVENT_SILPH_CO_9F_HIDDEN_MAX_POTION

	def_object_events
	object_event  3, 14, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo9FNurseYouLookTiredText, -1
	object_event  2,  4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSilphCo9FRocket1, EVENT_TOGGLE_SILPH_CO_9F_1
	object_event 21, 13, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSilphCo9FScientist, EVENT_TOGGLE_SILPH_CO_9F_2
	object_event 13, 16, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSilphCo9FRocket2, EVENT_TOGGLE_SILPH_CO_9F_3

	object_const_def
	const SILPHCO9F_NURSE
	const SILPHCO9F_ROCKET1
	const SILPHCO9F_SCIENTIST
	const SILPHCO9F_ROCKET2

; yellow: SilphCo9F_Script also calls: SilphCo9FGateCallbackScript

GenericTrainerSilphCo9FRocket1:
	generictrainer GRUNTM, ROD, EVENT_BEAT_SILPH_CO_9F_TRAINER_0, .SeenText, .BeatenText

	text "If I had started"
	line "as a trainer at"
	cont "your age..."
	done

.SeenText:
	text "Your #mon seem"
	line "to adore you, kid!"
	done

.BeatenText:
	text "Ghaaah!"
	done

GenericTrainerSilphCo9FScientist:
	generictrainer SCIENTIST, RUDY, EVENT_BEAT_SILPH_CO_9F_TRAINER_1, .SeenText, .BeatenText

	text "Exploiting weak"
	line "spots does work!"
	cont "Think about"
	cont "element types!"
	done

.SeenText:
	text "Your #mon have"
	line "weak points! I"
	cont "can nail them!"
	done

.BeatenText:
	text "You"
	line "hammered me!"
	done

GenericTrainerSilphCo9FRocket2:
	generictrainer GRUNTM, GRUNTM_ROSS, EVENT_BEAT_SILPH_CO_9F_TRAINER_2, .SeenText, .BeatenText

	text "My brothers will"
	line "avenge me!"
	done

.SeenText:
	text "I am one of the 4"
	line "Rocket Brothers!"
	done

.BeatenText:
	text "Warg!"
	line "Brothers, I lost!"
	done

SilphCo9FNurseYouLookTiredText:
	text "You look tired!"
	line "You should take a"
	cont "quick nap!"
	prompt

SilphCo9FNurseDontGiveUpText:
	text "Don't give up!"
	done

SilphCo9FNurseThankYouText:
	text "Thank you so"
	line "much!"
	done
