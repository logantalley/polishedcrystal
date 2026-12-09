rsreset
DEF GROTTODATA_WARP        rb
DEF GROTTODATA_ITEM        rb
DEF GROTTODATA_MONLEVEL    rb
DEF GROTTODATA_MON1SPECIES rb
DEF GROTTODATA_MON1FORM    rb
DEF GROTTODATA_MON2SPECIES rb
DEF GROTTODATA_MON2FORM    rb
DEF GROTTODATA_MON3SPECIES rb
DEF GROTTODATA_MON3FORM    rb
DEF GROTTODATA_MON4SPECIES rb
DEF GROTTODATA_MON4FORM    rb
DEF GROTTODATA_LENGTH EQU _RS


GetHiddenGrottoDataMember:
	ld bc, GROTTODATA_LENGTH
	jr AddCurHiddenGrottoTimes

GetHiddenGrottoContentPointer:
	ld hl, wHiddenGrottoContents
	ld bc, 3
AddCurHiddenGrottoTimes:
	ld a, [wCurHiddenGrotto]
	dec a ; since hidden grotto IDs start at 1
	rst AddNTimes
	ret

GetHiddenGrottoContents::
	call GetHiddenGrottoContentPointer
	inc hl
	ld a, [hli]
	ld c, a
	ldh [hScriptVar], a
	ld b, [hl]
	ret

GetCurHiddenGrottoLevel::
	ld hl, HiddenGrottoData + GROTTODATA_MONLEVEL
	call GetHiddenGrottoDataMember
	ld a, [hl]
	ret

INCLUDE "data/events/hidden_grottoes/grottoes.asm"
