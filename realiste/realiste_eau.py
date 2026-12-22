# Réaliste Crystal : pêche, surf, rochers et arbres des zones 1-3 (validé par Valentin le 21/12).
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re
R = '../'
def rw(p, f):
    s = open(R + p, encoding='utf-8').read(); t = f(s); assert t != s, p
    open(R + p, 'w', encoding='utf-8', newline='').write(t)

# --- Pêche : 4 groupes propres à Réaliste
FISH = {  # nom: (canne [3], niv canne, super canne [4], méga canne [4])
 'R_SEA':     ('MAGIKARP TENTACOOL KRABBY', 12, 'TENTACOOL KRABBY HORSEA MAGIKARP', 'TENTACRUEL KINGLER SEADRA LANTURN'),
 'R_FRESH':   ('MAGIKARP POLIWAG GOLDEEN', 12, 'POLIWAG GOLDEEN WOOPER MAGIKARP', 'POLIWHIRL SEAKING QUAGSIRE GYARADOS'),
 'R_ROUTE32': ('MAGIKARP QWILFISH TENTACOOL', 12, 'QWILFISH TENTACOOL POLIWAG MAGIKARP', 'QWILFISH TENTACRUEL POLIWHIRL GYARADOS'),
 'R_ZONE3':   ('MAGIKARP PSYDUCK MARILL', 18, 'PSYDUCK MARILL GOLDEEN MAGIKARP', 'GOLDUCK AZUMARILL SEAKING GYARADOS'),
}
def camel(n): return ''.join(w.title() for w in n.split('_'))
def fish_tables(n, old, lv, good, sup):
    o, g, s = old.split(), good.split(), sup.split()
    return (f'.{camel(n)}_Old: ; Réaliste\n'
            f'\tdb  70 percent + 1, {o[0]}, {lv}\n\tdb  85 percent + 1, {o[1]}, {lv}\n\tdb 100 percent,     {o[2]}, {lv}\n'
            f'.{camel(n)}_Good:\n'
            f'\tdb  35 percent,     {g[0]}, 30\n\tdb  70 percent,     {g[1]}, 30\n\tdb  90 percent + 1, {g[2]}, 30\n\tdb 100 percent,     {g[3]}, 30\n'
            f'.{camel(n)}_Super:\n'
            f'\tdb  40 percent,     {s[0]}, 45\n\tdb  70 percent,     {s[1]}, 45\n\tdb  90 percent + 1, {s[2]}, 45\n\tdb 100 percent,     {s[3]}, 45\n\n')
def fish(s):
    rows = ''.join(f'\tfishgroup 50 percent + 1, .{camel(n)}_Old, .{camel(n)}_Good, .{camel(n)}_Super\n' for n in FISH)
    s = s.replace('\tassert_table_length NUM_FISHGROUPS\n', rows + '\tassert_table_length NUM_FISHGROUPS\n', 1)
    tabs = ''.join(fish_tables(n, *v) for n, v in FISH.items())
    return s.replace('\tassert_table_length NUM_FISHGROUPS\n\n', '\tassert_table_length NUM_FISHGROUPS\n\n' + tabs, 1)
rw('data/wild/fish.asm', fish)
rw('constants/map_data_constants.asm', lambda s: s.replace('\tconst FISHGROUP_QWILFISH_NO_SWARM\n',
    '\tconst FISHGROUP_QWILFISH_NO_SWARM\n' + ''.join(f'\tconst FISHGROUP_{n} ; Réaliste\n' for n in FISH), 1))
FMAPS = {'R_SEA': 'NewBarkTown CherrygroveCity Route29',
         'R_FRESH': 'Route30 Route31 Route33 Route36 Route46 VioletCity AzaleaTown DarkCaveVioletEntrance UnionCave1F UnionCaveB1F UnionCaveB2F SlowpokeWellB1F SlowpokeWellB2F RuinsOfAlphOutside',
         'R_ROUTE32': 'Route32',
         'R_ZONE3': 'IlexForest Route34 Route35 GoldenrodCity NationalPark'}
def maps(s):
    for g, ms in FMAPS.items():
        for m in ms.split():
            s, n = re.subn(rf'(\tmap {m},[^\n]*)FISHGROUP_\w+', rf'\1FISHGROUP_{g}', s); assert n == 1, m
    return s
rw('data/maps/maps.asm', maps)

# --- Surf : 3 emplacements 60/30/10 %, niveaux 28/30/32
SURF = {'TENTACOOL KRABBY TENTACRUEL': 'NEW_BARK_TOWN CHERRYGROVE_CITY',
        'POLIWAG GOLDEEN POLIWHIRL': 'ROUTE_30 ROUTE_31 VIOLET_CITY',
        'TENTACOOL QWILFISH POLIWHIRL': 'ROUTE_32',
        'WOOPER POLIWAG QUAGSIRE': 'DARK_CAVE_VIOLET_ENTRANCE UNION_CAVE_1F UNION_CAVE_B1F RUINS_OF_ALPH_OUTSIDE',
        'TENTACOOL TENTACRUEL LAPRAS': 'UNION_CAVE_B2F',
        'SLOWPOKE WOOPER SLOWBRO': 'SLOWPOKE_WELL_B1F SLOWPOKE_WELL_B2F',
        'PSYDUCK MARILL GOLDUCK': 'ILEX_FOREST ROUTE_34 ROUTE_35'}
def surf(s):
    for sp, ms in SURF.items():
        a = sp.split()
        for m in ms.split():
            body = f'\\1\tdb 28, {a[0]}\n\tdb 30, {a[1]}\n\tdb 32, {a[2]}\n\tend_water_wildmons'
            s, n = re.subn(rf'(def_water_wildmons {m}\n\tdb [^\n]*encounter rate\n).*?end_water_wildmons', body, s, count=1, flags=re.S); assert n == 1, m
    return s
rw('data/wild/johto_water.asm', surf)

# --- Arbres et rochers : ensembles propres à Réaliste
TREES = {
 'R_ROUTE':  ('HOOTHOOT 50,SPINARAK 15,LEDYBA 15,EXEGGCUTE 20', 'HOOTHOOT 50,PINECO 30,EXEGGCUTE 20', 20),
 'R_KANTO':  ('HOOTHOOT 65,EKANS 15,EXEGGCUTE 20', 'HOOTHOOT 50,PINECO 30,EXEGGCUTE 20', 20),
 'R_TOWN':   ('SPEAROW 50,EKANS 15,AIPOM 35', 'SPEAROW 50,HERACROSS 30,AIPOM 20', 20),
 'R_CANYON': ('SPEAROW 50,AIPOM 50', 'SPEAROW 50,HERACROSS 30,AIPOM 20', 20),
 'R_FOREST': ('HOOTHOOT 50,CATERPIE 15,WEEDLE 15,VENONAT 20', 'HOOTHOOT 50,PINECO 30,SCYTHER 20', 20),
 'R_ROCK':   ('GEODUDE 60,KRABBY 30,SHUCKLE 10', None, 25),
}
def tab(t, lv):
    return ''.join(f'\tdb {x.split()[1]:>2}, {x.split()[0]}, {lv}\n' for x in t.split(',')) + '\tdb -1\n'
def treemons(s):
    s = s.replace('\tassert_table_length NUM_TREEMON_SETS\n', ''.join(f'\tdw TreeMonSet_{camel(n)}\n' for n in TREES) + '\tassert_table_length NUM_TREEMON_SETS\n', 1)
    for n, (c, r, lv) in TREES.items():
        s += f'\nTreeMonSet_{camel(n)}: ; Réaliste\n' + ('; common\n' if r else '') + tab(c, lv) + (('; rare\n' + tab(r, lv)) if r else '')
    return s
rw('data/wild/treemons.asm', treemons)
rw('constants/pokemon_data_constants.asm', lambda s: s.replace('\tconst TREEMON_SET_ROCK\n',
    '\tconst TREEMON_SET_ROCK\n' + ''.join(f'\tconst TREEMON_SET_{n} ; Réaliste\n' for n in TREES), 1))
TMAPS = {'R_ROUTE': 'ROUTE_29 ROUTE_30 ROUTE_31 ROUTE_34 ROUTE_35 ROUTE_36', 'R_KANTO': 'ROUTE_32',
         'R_TOWN': 'ROUTE_33 AZALEA_TOWN', 'R_CANYON': 'ROUTE_46', 'R_FOREST': 'ILEX_FOREST',
         'R_ROCK': 'DARK_CAVE_VIOLET_ENTRANCE SLOWPOKE_WELL_B1F'}
def tmaps(s):
    for g, ms in TMAPS.items():
        for m in ms.split():
            s, n = re.subn(rf'(treemon_map {m},\s+)TREEMON_SET_\w+', rf'\1TREEMON_SET_{g}', s); assert n == 1, m
    return s
rw('data/wild/treemon_maps.asm', tmaps)
print('ok')
