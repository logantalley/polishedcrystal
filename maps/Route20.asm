Route20_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, Route20SeafoamBouldersCallback

	def_warp_events
	warp_event 48,  5, SEAFOAM_ISLANDS_1F, 1
	warp_event 58,  9, SEAFOAM_ISLANDS_1F, 3

	def_coord_events

	def_bg_events
	bg_event 51,  7, BGEVENT_JUMPTEXT, Route20SeafoamIslandsSignText
	bg_event 57, 11, BGEVENT_JUMPTEXT, Route20SeafoamIslandsSignText

	def_object_events
	object_event 87,  8, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute20Swimmer1, -1
	object_event 68, 11, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute20Swimmer2, -1
	object_event 45, 10, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute20Swimmer3, -1
	object_event 55, 14, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute20Swimmer4, -1
	object_event 38, 13, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute20Swimmer5, -1
	object_event 87, 13, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute20Swimmer6, -1
	object_event 34,  9, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute20CooltrainerM, -1
	object_event 25,  7, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute20Swimmer7, -1
	object_event 24, 12, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute20Swimmer8, -1
	object_event 15,  8, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute20Swimmer9, -1

	object_const_def
	const ROUTE20_SWIMMER1
	const ROUTE20_SWIMMER2
	const ROUTE20_SWIMMER3
	const ROUTE20_SWIMMER4
	const ROUTE20_SWIMMER5
	const ROUTE20_SWIMMER6
	const ROUTE20_COOLTRAINER_M
	const ROUTE20_SWIMMER7
	const ROUTE20_SWIMMER8
	const ROUTE20_SWIMMER9

; yellow: Route20_Script also calls: Route20BoulderScript

Route20SeafoamBouldersCallback:
; Yellow's Route20BoulderScript: leaving Seafoam resets the solved boulders
	checkevent EVENT_IN_SEAFOAM_ISLANDS
	iffalsefwd .done
	clearevent EVENT_IN_SEAFOAM_ISLANDS
	checkevent EVENT_SEAFOAM3_BOULDER1_DOWN_HOLE
	iffalsefwd .next
	checkevent EVENT_SEAFOAM3_BOULDER2_DOWN_HOLE
	iffalsefwd .next
	clearevent EVENT_TOGGLE_SEAFOAM_ISLANDS_1F_BOULDER_1
	clearevent EVENT_TOGGLE_SEAFOAM_ISLANDS_1F_BOULDER_2
	setevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B1F_BOULDER_1
	setevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B1F_BOULDER_2
	setevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B2F_BOULDER_1
	setevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B2F_BOULDER_2
	setevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_3
	setevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_4
.next:
	checkevent EVENT_SEAFOAM4_BOULDER1_DOWN_HOLE
	iffalsefwd .done
	checkevent EVENT_SEAFOAM4_BOULDER2_DOWN_HOLE
	iffalsefwd .done
	clearevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_1
	clearevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_2
	setevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B4F_BOULDER_1
	setevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B4F_BOULDER_2
.done:
	endcallback

GenericTrainerRoute20Swimmer1:
	generictrainer SWIMMERM, FRANKIE, EVENT_BEAT_ROUTE_20_TRAINER_0, .SeenText, .BeatenText

	text "I wish I could"
	line "ride my #mon."
	done

.SeenText:
	text "The water is"
	line "shallow here."
	done

.BeatenText:
	text "Splash!"
	done

GenericTrainerRoute20Swimmer2:
	generictrainer BEAUTY, RAE, EVENT_BEAT_ROUTE_20_TRAINER_1, .SeenText, .BeatenText

	text "There's a huge"
	line "cavern underneath"
	cont "this island."
	done

.SeenText:
	text "Seafoam is a"
	line "quiet getaway!"
	done

.BeatenText:
	text "Quit it!"
	done

GenericTrainerRoute20Swimmer3:
	generictrainer BEAUTY, BEAUTY_HOPE, EVENT_BEAT_ROUTE_20_TRAINER_2, .SeenText, .BeatenText

	text "Want to float"
	line "with me?"
	done

.SeenText:
	text "I love floating"
	line "with the fishes!"
	done

.BeatenText:
	text "Yowch!"
	done

GenericTrainerRoute20Swimmer4:
	generictrainer JR_TRAINER_F, BETH, EVENT_BEAT_ROUTE_20_TRAINER_3, .SeenText, .BeatenText

	text "Seafoam used to"
	line "be one island!"
	done

.SeenText:
	text "Are you on"
	line "vacation too?"
	done

.BeatenText:
	text "No"
	line "mercy at all!"
	done

GenericTrainerRoute20Swimmer5:
	generictrainer SWIMMERM, LUIS, EVENT_BEAT_ROUTE_20_TRAINER_4, .SeenText, .BeatenText

	text "I should've been"
	line "buffing up my"
	cont "#mon, not me!"
	done

.SeenText:
	text "Check out my buff"
	line "physique!"
	done

.BeatenText:
	text "Wimpy!"
	done

GenericTrainerRoute20Swimmer6:
	generictrainer SWIMMERM, ELMO, EVENT_BEAT_ROUTE_20_TRAINER_5, .SeenText, .BeatenText

	text "Riding a #mon"
	line "sure looks fun!"
	done

.SeenText:
	text "Why are you"
	line "riding a #mon?"
	cont "Can't you swim?"
	done

.BeatenText:
	text "Ouch!"
	line "Torpedoed!"
	done

GenericTrainerRoute20CooltrainerM:
	generictrainer BIRD_KEEPER, BERT, EVENT_BEAT_ROUTE_20_TRAINER_6, .SeenText, .BeatenText

	text "My birds can't"
	line "Fly me back!"
	done

.SeenText:
	text "I rode my bird"
	line "#mon here!"
	done

.BeatenText:
	text "Oh"
	line "no!"
	done

GenericTrainerRoute20Swimmer7:
	generictrainer BEAUTY, IVY, EVENT_BEAT_ROUTE_20_TRAINER_7, .SeenText, .BeatenText

	text "Will my pearls"
	line "grow bigger"
	cont "inside Cloyster?"
	done

.SeenText:
	text "My boy friend gave"
	line "me big pearls!"
	done

.BeatenText:
	text "Don't"
	line "touch my pearls!"
	done

GenericTrainerRoute20Swimmer8:
	generictrainer JR_TRAINER_F, SUE, EVENT_BEAT_ROUTE_20_TRAINER_8, .SeenText, .BeatenText

	text "#mon have"
	line "taken over an"
	cont "abandoned mansion"
	cont "on Cinnabar!"
	done

.SeenText:
	text "I swam here from"
	line "Cinnabar Island!"
	done

.BeatenText:
	text "I'm"
	line "so disappointed!"
	done

GenericTrainerRoute20Swimmer9:
	generictrainer BEAUTY, BEAUTY_JILL, EVENT_BEAT_ROUTE_20_TRAINER_9, .SeenText, .BeatenText

	text "Cinnabar is a "
	line "volcanic island!"
	done

.SeenText:
	text "Cinnabar, in the"
	line "west, has a Lab"
	cont "for #mon."
	done

.BeatenText:
	text "Wait!"
	done

Route20SeafoamIslandsSignText:
	text "Seafoam Islands"
	done
