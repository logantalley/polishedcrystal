#!/usr/bin/env python3
"""Write the Yellow -> Polished Crystal mapping files in utils/yellow/:

    species_map.json        Yellow species const -> PC species const
    item_map.json           Yellow item const -> {"pc", "kind", "note"}
    trainer_class_map.json  Yellow trainer class -> PC trainer class
    move_map.json           Yellow move const -> PC move const

Re-runnable; reads pokeyellow (POKEYELLOW env var, default
/home/user/pokeyellow) and this repo's constants. Fails if a target const is
missing from PC.

item_map "kind" says which PC table the const belongs to:
  item      regular item (itemball / giveitem / mart)
  key_item  key item (keyitembal / givekeyitem)
  tmhm      TM_*/HM_* (tmhmball / givetmhm)
  special   PC special item (POKEDEX, MAP_CARD: Pokégear/Pokédex flags)
  badge     no item: PC uses the ENGINE_*BADGE flag given in "pc"
  none      nothing to give in PC ("pc" is null); see "note"
  missing   PC lacks it; "pc" is null and "note" says what to add
"""

import json
import sys

sys.path.insert(0, str(__import__('pathlib').Path(__file__).resolve().parent))
import yellow_data as yd  # noqa: E402

HERE = yd.ROOT / 'utils/yellow'

SPECIES_RENAMES = {'MR_MIME': 'MR__MIME', 'FARFETCHD': 'FARFETCH_D'}
# not real species: battle-only pics
SPECIES_NONE = {
    'FOSSIL_KABUTOPS': 'Museum fossil pic: PC trainer pic class KABUTOPS_FOSSIL',
    'FOSSIL_AERODACTYL': 'Museum fossil pic: PC trainer pic class AERODACTYL_FOSSIL',
    'MON_GHOST': 'Pokémon Tower ghost (no Silph Scope); PC handles ghosts in its own engine code',
}

# Yellow moves missing from PC -> closest PC move
MOVE_SUBS = {
    'POUND': 'TACKLE', 'DOUBLESLAP': 'DOUBLE_SLAP', 'COMET_PUNCH': 'FURY_STRIKES',
    'MEGA_PUNCH': 'DRAIN_PUNCH', 'VICEGRIP': 'METAL_CLAW', 'GUILLOTINE': 'X_SCISSOR',
    'RAZOR_WIND': 'AIR_SLASH', 'WHIRLWIND': 'ROAR', 'BIND': 'WRAP', 'SLAM': 'BODY_SLAM',
    'MEGA_KICK': 'HI_JUMP_KICK', 'JUMP_KICK': 'HI_JUMP_KICK', 'ROLLING_KICK': 'LOW_KICK',
    'SAND_ATTACK': 'MUD_SLAP', 'FURY_ATTACK': 'FURY_STRIKES', 'HORN_DRILL': 'MEGAHORN',
    'TAIL_WHIP': 'LEER', 'TWINEEDLE': 'PIN_MISSILE', 'SONICBOOM': 'SONIC_BOOM',
    'MIST': 'HAZE', 'BUBBLEBEAM': 'BUBBLE_BEAM', 'SUBMISSION': 'CROSS_CHOP',
    'SOLARBEAM': 'SOLAR_BEAM', 'FISSURE': 'EARTHQUAKE', 'MEDITATE': 'BULK_UP',
    'MIMIC': 'ENCORE', 'HARDEN': 'DEFENSE_CURL', 'WITHDRAW': 'DEFENSE_CURL',
    'BIDE': 'COUNTER', 'MIRROR_MOVE': 'AERIAL_ACE', 'SELFDESTRUCT': 'EXPLOSION',
    'EGG_BOMB': 'SEED_BOMB', 'SMOG': 'ACID', 'SLUDGE': 'SLUDGE_BOMB',
    'BONE_CLUB': 'BONEMERANG', 'CLAMP': 'WHIRLPOOL', 'SKULL_BASH': 'HEADBUTT',
    'SPIKE_CANNON': 'ICICLE_SPEAR', 'CONSTRICT': 'WRAP', 'KINESIS': 'CALM_MIND',
    'SOFTBOILED': 'FRESH_SNACK', 'POISON_GAS': 'TOXIC', 'BARRAGE': 'FURY_STRIKES',
    'LOVELY_KISS': 'HYPNOSIS', 'SKY_ATTACK': 'BRAVE_BIRD', 'BUBBLE': 'WATER_GUN',
    'PSYWAVE': 'PSYBEAM', 'ACID_ARMOR': 'BARRIER', 'FURY_SWIPES': 'FURY_STRIKES',
    'SHARPEN': 'HONE_CLAWS',
}

# Yellow TM/HM item -> PC TM/HM: same move where PC has it as a TM/HM, else the
# closest unused PC TM (reason in TM_NOTES)
TMHM = {
    'HM_CUT': 'HM_CUT', 'HM_FLY': 'HM_FLY', 'HM_SURF': 'HM_SURF',
    'HM_STRENGTH': 'HM_STRENGTH', 'HM_FLASH': 'TM_FLASH',
    'TM_MEGA_PUNCH': 'TM_DYNAMICPUNCH', 'TM_RAZOR_WIND': 'TM_AERIAL_ACE',
    'TM_SWORDS_DANCE': 'TM_SWORDS_DANCE', 'TM_WHIRLWIND': 'TM_ROAR',
    'TM_MEGA_KICK': 'TM_FOCUS_BLAST', 'TM_TOXIC': 'TM_TOXIC',
    'TM_HORN_DRILL': 'TM_IRON_TAIL', 'TM_BODY_SLAM': 'TM_RETURN',
    'TM_TAKE_DOWN': 'TM_FACADE', 'TM_DOUBLE_EDGE': 'TM_GIGA_IMPACT',
    'TM_BUBBLEBEAM': 'TM_WATER_PULSE', 'TM_WATER_GUN': 'TM_SCALD',
    'TM_ICE_BEAM': 'TM_ICE_BEAM', 'TM_BLIZZARD': 'TM_BLIZZARD',
    'TM_HYPER_BEAM': 'TM_HYPER_BEAM', 'TM_PAY_DAY': 'TM_THIEF',
    'TM_SUBMISSION': 'TM_ROCK_SMASH', 'TM_COUNTER': 'TM_BULK_UP',
    'TM_SEISMIC_TOSS': 'TM_DRAIN_PUNCH', 'TM_RAGE': 'TM_HIDDEN_POWER',
    'TM_MEGA_DRAIN': 'TM_GIGA_DRAIN', 'TM_SOLARBEAM': 'TM_SOLAR_BEAM',
    'TM_DRAGON_RAGE': 'TM_DRAGON_PULSE', 'TM_THUNDERBOLT': 'TM_THUNDERBOLT',
    'TM_THUNDER': 'TM_THUNDER', 'TM_EARTHQUAKE': 'TM_EARTHQUAKE',
    'TM_FISSURE': 'TM_BULLDOZE', 'TM_DIG': 'TM_DIG', 'TM_PSYCHIC_M': 'TM_PSYCHIC',
    'TM_TELEPORT': 'TM_CALM_MIND', 'TM_MIMIC': 'TM_PROTECT',
    'TM_DOUBLE_TEAM': 'TM_DOUBLE_TEAM', 'TM_REFLECT': 'TM_REFLECT',
    'TM_BIDE': 'TM_LIGHT_SCREEN', 'TM_METRONOME': 'TM_SAFEGUARD',
    'TM_SELFDESTRUCT': 'TM_VOLT_SWITCH', 'TM_EGG_BOMB': 'TM_ENERGY_BALL',
    'TM_FIRE_BLAST': 'TM_FIRE_BLAST', 'TM_SWIFT': 'TM_SWIFT',
    'TM_SKULL_BASH': 'TM_STONE_EDGE', 'TM_SOFTBOILED': 'TM_ROOST',
    'TM_DREAM_EATER': 'TM_SHADOW_BALL', 'TM_SKY_ATTACK': 'TM_ACROBATICS',
    'TM_REST': 'TM_REST', 'TM_THUNDER_WAVE': 'TM_THUNDER_WAVE',
    'TM_PSYWAVE': 'TM_DAZZLINGLEAM', 'TM_EXPLOSION': 'TM_EXPLOSION',
    'TM_ROCK_SLIDE': 'TM_ROCK_SLIDE', 'TM_TRI_ATTACK': 'TM_ATTRACT',
    'TM_SUBSTITUTE': 'TM_SUBSTITUTE',
}
TM_NOTES = {
    'HM_FLASH': 'Flash is a TM in PC',
    'TM_MEGA_PUNCH': 'no Mega Punch in PC; strong punch TM', 'TM_RAZOR_WIND': 'no Razor Wind; Flying TM',
    'TM_WHIRLWIND': 'no Whirlwind; same effect', 'TM_MEGA_KICK': 'no Mega Kick; strong Fighting TM',
    'TM_HORN_DRILL': 'no Horn Drill; leftover physical TM', 'TM_BODY_SLAM': 'Body Slam is a tutor move in PC',
    'TM_TAKE_DOWN': 'Take Down not a TM; Normal physical TM', 'TM_DOUBLE_EDGE': 'Double-Edge is a tutor move; strongest Normal physical TM',
    'TM_BUBBLEBEAM': 'no Bubble Beam TM; Water special TM', 'TM_WATER_GUN': 'Water TM',
    'TM_PAY_DAY': 'money/item themed', 'TM_SUBMISSION': 'Rock Smash is Brick Break outside FAITHFUL',
    'TM_COUNTER': 'Counter is a tutor move; leftover TM', 'TM_SEISMIC_TOSS': 'no Seismic Toss TM; Fighting TM',
    'TM_RAGE': 'no Rage TM; leftover TM', 'TM_MEGA_DRAIN': 'upgraded drain move', 'TM_DRAGON_RAGE': 'Dragon TM',
    'TM_FISSURE': 'no OHKO moves; Ground TM', 'TM_TELEPORT': 'Teleport not a TM; Psychic-user TM',
    'TM_MIMIC': 'no Mimic TM; leftover status TM', 'TM_BIDE': 'no Bide; leftover status TM',
    'TM_METRONOME': 'Metronome not a TM; leftover status TM', 'TM_SELFDESTRUCT': 'Explosion is its own TM; leftover TM',
    'TM_EGG_BOMB': 'no Egg Bomb; Grass TM (Exeggcute line)', 'TM_SKULL_BASH': 'no Skull Bash; leftover physical TM',
    'TM_SOFTBOILED': 'recovery TM', 'TM_DREAM_EATER': 'Dream Eater is a tutor move; Ghost special TM',
    'TM_SKY_ATTACK': 'no Sky Attack TM; Flying TM', 'TM_PSYWAVE': 'no Psywave; leftover special TM',
    'TM_TRI_ATTACK': 'Tri Attack not a TM; leftover TM',
}

# Yellow item const -> (PC const, kind, note); TMs/HMs added from TMHM
ITEMS = {
    'NO_ITEM': ('NO_ITEM', 'item', ''),
    'MASTER_BALL': ('MASTER_BALL', 'item', ''), 'ULTRA_BALL': ('ULTRA_BALL', 'item', ''),
    'GREAT_BALL': ('GREAT_BALL', 'item', ''), 'POKE_BALL': ('POKE_BALL', 'item', ''),
    'TOWN_MAP': ('MAP_CARD', 'special', 'PC has the Pokégear Map Card, not a Town Map item'),
    'BICYCLE': ('BICYCLE', 'key_item', ''),
    'SURFBOARD': (None, 'none', 'unused in Yellow'),
    'SAFARI_BALL': ('SAFARI_BALL', 'item', ''),
    'POKEDEX': ('POKEDEX', 'special', ''),
    'MOON_STONE': ('MOON_STONE', 'item', ''), 'ANTIDOTE': ('ANTIDOTE', 'item', ''),
    'BURN_HEAL': ('BURN_HEAL', 'item', ''), 'ICE_HEAL': ('ICE_HEAL', 'item', ''),
    'AWAKENING': ('AWAKENING', 'item', ''), 'PARLYZ_HEAL': ('PARALYZEHEAL', 'item', ''),
    'FULL_RESTORE': ('FULL_RESTORE', 'item', ''), 'MAX_POTION': ('MAX_POTION', 'item', ''),
    'HYPER_POTION': ('HYPER_POTION', 'item', ''), 'SUPER_POTION': ('SUPER_POTION', 'item', ''),
    'POTION': ('POTION', 'item', ''),
    'BOULDERBADGE': ('ENGINE_BOULDERBADGE', 'badge', ''), 'CASCADEBADGE': ('ENGINE_CASCADEBADGE', 'badge', ''),
    'THUNDERBADGE': ('ENGINE_THUNDERBADGE', 'badge', ''), 'RAINBOWBADGE': ('ENGINE_RAINBOWBADGE', 'badge', ''),
    'SOULBADGE': ('ENGINE_SOULBADGE', 'badge', ''), 'MARSHBADGE': ('ENGINE_MARSHBADGE', 'badge', ''),
    'VOLCANOBADGE': ('ENGINE_VOLCANOBADGE', 'badge', ''), 'EARTHBADGE': ('ENGINE_EARTHBADGE', 'badge', ''),
    'ESCAPE_ROPE': ('ESCAPE_ROPE', 'item', ''), 'REPEL': ('REPEL', 'item', ''),
    'OLD_AMBER': ('OLD_AMBER', 'item', 'regular item in PC (not a key item)'),
    'FIRE_STONE': ('FIRE_STONE', 'item', ''), 'THUNDER_STONE': ('THUNDERSTONE', 'item', ''),
    'WATER_STONE': ('WATER_STONE', 'item', ''), 'HP_UP': ('HP_UP', 'item', ''),
    'PROTEIN': ('PROTEIN', 'item', ''), 'IRON': ('IRON', 'item', ''), 'CARBOS': ('CARBOS', 'item', ''),
    'CALCIUM': ('CALCIUM', 'item', ''), 'RARE_CANDY': ('RARE_CANDY', 'item', ''),
    'DOME_FOSSIL': ('DOME_FOSSIL', 'item', 'regular item in PC'),
    'HELIX_FOSSIL': ('HELIX_FOSSIL', 'item', 'regular item in PC'),
    'SECRET_KEY': (None, 'missing', 'PC lacks a Secret Key key item (Cinnabar Gym); add one or use an event flag'),
    'ITEM_2C': (None, 'none', 'unused slot'),
    'BIKE_VOUCHER': (None, 'missing', 'PC lacks a Bike Voucher key item; add one or use an event flag'),
    'X_ACCURACY': ('X_ACCURACY', 'item', ''), 'LEAF_STONE': ('LEAF_STONE', 'item', ''),
    'CARD_KEY': ('CARD_KEY', 'key_item', ''), 'NUGGET': ('NUGGET', 'item', ''),
    'ITEM_32': (None, 'none', 'unused slot (Yellow PP_UP duplicate)'),
    'POKE_DOLL': ('POKE_DOLL', 'item', ''), 'FULL_HEAL': ('FULL_HEAL', 'item', ''),
    'REVIVE': ('REVIVE', 'item', ''), 'MAX_REVIVE': ('MAX_REVIVE', 'item', ''),
    'GUARD_SPEC': ('GUARD_SPEC', 'item', ''), 'SUPER_REPEL': ('SUPER_REPEL', 'item', ''),
    'MAX_REPEL': ('MAX_REPEL', 'item', ''), 'DIRE_HIT': ('DIRE_HIT', 'item', ''),
    'COIN': (None, 'none', 'Game Corner coins: PC coin counter (givecoins), not an item'),
    'FRESH_WATER': ('FRESH_WATER', 'item', ''), 'SODA_POP': ('SODA_POP', 'item', ''),
    'LEMONADE': ('LEMONADE', 'item', ''),
    'S_S_TICKET': ('S_S_TICKET', 'key_item', ''),
    'GOLD_TEETH': (None, 'missing', 'PC lacks Gold Teeth (Safari Warden quest); add a key item or use an event flag'),
    'X_ATTACK': ('X_ATTACK', 'item', ''), 'X_DEFEND': ('X_DEFEND', 'item', ''),
    'X_SPEED': ('X_SPEED', 'item', ''), 'X_SPECIAL': ('X_SP_ATK', 'item', 'Gen 1 Special -> Sp. Atk'),
    'COIN_CASE': ('COIN_CASE', 'key_item', ''),
    'OAKS_PARCEL': (None, 'missing', "PC lacks Oak's Parcel; add a key item or use an event flag"),
    'ITEMFINDER': ('ITEMFINDER', 'key_item', ''),
    'SILPH_SCOPE': ('SILPHSCOPE2', 'key_item', 'PC key item named "SilphScope2"; rename to Silph Scope'),
    'POKE_FLUTE': (None, 'missing', 'PC has no Poké Flute item (it is a radio channel there); add a key item'),
    'LIFT_KEY': ('LIFT_KEY', 'key_item', ''),
    'EXP_ALL': ('EXP_SHARE', 'item', 'PC has no Exp. All; Exp. Share is a held item'),
    'OLD_ROD': ('OLD_ROD', 'key_item', ''), 'GOOD_ROD': ('GOOD_ROD', 'key_item', ''),
    'SUPER_ROD': ('SUPER_ROD', 'key_item', ''),
    'PP_UP': ('PP_UP', 'item', ''), 'ETHER': ('ETHER', 'item', ''), 'MAX_ETHER': ('MAX_ETHER', 'item', ''),
    'ELIXER': ('ELIXIR', 'item', ''), 'MAX_ELIXER': ('MAX_ELIXIR', 'item', ''),
}
for _f in ['B2F', 'B1F', '1F', '2F', '3F', '4F', '5F', '6F', '7F', '8F', '9F', '10F', '11F', 'B4F']:
    ITEMS['FLOOR_' + _f] = (None, 'none', 'elevator floor name, not an item: use PC elevator floor consts')

# Yellow class -> PC class. New PC classes added for Yellow: JR_TRAINER_M,
# JR_TRAINER_F, CHANNELER, GAMBLER, BLUE_RIVAL1, BLUE_RIVAL2, BLUE_CHAMPION
CLASSES = {
    'YOUNGSTER': 'YOUNGSTER', 'BUG_CATCHER': 'BUG_CATCHER', 'LASS': 'LASS', 'SAILOR': 'SAILOR',
    'JR_TRAINER_M': 'JR_TRAINER_M', 'JR_TRAINER_F': 'JR_TRAINER_F', 'POKEMANIAC': 'POKEMANIAC',
    'SUPER_NERD': 'SUPER_NERD', 'HIKER': 'HIKER', 'BIKER': 'BIKER', 'BURGLAR': 'BURGLAR',
    'ENGINEER': 'ENGINEER', 'UNUSED_JUGGLER': 'JUGGLER', 'FISHER': 'FISHER', 'SWIMMER': 'SWIMMERM',
    'CUE_BALL': 'ROUGHNECK', 'GAMBLER': 'GAMBLER', 'BEAUTY': 'BEAUTY', 'PSYCHIC_TR': 'PSYCHIC_T',
    'ROCKER': 'GUITARISTM', 'JUGGLER': 'JUGGLER', 'TAMER': 'TAMER', 'BIRD_KEEPER': 'BIRD_KEEPER',
    'BLACKBELT': 'BLACKBELT_T', 'RIVAL1': 'BLUE_RIVAL1', 'PROF_OAK': 'PROF_OAK',
    'CHIEF': 'OFFICERM', 'SCIENTIST': 'SCIENTIST', 'GIOVANNI': 'GIOVANNI', 'ROCKET': 'GRUNTM',
    'COOLTRAINER_M': 'COOLTRAINERM', 'COOLTRAINER_F': 'COOLTRAINERF', 'BRUNO': 'BRUNO',
    'BROCK': 'BROCK', 'MISTY': 'MISTY', 'LT_SURGE': 'LT_SURGE', 'ERIKA': 'ERIKA', 'KOGA': 'KOGA',
    'BLAINE': 'BLAINE', 'SABRINA': 'SABRINA', 'GENTLEMAN': 'GENTLEMAN', 'RIVAL2': 'BLUE_RIVAL2',
    'RIVAL3': 'BLUE_CHAMPION', 'LORELEI': 'LORELEI', 'CHANNELER': 'CHANNELER', 'AGATHA': 'AGATHA',
    'LANCE': 'CHAMPION',
}
CLASS_NOTES = {
    'CUE_BALL': 'Roughneck is the same class (HGSS renamed Cue Ball)',
    'ROCKER': "Guitarist replaced Rocker in Gen 2",
    'SWIMMER': 'Yellow swimmers are male',
    'UNUSED_JUGGLER': 'no parties',
    'CHIEF': 'no parties in Yellow',
    'ROCKET': 'Rocket parties 42-45 are Jessie & James: they map to JESSIE_JAMES (see trainer_index.json)',
    'LANCE': "PC's Lance class is CHAMPION (class name changed to Elite Four for Yellow)",
    'RIVAL1': 'new class: rival Blue, early pic', 'RIVAL2': 'new class: rival Blue',
    'RIVAL3': 'new class: Champion Blue',
    'CHANNELER': "new class: PC's Medium is a different design (old woman)",
    'JR_TRAINER_M': 'new class (FRLG split it into Camper)', 'JR_TRAINER_F': 'new class (FRLG: Picnicker)',
    'GAMBLER': 'new class',
}


def move_map():
    pc = set(yd.pc_moves())
    out = {}
    for m in yd.yellow_moves():
        t = m if m in pc else MOVE_SUBS[m]
        assert t in pc, (m, t)
        out[m] = t
    return out


def species_map():
    pc = set(yd.pc_species())
    out = {}
    for s in yd.yellow_species():
        if s in SPECIES_NONE:
            out[s] = None
            continue
        t = SPECIES_RENAMES.get(s, s)
        assert t in pc, s
        out[s] = t
    return dict(sorted(out.items()))


def item_map():
    items, key, tmhm = yd.pc_items()
    special = ['POKEDEX', 'MAP_CARD', 'RADIO_CARD', 'EXPN_CARD', 'POKEGEAR']
    pools = {'item': set(items), 'key_item': set(key), 'tmhm': set(tmhm), 'special': set(special)}
    tms = yd.yellow_tmhm_moves()
    out = {}
    for y in yd.yellow_items():
        if y in TMHM:
            num, move = tms[y]
            pc = TMHM[y]
            assert pc in pools['tmhm'], (y, pc)
            note = f'{num} {move}'
            if pc[3:] != move and y in TM_NOTES:
                note += ': ' + TM_NOTES[y]
            out[y] = {'pc': pc, 'kind': 'tmhm', 'note': note}
            continue
        pc, kind, note = ITEMS[y]
        if kind in pools:
            assert pc in pools[kind], (y, pc)
        out[y] = {'pc': pc, 'kind': kind, 'note': note}
    return out


def class_map():
    yc = yd.yellow_classes()[1:]
    pcs = set(yd.pc_classes())
    out = {}
    for c in yc:
        out[c] = CLASSES[c]
    missing = [v for v in out.values() if v not in pcs]
    return out, missing


def write(name, data):
    path = HERE / name
    path.write_text(json.dumps(data, indent=1, ensure_ascii=False) + '\n')
    print(path.relative_to(yd.ROOT))


def main():
    write('species_map.json', species_map())
    write('item_map.json', item_map())
    cm, missing = class_map()
    if missing:
        print(f'warning: PC lacks trainer classes: {missing}', file=sys.stderr)
    write('trainer_class_map.json', cm)
    write('move_map.json', move_map())


if __name__ == '__main__':
    main()
