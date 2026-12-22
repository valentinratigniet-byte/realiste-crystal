# Génère realiste_zone5c_sets.txt (sets A/B/C Route 42 et Mont Creuset) et vérifie la légalité de chaque attaque.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import sys, unicodedata
from realiste_sets import legal, MV
TM_A = {'MUD_SLAP','NIGHTMARE','FLASH','ROAR','SWIFT','FURY_CUTTER','HEADBUTT','CUT','SWEET_SCENT','ROLLOUT','DIG','ATTRACT','RETURN','FRUSTRATION','FIRE_PUNCH','ICE_PUNCH','THUNDERPUNCH','THUNDER','BLIZZARD','FIRE_BLAST','ROCK_SMASH','ENDURE','SURF','SHADOW_BALL','STRENGTH','SWAGGER','SNORE','DETECT','HIDDEN_POWER','DEFENSE_CURL','SLUDGE_BOMB','THIEF','WHIRLPOOL'}
TM_BC = TM_A | {'DYNAMICPUNCH','IRON_TAIL','ICY_WIND','FLY'}
SEAK = 'Surf, Koud\'Korne, Ultrason, Fleau'; QWIL = 'Picots, Bomb-Beurk, Surf, Ultrason'; LANT = 'Surf, Etincelle, Onde Folie, Cage-Eclair'
GRAV = 'Seisme, Eboulement, Boul\'Armure, Roulade'; GRAV_BC = 'Seisme, Eboulement, Roulade, Explosion'
A = {
 'TULLY1': [SEAK, QWIL, LANT],
 'SHANE': ['Plaquage, Fatal-Foudre, Poinglace, Coud\'Boue', 'Ultimapoing, Poinglace, Poing-Eclair, Morsure'],
 'BENJAMIN': [GRAV, 'Tunnel, Tranche, Triplattaque, Jet De Sable', 'Empal\'Korne, Eboulement, Tunnel, Poing De Feu'],
 'MILLER': ['Mania, Coud\'Boue, Fatal-Foudre, Poinglace', 'Boul\'Armure, Roulade, Ultrason, Ecrasement', 'Eboulement, Tunnel, Ecrasement, Grimace'],
 'MARKUS': ['Repli, Surf, Choc Mental, Rune Protect', 'Detritus, Lilliput, Poing De Feu, Poing-Eclair', 'Detritus, Brouillard, Deflagration, Destruction'],
 'KIYO': ['Poing-Karate, Frappe Atlas, Tunnel, Poing-Eclair', 'Lire-Esprit, Pied Voltige, Mawashi Geri, Coud\'Boue', 'Mach Punch, Poing De Feu, Poinglace, Poing-Eclair'],
}
BC = {
 'SHANE': {1: 'Ultimapoing, Poinglace, Poing-Eclair, Uppercut'},
 'TULLY1': {0: 'Cascade, Koud\'Korne, Ultrason, Fleau'},
 'SHANE': {0: 'Plaquage, Fatal-Foudre, Poinglace, Queue De Fer', },
 'BENJAMIN': {0: GRAV_BC, 1: 'Seisme, Tranche, Triplattaque, Jet De Sable'},
 'MILLER': {0: 'Mania, Empal\'Korne, Fatal-Foudre, Poinglace'},
 'MARKUS': {1: 'Detritus, Lilliput, Poing De Feu, Acidarmure', 2: 'Detritus, Brouillard, Deflagration, Explosion'},
 'KIYO': {1: 'Lire-Esprit, Pied Voltige, Mawashi Geri, Tenacite', 2: 'Mach Punch, Poing De Feu, Poinglace, Dynamopoing'},
}
C = {
 'MARKUS': {0: 'Repli, Surf, Choc Mental, Amnesie'},
 'KIYO': {0: 'Coup-Croix, Frappe Atlas, Tunnel, Poing-Eclair', 1: 'Lire-Esprit, Pied Voltige, Ultimawashi, Tenacite'},
}
def norm(x): return ''.join(c for c in unicodedata.normalize('NFD', x.upper()) if unicodedata.category(c) != 'Mn').replace(' ', '').replace("'", '').replace('.', '').replace('-', '')
FR = {norm(v): k for k, v in MV.items()}
out, bad = ['# Sets zone 5-7 partie 3 (générés par realiste_zone5c_sets.py)'], 0
for l in open('realiste_zone5c.txt', encoding='utf-8'):
    if not l.strip() or l.startswith('#'): continue
    head, *teams = [x.strip() for x in l.split('|')]
    c, t = head.split()
    for k, team in zip('ABC', teams):
        sets = list(A[t])
        if k in 'BC': sets = [BC.get(t, {}).get(i, s) for i, s in enumerate(sets)]
        if k == 'C': sets = [C.get(t, {}).get(i, s) for i, s in enumerate(sets)]
        mons = [m.strip() for m in team.split(',')]
        assert len(mons) == len(sets), t
        for m, s in zip(mons, sets):
            lv, sp = m.split(); lvm, egg, tm = legal(sp, int(lv))
            ok = set(lvm) | set(egg) | {x for x in tm if x in (TM_A if k == 'A' else TM_BC)}
            # Champion : CT du badge qu'il donne autorisée dans ses 3 équipes (même règle que Mortimer/Jasmine)
            if c == 'CHUCK': ok |= {x for x in tm if x == 'DYNAMICPUNCH'}
            for mv in s.split(','):
                if FR[norm(mv.strip())] not in ok: bad += 1; print('ILLÉGAL', t, k, m, mv.strip())
        out.append(f"{c} {t}{'' if k == 'A' else '/' + k} | " + ' | '.join(f'{m}: {s}' for m, s in zip(mons, sets)))
if bad: sys.exit(f'{bad} attaque(s) illégale(s)')
open('realiste_zone5c_sets.txt', 'w', encoding='utf-8').write('\n'.join(out) + '\n')
print(len(out) - 1, 'lignes, toutes légales')
