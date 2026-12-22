# Réaliste Crystal : pêche, surf et arbres de la zone 4 (validé par Valentin le 21/12). À lancer une seule fois.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re
R = '../'
def rw(p, f):
    s = open(R + p, encoding='utf-8').read(); t = f(s); assert t != s, p
    open(R + p, 'w', encoding='utf-8', newline='').write(t)
rw('constants/map_data_constants.asm', lambda s: s.replace('\tconst FISHGROUP_R_ZONE3 ; Réaliste\n', '\tconst FISHGROUP_R_ZONE3 ; Réaliste\n\tconst FISHGROUP_R_ZONE4 ; Réaliste\n', 1))
TAB = '''.RZone4_Old: ; Réaliste
	db  70 percent + 1, MAGIKARP, 26
	db  85 percent + 1, GOLDEEN, 26
	db 100 percent,     POLIWAG, 26
.RZone4_Good:
	db  35 percent,     POLIWAG, 30
	db  70 percent,     GOLDEEN, 30
	db  90 percent + 1, PSYDUCK, 30
	db 100 percent,     MAGIKARP, 30
.RZone4_Super:
	db  40 percent,     POLIWHIRL, 45
	db  70 percent,     SEAKING, 45
	db  90 percent + 1, GOLDUCK, 45
	db 100 percent,     GYARADOS, 45

'''
def fish(s):
    s = s.replace('\tassert_table_length NUM_FISHGROUPS\n', '\tfishgroup 50 percent + 1, .RZone4_Old, .RZone4_Good, .RZone4_Super\n\tassert_table_length NUM_FISHGROUPS\n', 1)
    return s.replace('\tassert_table_length NUM_FISHGROUPS\n\n', '\tassert_table_length NUM_FISHGROUPS\n\n' + TAB, 1)
rw('data/wild/fish.asm', fish)
def maps(s):
    for m in ['Route37', 'EcruteakCity']:
        s, n = re.subn(rf'(\tmap {m},[^\n]*)FISHGROUP_\w+', r'\1FISHGROUP_R_ZONE4', s); assert n == 1, m
    return s
rw('data/maps/maps.asm', maps)
rw('data/wild/johto_water.asm', lambda s: re.sub(r'(def_water_wildmons ECRUTEAK_CITY\n\tdb [^\n]*encounter rate\n).*?end_water_wildmons',
    r'\1\tdb 28, POLIWAG\n\tdb 30, GOLDEEN\n\tdb 32, POLIWHIRL\n\tend_water_wildmons', s, count=1, flags=re.S))
rw('constants/pokemon_data_constants.asm', lambda s: s.replace('\tconst TREEMON_SET_R_ROCK ; Réaliste\n', '\tconst TREEMON_SET_R_ROCK ; Réaliste\n\tconst TREEMON_SET_R_ROUTE4 ; Réaliste\n', 1))
def trees(s):
    s = s.replace('\tassert_table_length NUM_TREEMON_SETS\n', '\tdw TreeMonSet_RRoute4\n\tassert_table_length NUM_TREEMON_SETS\n', 1)
    return s + '''
TreeMonSet_RRoute4: ; Réaliste (zone 4)
; common
	db 50, NOCTOWL, 27
	db 15, ARIADOS, 27
	db 15, LEDIAN, 27
	db 20, EXEGGCUTE, 27
	db -1
; rare
	db 50, NOCTOWL, 27
	db 30, PINECO, 27
	db 20, EXEGGCUTE, 27
	db -1
'''
rw('data/wild/treemons.asm', trees)
rw('data/wild/treemon_maps.asm', lambda s: re.sub(r'(treemon_map ROUTE_37,\s+)TREEMON_SET_\w+', r'\1TREEMON_SET_R_ROUTE4', s, count=1))
print('ok')
