# Réaliste Crystal, zone 8 (validé le 22/12) : surf, pêche, arbres. Usage unique (vérifie chaque remplacement).
# Niveaux de base (le jeu ajoute +4 par badge Minéral/Tempête/Glacier, les 3 comptés : RealisteZone8Maps) :
# surf 34, Canne 32, Super Canne 34, Méga Canne 40, arbres 32 -> 46 / 44 / 46 / 52 / 44 avec les 3 badges.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re
R = '../'
def edit(f, fn):
    p = R + f; s = open(p, encoding='utf-8').read(); s = fn(s); open(p, 'w', encoding='utf-8', newline='').write(s)
WH, DEN, FRESH, MORT = 'TENTACRUEL SEADRA LAPRAS', 'SEADRA DRAGONAIR GYARADOS', 'POLIWHIRL SEAKING GYARADOS', 'MARILL SEAKING AZUMARILL'
W = {'WHIRL_ISLAND_SW': WH, 'WHIRL_ISLAND_B2F': WH, 'WHIRL_ISLAND_LUGIA_CHAMBER': WH, 'DRAGONS_DEN_B1F': DEN,
     'ROUTE_45': FRESH, 'BLACKTHORN_CITY': FRESH, 'DARK_CAVE_BLACKTHORN_ENTRANCE': FRESH, 'MOUNT_MORTAR_2F_INSIDE': MORT}
def water(s):
    for mp, sp in W.items():
        body = ''.join(f'\tdb 34, {x}\n' for x in sp.split())
        s, n = re.subn(rf'(def_water_wildmons {mp})(?: ; Réaliste)?\n(\tdb [^\n]*encounter rate[^\n]*\n)(?:\tdb \d+, \w+\n){{3}}', rf'\1 ; Réaliste\n\2' + body, s)
        assert n == 1, mp
    return s
edit('data/wild/johto_water.asm', water)
def group(name, old, good, sup):
    def rows(lst, pcts, lv): return ''.join(f'\tdb {p:16s}{sp}, {lv}\n' for p, sp in zip(pcts, lst.split()))
    return (f'.{name}_Old: ; Réaliste (zone 8)\n' + rows(old, ['70 percent + 1,', '85 percent + 1,', '100 percent,'], 32) +
            f'.{name}_Good:\n' + rows(good, ['35 percent,', '70 percent,', '90 percent + 1,', '100 percent,'], 34) +
            f'.{name}_Super:\n' + rows(sup, ['40 percent,', '70 percent,', '90 percent + 1,', '100 percent,'], 40))
DR = ('MAGIKARP MAGIKARP DRATINI', 'DRATINI HORSEA MAGIKARP DRATINI', 'DRAGONAIR SEADRA GYARADOS DRAGONAIR')
WI = ('TENTACOOL KRABBY KRABBY', 'TENTACOOL HORSEA KRABBY SHELLDER', 'TENTACRUEL SEADRA KINGLER CORSOLA')
def fish(s):
    for name, g in (('Dratini', DR), ('Dratini_2', DR), ('WhirlIslands', WI)):
        a = s.index(f'.{name}_Old:\n'); b = s.index('\n\n', s.index(f'.{name}_Super:', a)) + 1
        s = s[:a] + group(name, *g) + s[b:]
    return s
edit('data/wild/fish.asm', fish)
def trees(s):
    s = s.replace('\tdw TreeMonSet_RRock5\n', '\tdw TreeMonSet_RRock5\n\tdw TreeMonSet_RZone8\n', 1)
    assert s.count('TreeMonSet_RZone8') == 1
    a = s.index('TreeMonSet_RRock5: ; Réaliste'); b = s.index('\tdb -1\n', a) + len('\tdb -1\n')
    return s[:b] + '''
TreeMonSet_RZone8: ; Réaliste (zone 8, Route 45)
; common
	db 30, FEAROW, 32
	db 25, AIPOM, 32
	db 25, NOCTOWL, 32
	db 20, FORRETRESS, 32
	db -1
; rare
	db 40, HERACROSS, 32
	db 40, PINECO, 32
	db 20, AIPOM, 32
	db -1
''' + s[b:]
edit('data/wild/treemons.asm', trees)
edit('constants/pokemon_data_constants.asm', lambda s: s.replace('\tconst TREEMON_SET_R_ROCK5 ; Réaliste\n', '\tconst TREEMON_SET_R_ROCK5 ; Réaliste\n\tconst TREEMON_SET_R_ZONE8 ; Réaliste\n', 1))
edit('data/wild/treemon_maps.asm', lambda s: s.replace('treemon_map ROUTE_45,                  TREEMON_SET_CANYON', 'treemon_map ROUTE_45,                  TREEMON_SET_R_ZONE8', 1))
print('ok')
