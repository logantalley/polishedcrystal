"""Yellow item map (utils/yellow/item_map.json) against PC's item constants.

    python3 -m pytest tests/test_yellow_items.py
"""

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'utils/yellow'))

import yellow_data as yd  # noqa: E402

ITEM_MAP = json.loads((ROOT / 'utils/yellow/item_map.json').read_text())

YELLOW_KEY_ITEMS = ['SECRET_KEY', 'BIKE_VOUCHER', 'GOLD_TEETH', 'OAKS_PARCEL', 'POKE_FLUTE']


def test_no_missing_items():
    missing = sorted(k for k, v in ITEM_MAP.items() if v['kind'] == 'missing')
    assert not missing, missing


def test_key_items_exist_in_pc():
    _, key, _ = yd.pc_items()
    bad = sorted(k for k, v in ITEM_MAP.items() if v['kind'] == 'key_item' and v['pc'] not in key)
    assert not bad, bad
    for y in YELLOW_KEY_ITEMS:
        assert ITEM_MAP[y] == {**ITEM_MAP[y], 'pc': y, 'kind': 'key_item'}
