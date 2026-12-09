"""Yellow items in PC form: item balls, hidden item renames, gym TMs (later: marts, gifts).

PC lacks 30 of Yellow's TM moves (two more are renamed); each becomes a distinct
PC TM no Yellow source gives (gym leaders' first), roughly matching its type or role.
PC's leftover marts still list some of these: M6 must not reuse them.
"""

RENAMES = {'ELIXER': 'ELIXIR', 'MAX_ELIXER': 'MAX_ELIXIR', 'X_SPECIAL': 'X_SP_ATK'}
KEY_ITEMS = {'SILPH_SCOPE', 'SECRET_KEY', 'GOLD_TEETH', 'LIFT_KEY', 'CARD_KEY',  # in balls
             'POKE_FLUTE', 'OLD_ROD', 'GOOD_ROD', 'SUPER_ROD', 'COIN_CASE'}  # gifts
HMS = {'FLASH': 'TM_FLASH'}  # PC's Flash is a TM
TMS = {  # Yellow TM move -> PC TM move
    'BIDE': 'SANDSTORM', 'BUBBLEBEAM': 'WATER_PULSE', 'MEGA_DRAIN': 'GIGA_DRAIN', 'PSYWAVE': 'CALM_MIND',
    'FISSURE': 'STONE_EDGE', 'SOLARBEAM': 'SOLAR_BEAM', 'PSYCHIC_M': 'PSYCHIC',
    'MEGA_PUNCH': 'DYNAMICPUNCH', 'RAZOR_WIND': 'AERIAL_ACE', 'WHIRLWIND': 'ROAR', 'MEGA_KICK': 'GIGA_IMPACT',
    'HORN_DRILL': 'X_SCISSOR', 'BODY_SLAM': 'RETURN', 'TAKE_DOWN': 'FACADE', 'DOUBLE_EDGE': 'FLAMETHROWER',
    'WATER_GUN': 'SCALD', 'PAY_DAY': 'THIEF', 'SUBMISSION': 'DRAIN_PUNCH', 'COUNTER': 'BULK_UP',
    'SEISMIC_TOSS': 'FOCUS_BLAST', 'RAGE': 'HONE_CLAWS', 'DRAGON_RAGE': 'DRAGON_PULSE', 'TELEPORT': 'LIGHT_SCREEN',
    'MIMIC': 'ATTRACT', 'METRONOME': 'HIDDEN_POWER', 'SELFDESTRUCT': 'SLUDGE_BOMB', 'EGG_BOMB': 'ENERGY_BALL',
    'SKULL_BASH': 'IRON_TAIL', 'SOFTBOILED': 'ROOST', 'DREAM_EATER': 'SHADOW_BALL', 'SKY_ATTACK': 'ACROBATICS',
    'TRI_ATTACK': 'VOLT_SWITCH',
}
assert len(set(TMS.values())) == len(TMS)


def tm(move):
    """PC TM constant for Yellow's TM move."""
    return 'TM_' + TMS.get(move, move)


def pc_item(item):
    """(kind, PC constant): kind is 'item', 'tmhm' or 'keyitem'."""
    if item.startswith('HM_'):
        return 'tmhm', HMS.get(item[3:], item)
    if item.startswith('TM_'):
        return 'tmhm', tm(item[3:])
    return ('keyitem' if item in KEY_ITEMS else 'item'), RENAMES.get(item, item)


def ball_event(x, y, item, flag):
    """PC item ball object for a Yellow item ball."""
    kind, c = pc_item(item)
    return f'{kind}ball_event {x}, {y}, {c}{", 1" if kind == "item" else ""}, {flag}'
