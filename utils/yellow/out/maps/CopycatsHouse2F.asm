; yellow-import: generated sha1 fe12ed42873b782bd15d6085cb081b3135f76ee2 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
CopycatsHouse2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  1, COPYCATS_HOUSE_1F, 3

	def_coord_events

	def_bg_events
	bg_event  3,  5, BGEVENT_JUMPTEXT, CopycatsHouse2FSNESText
	bg_event  0,  1, BGEVENT_READ, CopycatsHouse2FPCScript
	bg_event  1,  1, BGEVENT_ITEM + NUGGET, EVENT_COPYCATS_HOUSE_2F_HIDDEN_NUGGET

	def_object_events
	object_event  4,  3, SPRITE_PICNICKER, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CopycatsHouse2FCopycatDoYouLikePokemonText, -1
	pokemon_event  4,  6, DODUO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, CopycatsHouse2FDoduoText, -1
	pokemon_event  5,  1, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, CopycatsHouse2FRareDollText, -1
	pokemon_event  2,  0, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, CopycatsHouse2FRareDollText, -1
	pokemon_event  1,  6, CLEFAIRY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, CopycatsHouse2FRareDollText, -1

	object_const_def
	const COPYCATSHOUSE2F_COPYCAT
	const COPYCATSHOUSE2F_DODUO
	const COPYCATSHOUSE2F_MONSTER
	const COPYCATSHOUSE2F_BIRD
	const COPYCATSHOUSE2F_FAIRY

CopycatsHouse2FPCScript:
; TODO(yellow): scripted in Yellow (CopycatsHouse2FPCText): text .CantSeeText; text .MySecretsText; text _CopycatsHouse2FPCMySecretsText; text _CopycatsHouse2FPCCantSeeText
	jumptext CopycatsHouse2FPCMySecretsText

CopycatsHouse2FCopycatDoYouLikePokemonText:
	text "<PLAYER>: Hi! Do"
	line "you like #mon?"

	para "<PLAYER>: Uh no, I"
	line "just asked you."

	para "<PLAYER>: Huh?"
	line "You're strange!"

	para "Copycat: Hmm?"
	line "Quit mimicking?"

	para "But, that's my"
	line "favorite hobby!"
	prompt

CopycatsHouse2FDoduoText:
	text "Doduo: Giiih!"

	para "Mirror Mirror On"
	line "The Wall, Who Is"
	cont "The Fairest One"
	cont "Of All?"
	done

CopycatsHouse2FRareDollText:
	text "This is a rare"
	line "#mon! Huh?"
	cont "It's only a doll!"
	done

CopycatsHouse2FSNESText:
	text "A game with Mario"
	line "wearing a bucket"
	cont "on his head!"
	done

CopycatsHouse2FPCMySecretsText:
	text "..."

	para "My Secrets!"

	para "Skill: Mimicry!"
	line "Hobby: Collecting"
	cont "dolls!"
	cont "Favorite #mon:"
	cont "Clefairy!"
	done

CopycatsHouse2FCopycatTM31PreReceiveText:
	text "Oh wow!"
	line "A # Doll!"

	para "For me?"
	line "Thank you!"

	para "You can have"
	line "this, then!"
	prompt

CopycatsHouse2FCopycatReceivedTM31Text:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

CopycatsHouse2FCopycatTM31Explanation1Text:
	text ""

	para "TM31 contains my"
	line "favorite, Mimic!"

	para "Use it on a good"
	line "#mon!@"
	text_end

CopycatsHouse2FCopycatTM31Explanation2Text:
	text "<PLAYER>: Hi!"
	line "Thanks for TM31!"

	para "<PLAYER>: Pardon?"

	para "<PLAYER>: Is it"
	line "that fun to mimic"
	cont "my every move?"

	para "Copycat: You bet!"
	line "It's a scream!"
	done

CopycatsHouse2FCopycatTM31NoRoomText:
	text "Don't you want"
	line "this?@"
	text_end

CopycatsHouse2FPCCantSeeText:
	text "Huh? Can't see!"
	done
