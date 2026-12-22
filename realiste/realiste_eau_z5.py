# Réaliste Crystal, zones 5-7 (validé le 21/12) : surf, pêche, arbres, rochers. Usage unique (vérifie chaque remplacement).
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re
R = '../'
def edit(f, fn):
    p = R + f; s = open(p, encoding='utf-8').read(); s = fn(s); open(p, 'w', encoding='utf-8', newline='').write(s)
# Surf : 3 emplacements 60/30/10 % au niveau 35 (le jeu ajoute la variation et le bonus de badges)
SEA, LAKE, FRESH = 'TENTACOOL TENTACRUEL MANTINE', 'MAGIKARP QUAGSIRE GYARADOS', 'POLIWHIRL GOLDEEN SEAKING'
W = {'ROUTE_40': SEA, 'ROUTE_41': SEA, 'OLIVINE_CITY': SEA, 'OLIVINE_PORT': SEA, 'CIANWOOD_CITY': SEA, 'LAKE_OF_RAGE': LAKE,
     'ROUTE_42': FRESH, 'ROUTE_43': FRESH, 'ROUTE_44': FRESH, 'MOUNT_MORTAR_1F_OUTSIDE': FRESH, 'MOUNT_MORTAR_B1F': FRESH}
def water(s):
    for mp, sp in W.items():
        body = ''.join(f'\tdb 35, {x}\n' for x in sp.split())
        s, n = re.subn(rf'(def_water_wildmons {mp})(?: ; Réaliste)?\n(\tdb [^\n]*encounter rate[^\n]*\n)(?:\tdb \d+, \w+\n){{3}}', rf'\1 ; Réaliste\n\2' + body.replace('\\', r'\\'), s)
        assert n == 1, mp
    return s
edit('data/wild/johto_water.asm', water)
# Pêche : groupes zone 5 mer / eau douce (Canne 33, Super Canne 35, Méga Canne 41) ; Léviator du Lac Colère aux mêmes niveaux
def fish(s):
    s = s.replace('\tfishgroup 50 percent + 1, .RZone4_Old, .RZone4_Good, .RZone4_Super\n',
                  '\tfishgroup 50 percent + 1, .RZone4_Old, .RZone4_Good, .RZone4_Super\n\tfishgroup 50 percent + 1, .RZ5Sea_Old, .RZ5Sea_Good, .RZ5Sea_Super\n\tfishgroup 50 percent + 1, .RZ5Fresh_Old, .RZ5Fresh_Good, .RZ5Fresh_Super\n')
    new = '''.RZ5Sea_Old: ; Réaliste (zones 5-7)
	db  70 percent + 1, TENTACOOL, 33
	db  85 percent + 1, KRABBY, 33
	db 100 percent,     SHELLDER, 33
.RZ5Sea_Good:
	db  35 percent,     TENTACOOL, 35
	db  70 percent,     CHINCHOU, 35
	db  90 percent + 1, SHELLDER, 35
	db 100 percent,     CORSOLA, 35
.RZ5Sea_Super:
	db  40 percent,     TENTACRUEL, 41
	db  70 percent,     LANTURN, 41
	db  90 percent + 1, KINGLER, 41
	db 100 percent,     MANTINE, 41

.RZ5Fresh_Old: ; Réaliste (zones 5-7)
	db  70 percent + 1, POLIWAG, 33
	db  85 percent + 1, GOLDEEN, 33
	db 100 percent,     MAGIKARP, 33
.RZ5Fresh_Good:
	db  35 percent,     POLIWHIRL, 35
	db  70 percent,     GOLDEEN, 35
	db  90 percent + 1, WOOPER, 35
	db 100 percent,     REMORAID, 35
.RZ5Fresh_Super:
	db  40 percent,     SEAKING, 41
	db  70 percent,     POLIWHIRL, 41
	db  90 percent + 1, QUAGSIRE, 41
	db 100 percent,     OCTILLERY, 41

.RSea_Old: ; Réaliste'''
    assert s.count('.RSea_Old: ; Réaliste') == 1; s = s.replace('.RSea_Old: ; Réaliste', new)
    a = s.index('.Gyarados_Old:'); b = s.index('.Gyarados_Super:'); b = s.index('\n\n', b)
    g = s[a:b]; g = re.sub(r'(MAGIKARP,\s+)10\b', r'\g<1>33', g); g = re.sub(r'(MAGIKARP,\s+)20\b', r'\g<1>35', g); g = re.sub(r'(MAGIKARP,\s+)40\b', r'\g<1>41', g)
    s = s[:a] + g.replace('.Gyarados_Old:', '.Gyarados_Old: ; Réaliste : 33 / 35 / 41', 1) + s[b:]
    for o, n in (('\tdb GYARADOS,   20,  GYARADOS,   20 ; 14', '\tdb GYARADOS,   35,  GYARADOS,   35 ; 14 (Réaliste)'),
                 ('\tdb GYARADOS,   40,  GYARADOS,   40 ; 15', '\tdb GYARADOS,   41,  GYARADOS,   41 ; 15 (Réaliste)')):
        assert s.count(o) == 1; s = s.replace(o, n)
    return s
edit('data/wild/fish.asm', fish)
edit('constants/map_data_constants.asm', lambda s: s.replace('\tconst FISHGROUP_R_ZONE4 ; Réaliste\n', '\tconst FISHGROUP_R_ZONE4 ; Réaliste\n\tconst FISHGROUP_R_Z5_SEA ; Réaliste\n\tconst FISHGROUP_R_Z5_FRESH ; Réaliste\n'))
FG = {'Route38': 'SEA', 'Route39': 'SEA', 'OlivineCity': 'SEA', 'OlivinePort': 'SEA', 'Route40': 'SEA', 'Route41': 'SEA', 'CianwoodCity': 'SEA',
      'Route42': 'FRESH', 'Route43': 'FRESH', 'Route44': 'FRESH', 'MahoganyTown': 'FRESH', 'MountMortar1FOutside': 'FRESH', 'MountMortar1FInside': 'FRESH', 'MountMortarB1F': 'FRESH'}
def maps(s):
    for m, g in FG.items():
        s, n = re.subn(rf'(\tmap {m}, [^\n]*), FISHGROUP_\w+\n', rf'\1, FISHGROUP_R_Z5_{g}\n', s); assert n == 1, m
    return s
edit('data/maps/maps.asm', maps)
# Arbres (niveau 33) et rochers (35)
def tm(s):
    s = s.replace('\tdw TreeMonSet_RRoute4\n', '\tdw TreeMonSet_RRoute4\n\tdw TreeMonSet_RZone5\n\tdw TreeMonSet_RRock5\n')
    return s.rstrip('\n') + '''

TreeMonSet_RZone5: ; Réaliste (zones 5-7)
; common
	db 30, PIDGEOTTO, 33
	db 25, RATICATE, 33
	db 25, NOCTOWL, 33
	db 20, VENOMOTH, 33
	db -1
; rare
	db 40, EXEGGCUTE, 33
	db 40, PINECO, 33
	db 20, HERACROSS, 33
	db -1

TreeMonSet_RRock5: ; Réaliste (zones 5-7)
	db 50, GRAVELER, 35
	db 25, SHELLDER, 35
	db 15, KRABBY, 35
	db 10, SHUCKLE, 35
	db -1
'''
edit('data/wild/treemons.asm', tm)
edit('constants/pokemon_data_constants.asm', lambda s: s.replace('\tconst TREEMON_SET_R_ROUTE4 ; Réaliste\n', '\tconst TREEMON_SET_R_ROUTE4 ; Réaliste\n\tconst TREEMON_SET_R_ZONE5 ; Réaliste\n\tconst TREEMON_SET_R_ROCK5 ; Réaliste\n'))
def tmaps(s):
    a = s.index('RockMonMaps:')
    head, rock = s[:a], s[a:]
    for m in ['ROUTE_38', 'ROUTE_39', 'ROUTE_42', 'ROUTE_43', 'ROUTE_44', 'LAKE_OF_RAGE']:
        head, n = re.subn(rf'(\ttreemon_map {m},\s+)TREEMON_SET_\w+', r'\1TREEMON_SET_R_ZONE5', head); assert n == 1, m
    for m in ['CIANWOOD_CITY', 'ROUTE_40']:
        rock, n = re.subn(rf'(\ttreemon_map {m},\s+)TREEMON_SET_\w+', r'\1TREEMON_SET_R_ROCK5', rock); assert n == 1, m
    return head + rock
edit('data/wild/treemon_maps.asm', tmaps)
print('eau, pêche, arbres, rochers ok')
