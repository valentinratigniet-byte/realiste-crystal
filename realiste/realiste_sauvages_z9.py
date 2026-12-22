# Réaliste Crystal, zone 9 (validé le 22/12) : herbe/grottes, surf, pêche, arbres des Routes 26/27, Chutes Tohjo, Route Victoire.
# Usage unique (vérifie chaque remplacement). Niveaux pour 8 badges : 54 (Canne 52, Super 54, Méga 60, arbres 52) ;
# Route 27 : -6 avec 7 badges de Johto, -12 avec 6 ou moins (RealisteRoute27Level, move_mon.asm).
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re
R = '../'
def edit(f, fn):
    p = R + f; s = open(p, encoding='utf-8').read(); s = fn(s); open(p, 'w', encoding='utf-8', newline='').write(s)
TOHJO = 'GOLBAT SLOWBRO RATICATE GOLDUCK SLOWKING CROBAT AZUMARILL'; VR = 'GOLEM RHYDON STEELIX CROBAT SANDSLASH MACHAMP TYRANITAR'
G = {'ROUTE_27': ('DODRIO ARBOK RAPIDASH RATICATE SANDSLASH FEAROW TAUROS', 'QUAGSIRE NOCTOWL RATICATE ARBOK GOLBAT HOUNDOOM URSARING'),
     'ROUTE_26': ('DODRIO SANDSLASH RAPIDASH RATICATE ARBOK PERSIAN KANGASKHAN', 'NOCTOWL RATICATE QUAGSIRE PERSIAN GOLBAT HOUNDOOM URSARING'),
     'TOHJO_FALLS': (TOHJO, TOHJO), 'VICTORY_ROAD': (VR, VR)}
def grass(s):
    for mp, (day, nite) in G.items():
        per = lambda l: ''.join(f'\tdb 54, {x}\n' for x in l.split())
        s, n = re.subn(rf'def_grass_wildmons {mp}\n(\tdb [^\n]*encounter rates[^\n]*\n).*?end_grass_wildmons',
                       lambda m: f'def_grass_wildmons {mp} ; Réaliste\n{m[1]}\t; morn\n{per(day)}\t; day\n{per(day)}\t; nite\n{per(nite)}\tend_grass_wildmons', s, count=1, flags=re.S)
        assert n == 1, mp
    return s
edit('data/wild/kanto_grass.asm', grass)
SEA, FRESH = 'TENTACRUEL LANTURN LAPRAS', 'SEAKING SLOWBRO GYARADOS'
def water(s):
    for mp, sp in (('ROUTE_26', SEA), ('ROUTE_27', SEA), ('TOHJO_FALLS', FRESH)):
        body = ''.join(f'\tdb 54, {x}\n' for x in sp.split())
        s, n = re.subn(rf'(def_water_wildmons {mp})\n(\tdb [^\n]*\n)(?:\tdb \d+, \w+\n){{3}}', lambda m: f'{m[1]} ; Réaliste\n{m[2]}{body}', s)
        assert n == 1, mp
    return s
edit('data/wild/kanto_water.asm', water)
def group(name, old, good, sup):
    rows = lambda lst, pcts, lv: ''.join(f'\tdb {p:16s}{sp}, {lv}\n' for p, sp in zip(pcts, lst.split()))
    return (f'.{name}_Old: ; Réaliste (zone 9)\n' + rows(old, ['70 percent + 1,', '85 percent + 1,', '100 percent,'], 52) +
            f'.{name}_Good:\n' + rows(good, ['35 percent,', '70 percent,', '90 percent + 1,', '100 percent,'], 54) +
            f'.{name}_Super:\n' + rows(sup, ['40 percent,', '70 percent,', '90 percent + 1,', '100 percent,'], 60) + '\n')
def fish(s):
    o = '\tfishgroup 50 percent + 1, .RZ5Fresh_Old, .RZ5Fresh_Good, .RZ5Fresh_Super\n'; assert s.count(o) == 1
    s = s.replace(o, o + '\tfishgroup 50 percent + 1, .RZ9Sea_Old, .RZ9Sea_Good, .RZ9Sea_Super\n\tfishgroup 50 percent + 1, .RZ9Fresh_Old, .RZ9Fresh_Good, .RZ9Fresh_Super\n')
    o = '.RZ5Sea_Old: ; Réaliste'; assert s.count(o) == 1
    return s.replace(o, group('RZ9Sea', 'MAGIKARP TENTACRUEL KINGLER', 'TENTACRUEL LANTURN CLOYSTER CORSOLA', 'TENTACRUEL LANTURN KINGLER GYARADOS') +
                     group('RZ9Fresh', 'MAGIKARP SEAKING POLIWHIRL', 'SEAKING POLIWHIRL SLOWBRO GOLDUCK', 'SEAKING POLIWRATH GYARADOS SLOWKING') + o)
edit('data/wild/fish.asm', fish)
def consts(s):
    o = '\tconst FISHGROUP_R_Z5_FRESH ; Réaliste\n'; assert s.count(o) == 1
    return s.replace(o, o + '\tconst FISHGROUP_R_Z9_SEA ; Réaliste\n\tconst FISHGROUP_R_Z9_FRESH ; Réaliste\n')
edit('constants/map_data_constants.asm', consts)
def maps(s):
    for m, g in (('Route26', 'Z9_SEA'), ('Route27', 'Z9_SEA'), ('TohjoFalls', 'Z9_FRESH'), ('VictoryRoad', 'Z9_FRESH')):
        s, n = re.subn(rf'(\tmap {m}, [^\n]*)FISHGROUP_\w+', rf'\1FISHGROUP_R_{g}', s); assert n == 1, m
    return s
edit('data/maps/maps.asm', maps)
def trees(s):
    o = '\tdw TreeMonSet_RZone8\n'; assert s.count(o) == 1; s = s.replace(o, o + '\tdw TreeMonSet_RZone9\n')
    a = s.index('TreeMonSet_RZone8: ; Réaliste'); b = s.index('\tdb -1\n', s.index('; rare', a)) + len('\tdb -1\n')
    return s[:b] + '''
TreeMonSet_RZone9: ; Réaliste (zone 9, Routes 26 et 27)
; common
	db 30, NOCTOWL, 52
	db 25, FEAROW, 52
	db 25, EXEGGUTOR, 52
	db 20, FORRETRESS, 52
	db -1
; rare
	db 40, HERACROSS, 52
	db 40, FORRETRESS, 52
	db 20, EXEGGUTOR, 52
	db -1
''' + s[b:]
edit('data/wild/treemons.asm', trees)
edit('constants/pokemon_data_constants.asm', lambda s: s.replace('\tconst TREEMON_SET_R_ZONE8 ; Réaliste\n', '\tconst TREEMON_SET_R_ZONE8 ; Réaliste\n\tconst TREEMON_SET_R_ZONE9 ; Réaliste\n', 1))
def tmaps(s):
    for m in ('ROUTE_26', 'ROUTE_27'):
        s, n = re.subn(rf'(treemon_map {m},\s+)TREEMON_SET_KANTO', r'\1TREEMON_SET_R_ZONE9', s); assert n == 1, m
    return s
edit('data/wild/treemon_maps.asm', tmaps)
def bonus(s):
    o = '''; zone 8 d'abord (certains lieux partagent un repère avec les zones 5-7 ou 1-3)
	ld hl, RealisteZone8Maps'''
    assert s.count(o) == 1
    s = s.replace(o, '''; Route 27 (zone 9, accessible dès le 4e badge) : niveau selon le total des badges de Johto
	ld a, b
	cp GROUP_ROUTE_27
	jr nz, .not_route27
	ld a, c
	cp MAP_ROUTE_27
	jr nz, .not_route27
	call RealisteRoute27Level
	jr .done
.not_route27
''' + o)
    o = 'RealisteZone8Maps:\n'; assert s.count(o) == 1
    return s.replace(o, '''RealisteRoute27Level:
; Réaliste : sauvages de la Route 27 (données pour 8 badges) : -6 niveaux avec 7 badges de Johto, -12 avec 6 ou moins.
	ld a, [wJohtoBadges]
	ld b, 0
.count
	and a
	jr z, .counted
	ld c, a
	dec a
	and c
	inc b
	jr .count
.counted
	ld a, b
	cp 8
	ret nc
	ld a, [wCurPartyLevel]
	sub 6
	ld [wCurPartyLevel], a
	ld a, b
	cp 7
	ret nc
	ld a, [wCurPartyLevel]
	sub 6
	ld [wCurPartyLevel], a
	ret

''' + o)
edit('engine/pokemon/move_mon.asm', bonus)
print('ok')
