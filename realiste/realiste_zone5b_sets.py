# Génère realiste_zone5b_sets.txt (sets A/B/C Routes 40-41, Irisia, Chuck) et vérifie la légalité de chaque attaque.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import sys, unicodedata
from realiste_sets import legal, MV
TM_A = {'MUD_SLAP','NIGHTMARE','FLASH','ROAR','SWIFT','FURY_CUTTER','HEADBUTT','CUT','SWEET_SCENT','ROLLOUT','DIG','ATTRACT','RETURN','FRUSTRATION','FIRE_PUNCH','ICE_PUNCH','THUNDERPUNCH','THUNDER','BLIZZARD','FIRE_BLAST','ROCK_SMASH','ENDURE','SURF','SHADOW_BALL','STRENGTH','SWAGGER','SNORE','DETECT','HIDDEN_POWER','DEFENSE_CURL','SLUDGE_BOMB','THIEF','WHIRLPOOL'}
TM_BC = TM_A | {'DYNAMICPUNCH','IRON_TAIL','ICY_WIND','FLY'}
STAR = 'Surf, Fatal-Foudre, Soin, Onde Folie'
CLOY = 'Picots, Onde Boreale, Abri, Surf'; CLOY_BC = 'Picots, Picanon, Abri, Surf'
TENTA = 'Surf, Bomb-Beurk, Bouclier, Ligotage'; LANT = 'Surf, Etincelle, Onde Folie, Cage-Eclair'
SEAK = 'Surf, Koud\'Korne, Ultrason, Fleau'; SEAK_BC = 'Cascade, Koud\'Korne, Ultrason, Fleau'; QWIL = 'Picots, Bomb-Beurk, Surf, Ultrason'
MACHOKE = 'Coup-Croix, Frappe Atlas, Poing De Feu, Puissance'; MACHOKE_BC = 'Coup-Croix, Frappe Atlas, Poing De Feu, Dynamopoing'
A = {
 'ELAINE': [STAR], 'PAULA': [STAR, CLOY], 'SIMON': [TENTA, QWIL],
 'RANDALL': [CLOY, 'Danse Pluie, Surf, Morsure, Poinglace'],
 'KAYLEE': [SEAK, LANT, 'Seisme, Surf, Amnesie, Poinglace'], 'SUSIE': ['Surf, Psyko, Laser Glace, Entrave', SEAK],
 'DENISE': ['Laser Glace, Surf, Repos, Ronflement'],
 'KARA': ['Surf, Octazooka, Ouragan, Brouillard', STAR],
 'WENDY': ['Surf, Octazooka, Ouragan, Brouillard', 'Surf, Blizzard, Ouragan, Brouillard'],
 'CHARLIE': [CLOY, TENTA],
 'GEORGE': [TENTA, 'Surf, Bomb-Beurk, Blizzard, Ultrason', STAR, 'Verrouillage, Octazooka, Rafale Psy, Onde Boreale'],
 'BERKE': [LANT, QWIL], 'KIRK': ['Mania, Surf, Ouragan, Groz\'Yeux', 'Morsure, Surf, Fatal-Foudre, Mania'],
 'MATHEW': [QWIL, 'Ecrasement, Guillotine, Abri, Surf'],
 'EUSINE': ['Hypnose, Cauchemar, Choc Mental, Poing-Eclair', 'Hypnose, Devoreve, Ball\'Ombre, Prlvt Destin', 'Fatal-Foudre, Meteores, Mur Lumiere, Destruction'],
 'YOSHI': ['Mawashi Geri, Tour Rapide, Riposte, Hate', 'Lire-Esprit, Pied Voltige, Mawashi Geri, Coud\'Boue'],
 'LAO': [MACHOKE, 'Mach Punch, Poing De Feu, Poinglace, Poing-Eclair'],
 'NOB': [MACHOKE, 'Coup-Croix, Tunnel, Poing De Feu, Puissance'],
 'LUNG': ['Hypnose, Sacrifice, Surf, Cognobidon', 'Poing-Karate, Frappe Atlas, Tunnel, Poing-Eclair'],
 'CHUCK1': ['Coup-Croix, Frappe Atlas, Tunnel, Poing-Eclair', 'Lire-Esprit, Pied Voltige, Mawashi Geri, Coud\'Boue',
            'Mach Punch, Poing De Feu, Poinglace, Poing-Eclair', 'Hate, Riposte, Tour Rapide, Mawashi Geri',
            'Tenacite, Belier, Furie, Eclate-Roc', 'Hypnose, Lire-Esprit, Sacrifice, Surf'],
}
BC = {
 'PAULA': {1: CLOY_BC}, 'RANDALL': {0: CLOY_BC}, 'CHARLIE': {0: CLOY_BC},
 'KARA': {0: 'Surf, Octazooka, Ouragan, Hate'}, 'WENDY': {0: 'Surf, Octazooka, Ouragan, Hate', 1: 'Surf, Blizzard, Ouragan, Hate'},
 'KAYLEE': {0: SEAK_BC}, 'SUSIE': {1: SEAK_BC}, 'MATHEW': {1: 'Pince-Masse, Guillotine, Abri, Surf'},
 'EUSINE': {0: 'Hypnose, Cauchemar, Psyko, Poing-Eclair', 2: 'Fatal-Foudre, Meteores, Mur Lumiere, Explosion'},
 'YOSHI': {0: 'Mawashi Geri, Tour Rapide, Riposte, Detection'},
 'LAO': {0: MACHOKE_BC, 1: 'Mach Punch, Poing De Feu, Poinglace, Dynamopoing'},
 'NOB': {0: MACHOKE_BC, 1: 'Coup-Croix, Tunnel, Poing De Feu, Dynamopoing'},
 'LUNG': {0: 'Hypnose, Lire-Esprit, Dynamopoing, Surf'},
 'CHUCK1': {1: 'Lire-Esprit, Pied Voltige, Tenacite, Mawashi Geri', 2: 'Mach Punch, Poing De Feu, Poinglace, Dynamopoing',
            3: 'Hate, Riposte, Tour Rapide, Detection', 4: 'Tenacite, Contre, Belier, Eclate-Roc', 5: 'Hypnose, Lire-Esprit, Dynamopoing, Surf'},
}
C = {
 'GEORGE': {3: 'Verrouillage, Octazooka, Laser Glace, Onde Boreale'},
 'KIRK': {0: 'Mania, Surf, Ouragan, Danse Pluie', 1: 'Morsure, Surf, Fatal-Foudre, Hydrocanon'},
 'YOSHI': {1: 'Lire-Esprit, Pied Voltige, Ultimawashi, Coud\'Boue'},
 'LUNG': {1: 'Coup-Croix, Frappe Atlas, Tunnel, Poing-Eclair'},
 'CHUCK1': {1: 'Lire-Esprit, Pied Voltige, Ultimawashi, Tenacite', 3: 'Triple Pied, Riposte, Tour Rapide, Detection'},
}
def norm(x): return ''.join(c for c in unicodedata.normalize('NFD', x.upper()) if unicodedata.category(c) != 'Mn').replace(' ', '').replace("'", '').replace('.', '').replace('-', '')
FR = {norm(v): k for k, v in MV.items()}
out, bad = ['# Sets zone 5-7 partie 2 (générés par realiste_zone5b_sets.py)'], 0
for l in open('realiste_zone5b.txt', encoding='utf-8'):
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
open('realiste_zone5b_sets.txt', 'w', encoding='utf-8').write('\n'.join(out) + '\n')
print(len(out) - 1, 'lignes, toutes légales')
