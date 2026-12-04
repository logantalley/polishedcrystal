; yellow-import: generated sha1 d6e85034a090406a2e685fbc0171f6d9ee0c11b3 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
NameRatersHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, LAVENDER_TOWN, 6
	warp_event  3,  7, LAVENDER_TOWN, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, NameRatersHouseNameRaterWantMeToRateText, -1

	object_const_def
	const NAMERATERSHOUSE_NAME_RATER

NameRatersHouseNameRaterWantMeToRateText:
	text "Hello, hello!"
	line "I am the official"
	cont "Name Rater!"

	para "Want me to rate"
	line "the nicknames of"
	cont "your #mon?"
	done

NameRatersHouseNameRaterWhichPokemonText:
	text "Which #mon"
	line "should I look at?"
	prompt

NameRatersHouseNameRaterGiveItANiceNameText:
	; TODO(yellow): text_ram wNameBuffer -> wStringBuffer1 (verify)
	text_ram wStringBuffer1
	text ", is it?"
	line "That is a decent"
	cont "nickname!"

	para "But, would you"
	line "like me to give"
	cont "it a nicer name?"

	para "How about it?"
	done

NameRatersHouseNameRaterWhatShouldWeNameItText:
	text "Fine! What should"
	line "we name it?"
	prompt

NameRatersHouseNameRaterPokemonHasBeenRenamedText:
	; TODO(yellow): text_ram wBuffer -> wStringBuffer1 (verify)
	text "OK! This #mon"
	line "has been renamed"
	cont "@"
	text_ram wStringBuffer1
	text "!"

	para "That's a better"
	line "name than before!"
	done

NameRatersHouseNameRaterComeAnyTimeYouLikeText:
	text "Fine! Come any-"
	line "time you like!"
	done

NameRatersHouseNameRaterATrulyImpeccableNameText:
	; TODO(yellow): text_ram wNameBuffer -> wStringBuffer1 (verify)
	; TODO(yellow): text_ram wNameBuffer -> wStringBuffer1 (verify)
	text_ram wStringBuffer1
	text ", is it?"
	line "That is a truly"
	cont "impeccable name!"

	para "Take good care of"
	line "@"
	text_ram wStringBuffer1
	text "!"
	done
