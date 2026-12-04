; yellow-import: generated sha1 0422eba87036a16ca5aeef4313cd77b8b24a9a5e (edit freely; any edit keeps --apply from overwriting it)
SSAnneBow_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 13,  6, SS_ANNE_3F, 1
	warp_event 13,  7, SS_ANNE_3F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnneBowSuperNerdText, -1
	object_event  4,  9, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnneBowSailor1Text, -1
	object_event  7, 11, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnneBowCooltrainerMText, -1
	object_event  4,  4, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSSAnneBowSailor2, -1
	object_event 10,  8, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSSAnneBowSailor3, -1

	object_const_def
	const SSANNEBOW_SUPER_NERD
	const SSANNEBOW_SAILOR1
	const SSANNEBOW_COOLTRAINER_M
	const SSANNEBOW_SAILOR2
	const SSANNEBOW_SAILOR3

GenericTrainerSSAnneBowSailor2:
	generictrainer SAILOR, HUGO, EVENT_BEAT_SS_ANNE_5_TRAINER_0, .SeenText, .BeatenText

	text "How many kinds of"
	line "#mon do you"
	cont "think there are?"
	done

.SeenText:
	text "Hey matey!"

	para "Let's do a little"
	line "jig!"
	done

.BeatenText:
	text "You're"
	line "impressive!"
	done

GenericTrainerSSAnneBowSailor3:
	generictrainer SAILOR, IKE, EVENT_BEAT_SS_ANNE_5_TRAINER_1, .SeenText, .BeatenText

	text "My Pa said there"
	line "are 100 kinds of"
	cont "#mon. I think"
	cont "there are more."
	done

.SeenText:
	text "Ahoy there!"
	line "Are you seasick?"
	done

.BeatenText:
	text "I was"
	line "just careless!"
	done

SSAnneBowSuperNerdText:
	text "The party's over."
	line "The ship will be"
	cont "departing soon."
	done

SSAnneBowSailor1Text:
	text "Scrubbing decks"
	line "is hard work!"
	done

SSAnneBowCooltrainerMText:
	text "Urf. I feel ill."

	para "I stepped out to"
	line "get some air."
	done
