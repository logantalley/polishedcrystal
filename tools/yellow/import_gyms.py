"""Yellow's gym leaders and guides as PC scripts (see macros/scripts/yellow.asm).

TMs PC lacks become PC's own Kanto reward for that leader, without Yellow's
TM explanation.
"""

from collections import namedtuple

Gym = namedtuple('Gym', 'leader beaten badge tm got_tm pre win info tm_text post guide_pre guide_post won')
_ = None
GYMS = {
    'PewterGym': Gym('BROCK', 'EVENT_BEAT_BROCK', 'BOULDERBADGE', 'TM_ROCK_SLIDE', 'EVENT_GOT_TM34',
                     '_PewterGymBrockPreBattleText', '_PewterGymBrockReceivedBoulderBadgeText',
                     '_PewterGymBrockBoulderBadgeInfoText', _, '_PewterGymBrockPostBattleAdviceText',
                     '_PewterGymGuideAdviceText', '_PewterGymGuidePostBattleText',
                     ['setevent EVENT_HIDE_GYM_GUY', 'setevent EVENT_HIDE_ROUTE_22_RIVAL_1',
                      'clearevent EVENT_1ST_ROUTE22_RIVAL_BATTLE', 'clearevent EVENT_ROUTE22_RIVAL_WANTS_BATTLE',
                      'setmapscene ROUTE_22, SCENE_ROUTE22_NOOP']),
    'CeruleanGym': Gym('MISTY', 'EVENT_BEAT_MISTY', 'CASCADEBADGE', 'TM_WATER_PULSE', 'EVENT_GOT_TM11',
                       '_CeruleanGymMistyPreBattleText', '_CeruleanGymMistyReceivedCascadeBadgeText',
                       '_CeruleanGymMistyCascadeBadgeInfoText', _, '_CeruleanGymMistyCascadeBadgeInfoText',
                       '_CeruleanGymGymGuideChampInMakingText', '_CeruleanGymGymGuideBeatMistyText', []),
    'VermilionGym': Gym('LT_SURGE', 'EVENT_BEAT_LT_SURGE', 'THUNDERBADGE', 'TM_THUNDERBOLT', 'EVENT_GOT_TM24',
                        '_VermilionGymLTSurgePreBattleText', '_VermilionGymLTSurgeReceivedThunderBadgeText',
                        '_VermilionGymLTSurgeThunderBadgeInfoText', '_TM24ExplanationText',
                        '_VermilionGymLTSurgePostBattleAdviceText',
                        '_VermilionGymGymGuideChampInMakingText', '_VermilionGymGymGuideBeatLTSurgeText', []),
    'CeladonGym': Gym('ERIKA', 'EVENT_BEAT_ERIKA', 'RAINBOWBADGE', 'TM_GIGA_DRAIN', 'EVENT_GOT_TM21',
                      '_CeladonGymErikaPreBattleText', '_CeladonGymErikaReceivedRainbowBadgeText',
                      '_CeladonGymRainbowBadgeInfoText', _, '_CeladonGymErikaPostBattleAdviceText', _, _, []),
    'FuchsiaGym': Gym('KOGA', 'EVENT_BEAT_KOGA', 'SOULBADGE', 'TM_TOXIC', 'EVENT_GOT_TM06',
                      '_FuchsiaGymKogaBeforeBattleText', '_FuchsiaGymKogaReceivedSoulBadgeText',
                      '_FuchsiaGymKogaSoulBadgeInfoText', '_FuchsiaGymKogaTM06ExplanationText',
                      '_FuchsiaGymKogaPostBattleAdviceText',
                      '_FuchsiaGymGymGuideChampInMakingText', '_FuchsiaGymGymGuideBeatKogaText', []),
    'SaffronGym': Gym('SABRINA', 'EVENT_BEAT_SABRINA', 'MARSHBADGE', 'TM_PSYCHIC', 'EVENT_GOT_TM46',
                      '_SaffronGymSabrinaText', '_SaffronGymSabrinaReceivedMarshBadgeText',
                      '_SaffronGymSabrinaMarshBadgeInfoText', _, '_SaffronGymSabrinaPostBattleAdviceText',
                      '_SaffronGymGuideChampInMakingText', '_SaffronGymGuideBeatSabrinaText', []),
    'CinnabarGym': Gym('BLAINE', 'EVENT_BEAT_BLAINE', 'VOLCANOBADGE', 'TM_FIRE_BLAST', 'EVENT_GOT_TM38',
                       '_CinnabarGymBlainePreBattleText', '_CinnabarGymBlaineReceivedVolcanoBadgeText',
                       '_CinnabarGymBlaineVolcanoBadgeInfoText', '_CinnabarGymBlaineTM38ExplanationText',
                       '_CinnabarGymBlainePostBattleAdviceText',
                       '_CinnabarGymGymGuideChampInMakingText', '_CinnabarGymGymGuideBeatBlaineText', []),
    'ViridianGym': Gym('GIOVANNI', 'EVENT_BEAT_VIRIDIAN_GYM_GIOVANNI', 'EARTHBADGE', 'TM_STONE_EDGE',
                       'EVENT_GOT_TM27', '_ViridianGymGiovanniPreBattleText',
                       '_ViridianGymGiovanniReceivedEarthBadgeText', '_ViridianGymGiovanniEarthBadgeInfoText', _,
                       '_ViridianGymGiovanniPostBattleAdviceText',
                       '_ViridianGymGuidePreBattleText', '_ViridianGymGuidePostBattleText',
                       ['setevent EVENT_2ND_ROUTE22_RIVAL_BATTLE', 'setevent EVENT_ROUTE22_RIVAL_WANTS_BATTLE',
                        'clearevent EVENT_HIDE_ROUTE_22_RIVAL_2', 'setevent EVENT_HIDE_VIRIDIAN_GYM_GIOVANNI']),
}


def win_text(body):
    """Yellow's badge text up to "<PLAYER> received…": PC's givebadge says that."""
    cut = next((i for i, l in enumerate(body) if l.startswith('para "<PLAYER> received')), len(body))
    return body[:cut] + ['done'] if cut < len(body) else body


def leader(g, o, text, trainer_events, used):
    """(kind, label) of the leader object; fills used with its script and texts."""
    if not all(text(t) for t in (g.pre, g.win, g.info, g.post)):
        return None
    name = '.' + g.leader.title().replace('_', '')
    used[f'{name}Script'] = [f'gym_leader {g.leader}, {o[7]}, {g.beaten}, {g.badge}, {g.tm}, {g.got_tm}, {name}']
    used[f'{name}Won'] = [*(f'setevent {e}' for e in trainer_events), *g.won, 'end']
    for k, t in (('Pre', g.pre), ('Badge', g.info), ('Post', g.post), ('TM', g.tm_text or g.post)):
        used[f'{name}{k}Text'] = text(t)
    used[f'{name}WinText'] = win_text(text(g.win))
    return 'OBJECTTYPE_SCRIPT, 0', f'{name}Script'


def guide(g, text, used):
    if not (g.guide_pre and text(g.guide_pre) and text(g.guide_post)):
        return None
    used['.GuideScript'] = [f'checkevent {g.beaten}', 'iftrue_jumptextfaceplayer .GuidePostText',
                            'jumptextfaceplayer .GuidePreText']
    used['.GuidePreText'], used['.GuidePostText'] = text(g.guide_pre), text(g.guide_post)
    return 'OBJECTTYPE_SCRIPT, 0', '.GuideScript'
