"""gfx/tilesets/roofs.pal: one roof palette per Yellow map group, PC's own Kanto colours (morn/day, nite, eve)."""

GRAY = '21,21,21, 11,11,11,  21,21,21, 11,11,11,  21,21,21, 11,11,11'
ROOFS = {  # map group -> PC's roof colours for that town
    'PALLET_TOWN': '31,16,14, 25,10,08,  16,08,09, 10,06,08,  25,12,10, 21,08,06',
    'VIRIDIAN_CITY': '01,24,22, 01,15,15,  00,12,17, 00,07,11,  01,19,11, 01,12,08',
    'PEWTER_CITY': '19,19,16, 10,12,15,  09,09,11, 04,05,07,  16,14,12, 08,09,11',
    'CERULEAN_CITY': '17,27,31, 05,15,31,  07,08,22, 07,07,16,  14,21,23, 04,11,23',
    'LAVENDER_TOWN': '23,15,31, 16,05,31,  12,07,17, 08,06,10,  20,11,23, 13,03,23',
    'VERMILION_CITY': '27,23,01, 23,11,00,  15,11,01, 11,10,01,  22,18,01, 20,08,00',
    'CELADON_CITY': '19,31,15, 06,22,02,  09,14,08, 06,10,04,  19,25,07, 06,18,01',
    'FUCHSIA_CITY': '31,18,29, 17,13,20,  14,06,12, 11,03,10,  25,13,21, 14,10,15',
    'CINNABAR_ISLAND': '31,10,00, 18,06,00,  18,06,00, 11,04,00,  25,08,00, 15,04,00',
    'INDIGO_PLATEAU': '27,11,00, 24,07,00,  14,06,00, 12,04,00,  22,08,00, 21,05,00',  # PC's Route 23
    'SAFFRON_CITY': '31,26,00, 31,15,00,  13,13,01, 08,08,01,  25,20,00, 25,11,00',
    'ROUTE_5': '31,26,00, 31,15,00,  13,13,01, 08,08,01,  25,20,00, 25,11,00',
    'SEA_COTTAGE': '17,26,16, 07,16,08,  08,13,13, 03,08,06,  17,21,08, 07,13,04',  # PC's Cerulean Cape
}


def write(pc, header, groups):
    rows = [f'\tRGB  {ROOFS.get(g, GRAY)}  ; {g}' for g in ['N/A', *groups]]
    (pc / 'gfx/tilesets/roofs.pal').write_text(header + '\n'.join([
        'if !DEF(MONOCHROME)', *rows, 'else', 'rept NUM_MAP_GROUPS + 1',
        '\tMONOCHROME_RGB_TWO', '\tMONOCHROME_RGB_TWO_NIGHT', '\tMONOCHROME_RGB_TWO_EVE', 'endr', 'endc', '']))
