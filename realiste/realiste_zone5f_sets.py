# Génère realiste_zone5f_sets.txt (sets A/B/C Acajou (arène) et Route 44) et vérifie la légalité de chaque attaque.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import sys, unicodedata
from realiste_sets import legal, MV
TM_A = {'MUD_SLAP','NIGHTMARE','FLASH','ROAR','SWIFT','FURY_CUTTER','HEADBUTT','CUT','SWEET_SCENT','ROLLOUT','DIG','ATTRACT','RETURN','FRUSTRATION','FIRE_PUNCH','ICE_PUNCH','THUNDERPUNCH','THUNDER','BLIZZARD','FIRE_BLAST','ROCK_SMASH','ENDURE','SURF','SHADOW_BALL','STRENGTH','SWAGGER','SNORE','DETECT','HIDDEN_POWER','DEFENSE_CURL','SLUDGE_BOMB','THIEF','WHIRLPOOL'}
TM_BC = TM_A | {'DYNAMICPUNCH','IRON_TAIL','ICY_WIND','FLY'}
JYNX = 'Grobisou, Psyko, Poinglace, Cauchemar'; DEWG = 'Laser Glace, Surf, Repos, Ronflement'
CLOY = 'Picots, Onde Boreale, Abri, Surf'; CLOY_BC = 'Picots, Picanon, Abri, Surf'
OCTI = 'Verrouillage, Octazooka, Rafale Psy, Onde Boreale'; OCTI_C = 'Verrouillage, Octazooka, Laser Glace, Onde Boreale'
XATU = 'Prescience, Onde Folie, Tenebres, Bec Vrille'
A = {
 'ROXANNE': [JYNX, 'Feinte, Poinglace, Vive-Attaque, Ball\'Ombre'],
 'CLARISSA': [DEWG, 'Cadeau, Blizzard, Vive-Attaque, Meteores'],
 'RONALD': ['Laser Glace, Surf, Belier, Requiem', 'Poudreuse, Belier, Coud\'Boue, Eboulement'],
 'BRAD': ['Poudreuse, Coud\'Boue, Eboulement, Plaquage', 'Feinte, Poinglace, Vive-Attaque, Tunnel'],
 'DOUGLAS': [CLOY, 'Laser Glace, Surf, Plaquage, Onde Folie'],
 'VANCE1': ['Cru-Aile, Vive-Attaque, Jet De Sable, Retour', 'Bec Vrille, Tenebres, Feinte, Poursuite', XATU],
 'PHIL': ['Prescience, Cauchemar, Tenebres, Bec Vrille', 'Psyko, Soin, Mur Lumiere, Poing De Feu', 'Ecrasement, Choc Mental, Ball\'Ombre, Hate'],
 'WILTON1': ['Picots, Bomb-Beurk, Surf, Ultrason', OCTI, 'Surf, Koud\'Korne, Ultrason, Fleau'],
 'EDGAR': [OCTI, 'Mania, Surf, Ouragan, Groz\'Yeux'],
 'CYBIL': ['Poudre Dodo, Rafale Psy, Tornade, Poudre Toxik', 'Danse-Fleur, Poudre Dodo, Rayon Lune, Acide', 'Seisme, Surf, Amnesie, Poinglace'],
 'ZACH': ['Empal\'Korne, Eboulement, Tunnel, Poing De Feu', 'Tenacite, Belier, Furie, Eclate-Roc'],
 'ALLEN': ['Lance-Flamme, Cru-Aile, Tranche, Eboulement', 'Poing-Eclair, Coup-Croix, Poing De Feu, Poinglace'],
 'PRYCE1': [DEWG, 'Picots, Picanon, Abri, Surf', JYNX, 'Feinte, Vent Glace, Hate, Ball\'Ombre', 'Laser Glace, Surf, Danse Pluie, Fatal-Foudre', 'Blizzard, Eboulement, Coud\'Boue, Belier'],
}
BC = {
 'ROXANNE': {1: 'Feinte, Poinglace, Hate, Ball\'Ombre'},
 'CLARISSA': {1: 'Cadeau, Blizzard, Vive-Attaque, Vol'},
 'DOUGLAS': {0: CLOY_BC},
 'VANCE1': {0: 'Vol, Vive-Attaque, Jet De Sable, Retour', 1: 'Bec Vrille, Tenebres, Feinte, Vol'},
 'PHIL': {0: XATU, 2: 'Ecrasement, Rafale Psy, Ball\'Ombre, Hate'},
 'WILTON1': {2: 'Cascade, Koud\'Korne, Ultrason, Fleau'},
 'EDGAR': {1: 'Mania, Hydrocanon, Ouragan, Groz\'Yeux'},
 'ZACH': {1: 'Tenacite, Belier, Contre, Eclate-Roc'},
 'ALLEN': {0: 'Lance-Flamme, Vol, Tranche, Eboulement', 1: 'Tonnerre, Coup-Croix, Poing De Feu, Poinglace'},
}
C = {
 'WILTON1': {1: OCTI_C}, 'EDGAR': {0: OCTI_C},
 'PRYCE1': {3: 'Feinte, Vent Glace, Tranche, Ball\'Ombre', 4: 'Laser Glace, Surf, Danse Pluie, Requiem'},
}
FULL = {}
def norm(x): return ''.join(c for c in unicodedata.normalize('NFD', x.upper()) if unicodedata.category(c) != 'Mn').replace(' ', '').replace("'", '').replace('.', '').replace('-', '')
FR = {norm(v): k for k, v in MV.items()}
out, bad = ['# Sets zone 5-7 partie 6 (générés par realiste_zone5f_sets.py)'], 0
for l in open('realiste_zone5f.txt', encoding='utf-8'):
    if not l.strip() or l.startswith('#'): continue
    head, *teams = [x.strip() for x in l.split('|')]
    c, t = head.split()
    for k, team in zip('ABC', teams):
        sets = list(A[t])
        if k in 'BC': sets = [BC.get(t, {}).get(i, s) for i, s in enumerate(sets)]
        if k == 'C': sets = [C.get(t, {}).get(i, s) for i, s in enumerate(sets)]
        if k in FULL.get(t, {}): sets = FULL[t][k]
        mons = [m.strip() for m in team.split(',')]
        assert len(mons) == len(sets), t
        for m, s in zip(mons, sets):
            lv, sp = m.split(); lvm, egg, tm = legal(sp, int(lv))
            ok = set(lvm) | set(egg) | {x for x in tm if x in (TM_A if k == 'A' else TM_BC)}
            # Champion : CT du badge qu'il donne autorisée dans ses 3 équipes (même règle que Mortimer/Jasmine)
            if c == 'CHUCK': ok |= {x for x in tm if x == 'DYNAMICPUNCH'}
            if c == 'PRYCE': ok |= {x for x in tm if x == 'ICY_WIND'}
            for mv in s.split(','):
                if FR[norm(mv.strip())] not in ok: bad += 1; print('ILLÉGAL', t, k, m, mv.strip())
        out.append(f"{c} {t}{'' if k == 'A' else '/' + k} | " + ' | '.join(f'{m}: {s}' for m, s in zip(mons, sets)))
if bad: sys.exit(f'{bad} attaque(s) illégale(s)')
open('realiste_zone5f_sets.txt', 'w', encoding='utf-8').write('\n'.join(out) + '\n')
print(len(out) - 1, 'lignes, toutes légales')
