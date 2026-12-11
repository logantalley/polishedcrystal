"""Roof colours as Yellow picks them: per map (data/gbc/roof_palettes.asm), from its 11 town roofs.

gfx/tilesets/roofs.pal: row 0 unused, then PC's own colours for each town (morn/day, nite, eve),
kept over Yellow's single shade for their time-of-day variants. data/maps/roofs.asm: each map's
row, by group, 0 for maps Yellow gives no roof colour (forests keep their tileset's).
"""

from import_tilesets import lines

PC_ROOFS = {  # Yellow town -> PC's roof colours for it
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
}


def map_roofs(Y):
    """{Yellow map const: town const of its roof}."""
    maps = [l.split()[1].rstrip(',') for l in lines(Y / 'constants/map_constants.asm') if l.startswith('map_const ')]
    roofs = [l.split()[1] for l in lines(Y / 'data/gbc/roof_palettes.asm') if l.startswith('dw ')]
    towns = {}
    for r, m in zip(roofs, maps):  # a roof's first map is its town
        towns.setdefault(r, m)
    return {m: towns[r] for m, r in zip(maps, roofs)}


def write(Y, pc, header, groups):
    """groups: [(group name, [map consts])] in map group order."""
    towns = list(PC_ROOFS)
    roof = map_roofs(Y)
    (pc / 'gfx/tilesets/roofs.pal').write_text(header + '\n'.join([
        'if !DEF(MONOCHROME)', ';            morn/day,            nite,                eve',
        f'\tRGB  {PC_ROOFS["PALLET_TOWN"]}  ; unused',
        *(f'\tRGB  {PC_ROOFS[t]}  ; {t}' for t in towns), 'else', f'rept {len(towns) + 1}',
        '\tMONOCHROME_RGB_TWO', '\tMONOCHROME_RGB_TWO_NIGHT', '\tMONOCHROME_RGB_TWO_EVE', 'endr', 'endc',
        f'DEF NUM_ROOFS EQU {len(towns) + 1}', '']))
    body = [header.rstrip('\n'), 'MapRoofs: ; roofs.pal row per map, by group', '\ttable_width 2',
            *(f'\tdw .{g}' for g, _ in groups), '\tassert_table_length NUM_MAP_GROUPS']
    for g, ms in groups:
        body += [f'.{g}:', *(f'\tdb {towns.index(roof[m]) + 1 if m in roof else 0} ; {m}' for m in ms)]
    (pc / 'data/maps/roofs.asm').write_text('\n'.join(body + ['']))
