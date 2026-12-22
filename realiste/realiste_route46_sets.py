# Route 46 (rattachée à la zone 3, équipes et sets validés le 22/12) : génère realiste_route46_sets.txt et vérifie la légalité.
# CT autorisée : Coud'Boue (zone 3) ; le reste par niveau ou par œuf.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import sys
from realiste_sets import legal, MV
TM = {'MUD_SLAP'}
T = [
 ('CAMPER TED', [(22, 'MANKEY', 'KARATE_CHOP FURY_SWIPES ROCK_SLIDE LEER'), (22, 'MACHOP', 'KARATE_CHOP SEISMIC_TOSS FOCUS_ENERGY LOW_KICK'),
                 (22, 'SANDSLASH', 'METAL_CLAW POISON_STING SAND_ATTACK DEFENSE_CURL'), (23, 'PHANPY', 'BODY_SLAM ANCIENTPOWER DEFENSE_CURL GROWL')]),
 ('PICNICKER ERIN1', [(22, 'PONYTA', 'STOMP EMBER DOUBLE_KICK TAIL_WHIP'), (22, 'VULPIX', 'EMBER CONFUSE_RAY QUICK_ATTACK FAINT_ATTACK'),
                      (22, 'GROWLITHE', 'BITE EMBER BODY_SLAM LEER'), (23, 'PONYTA', 'STOMP FLAME_WHEEL QUICK_ATTACK EMBER')]),
 ('HIKER BAILEY', [(22, 'GEODUDE', 'ROCK_THROW MAGNITUDE DEFENSE_CURL SELFDESTRUCT'), (22, 'ONIX', 'BIND ROCK_THROW SCREECH MUD_SLAP'),
                   (22, 'PHANPY', 'ANCIENTPOWER FLAIL DEFENSE_CURL MUD_SLAP'), (23, 'GEODUDE', 'ROCK_THROW MAGNITUDE MEGA_PUNCH DEFENSE_CURL')]),
]
out, bad = ['# Sets Route 46 (zone 3), générés par realiste_route46_sets.py'], 0
for head, team in T:
    for lv, sp, mvs in team:
        l, e, t = legal(sp, lv); ok = set(l) | set(e) | (set(t) & TM)
        for m in mvs.split():
            if m not in ok: bad += 1; print('ILLÉGAL', head, sp, m)
    out.append(head + ' | ' + ' | '.join(f'{lv} {sp}: ' + ', '.join(MV[m] for m in mvs.split()) for lv, sp, mvs in team))
if bad: sys.exit(bad)
open('realiste_route46_sets.txt', 'w', encoding='utf-8').write('\n'.join(out) + '\n'); print('ok')
