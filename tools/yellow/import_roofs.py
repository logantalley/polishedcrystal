"""Roof colours as Yellow picks them: per map (data/gbc/roof_palettes.asm), from its 11 town roofs.

gfx/tilesets/roofs.pal: PC's own colours for each town (morn/day, nite, eve), kept over Yellow's
single shade for their time-of-day variants, plus the forest trees. data/maps/roofs.asm: each
map's ROOF_* row, by group; 0 keeps the tileset's colours (indoor and cave maps never load one).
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


# Yellow's FOREST_TREES green on the forest tileset's ROOF tiles (PC's New Bark row: same day colours)
FOREST = '20,31,14, 11,23,05,  09,13,08, 06,09,04,  17,24,10, 09,18,03'


def map_roofs(Y):
    """{Yellow map const: town const of its roof}."""
    maps = [l.split()[1].rstrip(',') for l in lines(Y / 'constants/map_constants.asm') if l.startswith('map_const ')]
    roofs = [l.split()[1] for l in lines(Y / 'data/gbc/roof_palettes.asm') if l.startswith('dw ')]
    towns = {}
    for r, m in zip(roofs, maps):  # a roof's first map is its town
        towns.setdefault(r, m)
    return {m: towns[r] for m, r in zip(maps, roofs)}


def write(Y, pc, header, groups):
    """groups: [(group name, [(map const, Yellow tileset)])] in map group order."""
    rows = [*PC_ROOFS, 'FOREST']
    roof = map_roofs(Y)
    colours = {**PC_ROOFS, 'FOREST': FOREST}
    (pc / 'constants/yellow_roof_constants.asm').write_text(header + '\n'.join(
        ['; RoofPals rows (see gfx/tilesets/roofs.pal); 0: none', '\tconst_def 1',
         *(f'\tconst ROOF_{r}' for r in rows), 'DEF NUM_ROOFS EQU const_value', '']))
    (pc / 'gfx/tilesets/roofs.pal').write_text(header + '\n'.join([
        'if !DEF(MONOCHROME)', ';            morn/day,            nite,                eve',
        *(f'\tRGB  {colours[r]}  ; ROOF_{r}' for r in rows), 'else', 'rept NUM_ROOFS - 1',
        '\tMONOCHROME_RGB_TWO', '\tMONOCHROME_RGB_TWO_NIGHT', '\tMONOCHROME_RGB_TWO_EVE', 'endr', 'endc', '']))
    pick = lambda m, ts: f'ROOF_{roof[m]}' if m in roof else 'ROOF_FOREST' if ts == 'FOREST' else 0
    body = [header.rstrip('\n'), 'MapRoofs: ; RoofPals row per map, by group', '\ttable_width 2',
            *(f'\tdw .{g}' for g, _ in groups), '\tassert_table_length NUM_MAP_GROUPS']
    for g, ms in groups:
        body += [f'.{g}:', *(f'\tdb {pick(m, ts)} ; {m}' for m, ts in ms)]
    (pc / 'data/maps/roofs.asm').write_text('\n'.join(body + ['']))
