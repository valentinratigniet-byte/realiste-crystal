# Réaliste Crystal, Kanto (validé le 22/12) : herbe/grottes et surf de Kanto au stade final, niveau 58
# (+ 2 par badge de Kanto en jeu, RealisteWildZoneBonus) ; pêche : groupes FISHGROUP_R_KANTO_SEA/FRESH (Canne 56,
# Super 58, Méga 64) ; Route 28 + Mont Argenté : niveaux fixes 86-90 (groupe de pêche FISHGROUP_R_SILVER).
# Usage unique (vérifie chaque remplacement). Kanto n'a pas d'arbres à Coup d'Boule ni de rochers.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re
from realiste_evolutions import LEVO
R = '../'
def final(s):
    while s in LEVO: s = LEVO[s][1]
    return s
def edit(f, fn):
    p = R + f; s = open(p, encoding='utf-8').read(); s = fn(s); open(p, 'w', encoding='utf-8', newline='').write(s)
SKIP = {'VICTORY_ROAD', 'TOHJO_FALLS', 'ROUTE_26', 'ROUTE_27'}
SILVER = (86, 86, 87, 88, 88, 89, 90)
def block(kind, s, only=None):
    n = 0
    def fix(m):
        nonlocal n
        name = m[2]
        if name in SKIP or (only and not name.startswith(only)): return m[0]
        fixed = name == 'ROUTE_28' or name.startswith('SILVER_CAVE')
        k = iter(range(99))
        body = re.sub(r'\tdb \d+, (\w+)\n', lambda x: f'\tdb {SILVER[next(k) % 7] if fixed else 58}, {final(x[1])}\n', m[4])
        n += 1
        return f"{m[1]}{name} ; Réaliste{m[3].replace(' ; Réaliste', '').replace('; Réaliste', '').lstrip(' ')}{body}"
    s = re.sub(rf'(\tdef_{kind}_wildmons )(\w+)( *(?:; Réaliste)?\n\tdb [^\n]*\n)((?:\t(?:db \d+, \w+|; \w+)\n)+)', fix, s)
    return s, n
for f, kind, only, want in (('kanto_grass', 'grass', None, 26), ('kanto_water', 'water', None, 21), ('johto_grass', 'grass', 'SILVER_CAVE', 5), ('johto_water', 'water', 'SILVER_CAVE', 2)):
    def go(s, kind=kind, only=only, want=want, f=f):
        s, n = block(kind, s, only); assert n == want, (f, n); return s
    edit(f'data/wild/{f}.asm', go)
def group(name, old, good, sup, lv):
    rows = lambda lst, pcts, l: ''.join(f'\tdb {p:16s}{sp}, {l}\n' for p, sp in zip(pcts, lst.split()))
    return (f'.{name}_Old: ; Réaliste\n' + rows(old, ['70 percent + 1,', '85 percent + 1,', '100 percent,'], lv[0]) +
            f'.{name}_Good:\n' + rows(good, ['35 percent,', '70 percent,', '90 percent + 1,', '100 percent,'], lv[1]) +
            f'.{name}_Super:\n' + rows(sup, ['40 percent,', '70 percent,', '90 percent + 1,', '100 percent,'], lv[2]) + '\n')
def fish(s):
    o = '\tfishgroup 50 percent + 1, .RZ9Fresh_Old, .RZ9Fresh_Good, .RZ9Fresh_Super\n'; assert s.count(o) == 1
    s = s.replace(o, o + ''.join(f'\tfishgroup 50 percent + 1, .{g}_Old, .{g}_Good, .{g}_Super\n' for g in ('RKSea', 'RKFresh', 'RSilver')))
    o = '.RZ9Sea_Old: ; Réaliste'; assert s.count(o) == 1
    return s.replace(o, group('RKSea', 'MAGIKARP TENTACRUEL KINGLER', 'TENTACRUEL KINGLER CLOYSTER STARMIE', 'TENTACRUEL LANTURN KINGLER GYARADOS', (56, 58, 64)) +
                     group('RKFresh', 'MAGIKARP SEAKING POLIWRATH', 'SEAKING POLIWRATH GOLDUCK SLOWBRO', 'SEAKING POLIWRATH GYARADOS SLOWKING', (56, 58, 64)) +
                     group('RSilver', 'MAGIKARP SEAKING POLIWRATH', 'SEAKING POLIWRATH GOLDUCK GYARADOS', 'GYARADOS POLIWRATH SEAKING GOLDUCK', (86, 88, 90)) + o)
edit('data/wild/fish.asm', fish)
def consts(s):
    o = '\tconst FISHGROUP_R_Z9_FRESH ; Réaliste\n'; assert s.count(o) == 1
    return s.replace(o, o + '\tconst FISHGROUP_R_KANTO_SEA ; Réaliste\n\tconst FISHGROUP_R_KANTO_FRESH ; Réaliste\n\tconst FISHGROUP_R_SILVER ; Réaliste\n')
edit('constants/map_data_constants.asm', consts)
lm = open(R + 'constants/landmark_constants.asm', encoding='utf-8').read()
KANTO = set(re.findall(r'const (LANDMARK_\w+)', lm.split('DEF KANTO_LANDMARK EQU')[1].split('const LANDMARK_VICTORY_ROAD')[0]))
def maps(s):
    def fix(m):
        lmk, g = m[2], m[3]
        if lmk in ('LANDMARK_SILVER_CAVE', 'LANDMARK_ROUTE_28'): return m[1] + 'FISHGROUP_R_SILVER'
        if lmk not in KANTO or g == 'FISHGROUP_NONE': return m[0]
        return m[1] + ('FISHGROUP_R_KANTO_SEA' if g in ('FISHGROUP_SHORE', 'FISHGROUP_OCEAN') else 'FISHGROUP_R_KANTO_FRESH')
    return re.sub(r'(\tmap \w+, \w+, \w+, (LANDMARK_\w+), [^\n]*, )(FISHGROUP_\w+)', fix, s)
edit('data/maps/maps.asm', maps)
print('ok')
