# Génère realiste_zone5d_sets.txt (sets A/B/C Route 43 et Lac Colère) et vérifie la légalité de chaque attaque.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import sys, unicodedata
from realiste_sets import legal, MV
TM_A = {'MUD_SLAP','NIGHTMARE','FLASH','ROAR','SWIFT','FURY_CUTTER','HEADBUTT','CUT','SWEET_SCENT','ROLLOUT','DIG','ATTRACT','RETURN','FRUSTRATION','FIRE_PUNCH','ICE_PUNCH','THUNDERPUNCH','THUNDER','BLIZZARD','FIRE_BLAST','ROCK_SMASH','ENDURE','SURF','SHADOW_BALL','STRENGTH','SWAGGER','SNORE','DETECT','HIDDEN_POWER','DEFENSE_CURL','SLUDGE_BOMB','THIEF','WHIRLPOOL'}
TM_BC = TM_A | {'DYNAMICPUNCH','IRON_TAIL','ICY_WIND','FLY'}
A = {
 'SPENCER': ['Tranche, Tunnel, Griffe Acier, Jet De Sable', 'Cru-Aile, Onde Folie, Morsure, Vampirisme'],
 'BEN': ['Repli, Surf, Choc Mental, Malediction', 'Machouille, Eboulement, Tunnel, Fatal-Foudre'],
 'BRENT1': ['Cognobidon, Plaquage, Ultrason, Ligotage', 'Ultimapoing, Morsure, Poing De Feu, Ecrasement'],
 'RON': ['Mania, Ball\'Ombre, Fatal-Foudre, Poing De Feu', 'Plaquage, Surf, Poinglace, Morsure'],
 'MARVIN': ['Mania, Surf, Ouragan, Groz\'Yeux', 'Morsure, Surf, Fatal-Foudre, Draco-Rage'],
 'TIFFANY3': ['Berceuse, Rayon Lune, Fatal-Foudre, Poinglace', 'Berceuse, Plaquage, Repos, Ronflement'],
 'ANDRE': ['Surf, Octazooka, Ouragan, Brouillard', 'Mania, Surf, Ouragan, Groz\'Yeux'],
 'RAYMOND': ['Surf, Koud\'Korne, Ultrason, Fleau', 'Surf, Onde Boreale, Morsure, Jet De Sable'],
 'AARON': ['Vampigraine, Poudre Dodo, Tranch\'Herbe, Poudre Toxik', 'Lance-Flamme, Cru-Aile, Tranche, Eboulement', 'Danse Pluie, Surf, Morsure, Poinglace'],
 'LOIS': ['Vampigraine, Poudre Dodo, Mega-Sangsue, Protection', 'Lance-Flamme, Onde Folie, Rune Protect, Hypnose', 'Rafale Psy, Ball\'Ombre, Vive-Attaque, Morsure'],
}
BC = {
 'SPENCER': {0: 'Tranche, Tunnel, Griffe Acier, Queue De Fer'},
 'BEN': {1: 'Machouille, Eboulement, Tunnel, Queue De Fer'},
 'RON': {0: 'Mania, Empal\'Korne, Fatal-Foudre, Poing De Feu'},
 'MARVIN': {1: 'Morsure, Hydrocanon, Fatal-Foudre, Draco-Rage'},
 'ANDRE': {0: 'Surf, Octazooka, Ouragan, Hate', 1: 'Mania, Hydrocanon, Ouragan, Groz\'Yeux'},
 'RAYMOND': {0: 'Cascade, Koud\'Korne, Ultrason, Fleau', 1: 'Surf, Onde Boreale, Morsure, Buee Noire'},
 'AARON': {0: 'Vampigraine, Poudre Dodo, Tranch\'Herbe, Synthese', 1: 'Lance-Flamme, Vol, Tranche, Eboulement'},
 'LOIS': {2: 'Rafale Psy, Ball\'Ombre, Vive-Attaque, Queue De Fer'},
}
C = {
 'SPENCER': {1: 'Vol, Onde Folie, Morsure, Vampirisme'},
 'BEN': {0: 'Repli, Surf, Choc Mental, Amnesie'},
 'BRENT1': {1: 'Ultimapoing, Uppercut, Poing De Feu, Ecrasement'},
 'MARVIN': {0: 'Mania, Surf, Ouragan, Danse Pluie'},
 'TIFFANY3': {1: 'Berceuse, Damocles, Repos, Ronflement'},
}
def norm(x): return ''.join(c for c in unicodedata.normalize('NFD', x.upper()) if unicodedata.category(c) != 'Mn').replace(' ', '').replace("'", '').replace('.', '').replace('-', '')
FR = {norm(v): k for k, v in MV.items()}
out, bad = ['# Sets zone 5-7 partie 4 (générés par realiste_zone5d_sets.py)'], 0
for l in open('realiste_zone5d.txt', encoding='utf-8'):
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
open('realiste_zone5d_sets.txt', 'w', encoding='utf-8').write('\n'.join(out) + '\n')
print(len(out) - 1, 'lignes, toutes légales')
