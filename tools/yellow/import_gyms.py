"""Yellow's gym leaders and guides as PC scripts (see macros/scripts/yellow.asm).

A TM PC lacks becomes one no Yellow source gives; `rename` retargets Yellow's
wording, and a substitute TM Yellow never explained gets no explanation.
"""

from collections import namedtuple

from import_items import tm as pc_tm

Gym = namedtuple('Gym', 'leader beaten badge tm pre win info post tm_text guide guide_ask won after rename party',
                 defaults=(None, None, (), (), None, (), 1))


def gym(m, leader, badge, move, y=None, beaten=None, pre='PreBattle', post='PostBattleAdvice', info=None, **kw):
    """(map, Gym) from Yellow's usual `_<map><y>…Text` labels; y defaults to the leader's name; move: Yellow's TM."""
    t, b = f'_{m}{y or leader.title()}', badge.removesuffix('BADGE').title() + 'Badge'
    return m, Gym(leader, beaten or f'EVENT_BEAT_{leader}', badge, pc_tm(move), f'{t}{pre}Text', f'{t}Received{b}Text',
                  info or f'{t}{b}InfoText', f'{t}{post}Text', **kw)


GYMS = dict((
    gym('PewterGym', 'BROCK', 'BOULDERBADGE', 'BIDE',
        guide=('_PewterGymGuideAdviceText', '_PewterGymGuidePostBattleText'),
        guide_ask=('_PewterGymGuidePreAdviceText', '_PewterGymGuideBeginAdviceText', '_PewterGymGuideFreeServiceText',
                   '_PewterGymGuyPikachuText'),
        won=('setevent EVENT_HIDE_GYM_GUY', 'setevent EVENT_HIDE_ROUTE_22_RIVAL_1',
             'clearevent EVENT_1ST_ROUTE22_RIVAL_BATTLE', 'clearevent EVENT_ROUTE22_RIVAL_WANTS_BATTLE',
             'setmapscene ROUTE_22, SCENE_ROUTE22_NOOP')),
    gym('CeruleanGym', 'MISTY', 'CASCADEBADGE', 'BUBBLEBEAM', post='TM11Explanation',
        guide=('_CeruleanGymGymGuideChampInMakingText', '_CeruleanGymGymGuideBeatMistyText'),
        rename=(('TM11', 'TM63'), ('BUBBLEBEAM!', 'WATER PULSE!'))),
    gym('VermilionGym', 'LT_SURGE', 'THUNDERBADGE', 'THUNDERBOLT', y='LTSurge', tm_text='_TM24ExplanationText',
        guide=('_VermilionGymGymGuideChampInMakingText', '_VermilionGymGymGuideBeatLTSurgeText')),
    gym('CeladonGym', 'ERIKA', 'RAINBOWBADGE', 'MEGA_DRAIN', info='_CeladonGymRainbowBadgeInfoText'),
    gym('FuchsiaGym', 'KOGA', 'SOULBADGE', 'TOXIC', pre='BeforeBattle',
        tm_text='_FuchsiaGymKogaTM06ExplanationText',
        guide=('_FuchsiaGymGymGuideChampInMakingText', '_FuchsiaGymGymGuideBeatKogaText')),
    gym('SaffronGym', 'SABRINA', 'MARSHBADGE', 'PSYWAVE', pre='',
        guide=('_SaffronGymGuideChampInMakingText', '_SaffronGymGuideBeatSabrinaText')),
    gym('CinnabarGym', 'BLAINE', 'VOLCANOBADGE', 'FIRE_BLAST', tm_text='_CinnabarGymBlaineTM38ExplanationText',
        guide=('_CinnabarGymGymGuideChampInMakingText', '_CinnabarGymGymGuideBeatBlaineText'),
        won=tuple(f'setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_{i}' for i in range(7))),
    gym('ViridianGym', 'GIOVANNI', 'EARTHBADGE', 'FISSURE', beaten='EVENT_BEAT_VIRIDIAN_GYM_GIOVANNI', party=3,
        guide=('_ViridianGymGuidePreBattleText', '_ViridianGymGuidePostBattleText'),
        won=('setevent EVENT_2ND_ROUTE22_RIVAL_BATTLE', 'setevent EVENT_ROUTE22_RIVAL_WANTS_BATTLE',
             'clearevent EVENT_HIDE_ROUTE_22_RIVAL_2', 'setmapscene ROUTE_22, SCENE_ROUTE22_RIVAL2'),
        after=('special Special_FadeBlackQuickly', 'special Special_ReloadSpritesNoPalettes', 'disappear LAST_TALKED',
               'pause 15', 'special Special_FadeInQuickly', 'end')),
))


def win_text(body):
    """Yellow's badge text up to "<PLAYER> received…": PC's givebadge says that."""
    cut = next((i for i, l in enumerate(body) if l.startswith('para "<PLAYER> received')), None)
    return body if cut is None else body[:cut] + ['done']


def leader(g, o, text, trainer_events, used):
    """(kind, label) of the leader object; fills used with its script and texts."""
    def get(lab):
        body = text(lab)
        for old, new in g.rename:
            body = body and [l.replace(old, new) for l in body]
        return body
    texts = {'Pre': g.pre, 'Win': g.win, 'Badge': g.info, 'Post': g.post, 'TM': g.tm_text}
    texts = {k: get(v) for k, v in texts.items() if v}
    if not all(texts.values()):
        return None
    texts['Win'] = win_text(texts['Win'])
    name = '.' + g.leader.title().replace('_', '')
    used[f'{name}Script'] = [f'gym_leader {g.leader}, {o[7]}, {g.beaten}, {g.badge}, {g.tm}, {name}, '
                             f'{int("TM" in texts)}' + (f', {name}After' if g.after else '')]
    used[f'{name}Won'] = [*(f'setevent {e}' for e in trainer_events), *g.won, 'end']
    if g.after:
        used[f'{name}After'] = [f'showtext {name}PostText', *g.after]
    used.update({f'{name}{k}Text': v for k, v in texts.items()})
    return 'OBJECTTYPE_SCRIPT, 0', f'{name}Script'


def guide(g, text, used):
    """(kind, label) of the gym guide: Yellow's advice (after a yes/no if guide_ask, which may end
    with a yes for a player with the starter Pikachu), then praise."""
    texts = {k: text(v) for k, v in zip(('Pre', 'Post', 'Ask', 'Yes', 'No', 'Pikachu'),
                                         (*(g.guide or ()), *g.guide_ask))}
    if not (g.guide and all(texts.values())):
        return None
    pika = ['checkpikastarter', 'iftrue_jumpopenedtext .GuidePikachuText'] if 'Pikachu' in texts else []
    ask = ['writetext .GuideAskText', 'yesorno', 'iffalsefwd .GuideNo', *pika, 'writetext .GuideYesText',
           'sjumpfwd .GuideAdvice'] if g.guide_ask else []
    used['.GuideScript'] = [f'checkevent {g.beaten}', 'iftrue_jumptextfaceplayer .GuidePostText',
                            *(['faceplayer', 'opentext', *ask] if ask else ['jumptextfaceplayer .GuidePreText'])]
    if ask:  # .GuideNo falls through to .GuideAdvice: used keeps insertion order
        used['.GuideNo'] = ['writetext .GuideNoText']
        used['.GuideAdvice'] = ['promptbutton', 'writetext .GuidePreText', 'waitendtext']
    used.update({f'.Guide{k}Text': v for k, v in texts.items()})
    return 'OBJECTTYPE_SCRIPT, 0', '.GuideScript'
