; Yellow's Pokécenter extras, shared by every Pokécenter map.
;
; Yellow's Pokécenters have the Cable Club receptionist on the ground floor
; (`script_cable_club_receptionist`); PC's link rooms are reached through
; PC's Pokécenter 2F. The receptionist takes the player up there, and the
; 2F exit stairs (warp -1) bring them back to this Pokécenter's door.
;
; Use from a Pokécenter map:
;	object_event x, y, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, <Map>LinkReceptionistScript, -1
; <Map>LinkReceptionistScript:
;	farsjump YellowLinkReceptionistScript
;
; The nurse's Chansey (Yellow's PokecenterChanseyText) is a plain
; pokemon_event (it plays the cry) with a local copy of the text:
;	text "Chansey: Chaaan"
;	line "sey!"
;	done

YellowLinkReceptionistScript::
	faceplayer
	opentext
	writetext .WelcomeText
	waitbutton
	; Yellow: "We're making preparations" until the player has the Pokédex
	; ... or while Pikachu sleeps (Jigglypuff, Pewter Pokécenter)
	special CheckPikachuAsleep
	iftruefwd .NotReady
	checkevent EVENT_GOT_POKEDEX
	iffalsefwd .NotReady
	writetext .ApplyHereText
	yesorno
	iffalsefwd .ComeAgain
	writetext .ComeThisWayText
	waitbutton
	closetext
	callasm YellowLinkReceptionist_SetReturnWarp
	playsound SFX_EXIT_BUILDING
	special FadeOutPalettes
	waitsfx
	warpfacing UP, POKECENTER_2F, 0, 7
	end

.NotReady:
	writetext .MakingPreparationsText
	waitbutton
	closetext
	end

.ComeAgain:
	writetext .PleaseComeAgainText
	waitbutton
	closetext
	end

.WelcomeText:
	text "Welcome to the"
	line "Cable Club!"
	done

.MakingPreparationsText:
	text "We're making"
	line "preparations."
	cont "Please wait."
	done

.ApplyHereText:
	text "Please apply here."

	para "Would you like to"
	line "link with a"
	cont "friend?"
	done

.ComeThisWayText:
	text "The Cable Club is"
	line "upstairs. Please"
	cont "come this way."
	done

.PleaseComeAgainText:
	text "Please come again!"
	done

YellowLinkReceptionist_SetReturnWarp:
; PokeCenter2F's exit is `warp_event 0, 7, POKECENTER_2F, -1`: it returns to
; the backup warp. Point that at this Pokécenter's door (warp 1).
	ld a, 1
	ld [wBackupWarpNumber], a
	ld a, [wMapGroup]
	ld [wBackupMapGroup], a
	ld a, [wMapNumber]
	ld [wBackupMapNumber], a
	ret
