; yellow-import: generated sha1 1d0996f8893c25eb4118b8cab5cb26b44989a093 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
SafariZoneSecretHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_WEST, 7
	warp_event  3,  7, SAFARI_ZONE_WEST, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneSecretHouseFishingGuruYouHaveWonText, -1

	object_const_def
	const SAFARIZONESECRETHOUSE_FISHING_GURU

SafariZoneSecretHouseFishingGuruYouHaveWonText:
	text "Ah! Finally!"

	para "You're the first"
	line "person to reach"
	cont "the Secret House!"

	para "I was getting"
	line "worried that no"
	cont "one would win our"
	cont "campaign prize."

	para "Congratulations!"
	line "You have won!"
	prompt

SafariZoneSecretHouseFishingGuruReceivedHM03Text:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

SafariZoneSecretHouseFishingGuruHM03ExplanationText:
	text "HM03 is Surf!"

	para "#mon will be"
	line "able to ferry you"
	cont "across water!"

	para "And, this HM isn't"
	line "disposable! You"
	cont "can use it over"
	cont "and over!"

	para "You're super lucky"
	line "for winning this"
	cont "fabulous prize!"
	done

SafariZoneSecretHouseFishingGuruHM03NoRoomText:
	text "You don't have"
	line "room for this"
	cont "fabulous prize!"
	done
