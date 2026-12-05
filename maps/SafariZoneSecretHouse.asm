SafariZoneSecretHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_WEST, 7
	warp_event  3,  7, SAFARI_ZONE_WEST, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SafariZoneSecretHouseFishingGuruScript, -1

	object_const_def
	const SAFARIZONESECRETHOUSE_FISHING_GURU

SafariZoneSecretHouseFishingGuruScript:
	checkevent EVENT_GOT_HM03
	iftrue_jumptextfaceplayer SafariZoneSecretHouseFishingGuruHM03ExplanationText
	faceplayer
	opentext
	writetext SafariZoneSecretHouseFishingGuruYouHaveWonText
	verbosegivetmhm HM_SURF
	setevent EVENT_GOT_HM03
	endtext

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
