; Yellow's DisplayPokedex for signs (Fuchsia City zoo): show the Pokédex
; entry of the species in hScriptVar and mark it as seen.
;	setmonval CHANSEY
;	special Special_YellowShowDexEntry
Special_YellowShowDexEntry:
	ldh a, [hScriptVar]
	ld c, a
	ldh a, [hScriptVar+1]
	ld b, a
	call SetSeenMon
	call FadeToMenu_BackupSprites
	ld hl, wNamedObjectIndex
	ldh a, [hScriptVar]
	ld [hli], a
	ldh a, [hScriptVar+1]
	ld [hl], a
	farcall NewPokedexEntry
	jmp ExitAllMenus
