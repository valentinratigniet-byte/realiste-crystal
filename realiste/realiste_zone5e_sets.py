# Génère realiste_zone5e_sets.txt (sets A/B/C Planque Rocket) et vérifie la légalité de chaque attaque.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import sys, unicodedata
from realiste_sets import legal, MV
TM_A = {'MUD_SLAP','NIGHTMARE','FLASH','ROAR','SWIFT','FURY_CUTTER','HEADBUTT','CUT','SWEET_SCENT','ROLLOUT','DIG','ATTRACT','RETURN','FRUSTRATION','FIRE_PUNCH','ICE_PUNCH','THUNDERPUNCH','THUNDER','BLIZZARD','FIRE_BLAST','ROCK_SMASH','ENDURE','SURF','SHADOW_BALL','STRENGTH','SWAGGER','SNORE','DETECT','HIDDEN_POWER','DEFENSE_CURL','SLUDGE_BOMB','THIEF','WHIRLPOOL'}
TM_BC = TM_A | {'DYNAMICPUNCH','IRON_TAIL','ICY_WIND','FLY'}
GOLB = 'Cru-Aile, Onde Folie, Morsure, Vampirisme'; CROB = 'Vol, Onde Folie, Morsure, Vampirisme'
MUK = 'Detritus, Lilliput, Poing De Feu, Poing-Eclair'; MUK_BC = 'Detritus, Lilliput, Poing De Feu, Acidarmure'
RATI = 'Croc Fatal, Croc De Mort, Vive-Attaque, Tunnel'
WEEZ = 'Detritus, Brouillard, Deflagration, Destruction'; WEEZ_BC = 'Detritus, Brouillard, Deflagration, Explosion'
ARBO = 'Intimidation, Bomb-Beurk, Machouille, Tunnel'; VILE = 'Poudre Dodo, Danse-Fleur, Bomb-Beurk, Rayon Lune'
PERS = 'Hypnose, Morsure, Feinte, Ball\'Ombre'; PERS_BC = 'Hypnose, Tranche, Feinte, Ball\'Ombre'
MURK = 'Bec Vrille, Tenebres, Feinte, Vol'; HOUN = 'Lance-Flamme, Machouille, Feinte, Ball\'Ombre'
A = {
 'GRUNTM_20': ['Hypnose, Cauchemar, Choc Mental, Poing-Eclair', 'Tranche, Eclate-Roc, Feinte, Jet De Sable'],
 'GRUNTM_21': [GOLB, MUK, RATI],
 'JED': ['Fatal-Foudre, Cage-Eclair, Triplattaque, Ultrason', 'Triplattaque, Soin, Adaptation2, Blizzard', 'Fatal-Foudre, Meteores, Mur Lumiere, Destruction'],
 'GRUNTM_16': [RATI, 'Croc Fatal, Puissance, Croc De Mort, Ball\'Ombre', 'Croc Fatal, Vive-Attaque, Fatal-Foudre, Blizzard', 'Croc Fatal, Grimace, Croc De Mort, Coud\'Boue'],
 'GRUNTM_17': [GOLB], 'GRUNTM_18': [RATI, MUK, GOLB],
 'GRUNTM_19': [WEEZ, 'Double-Dard, Dard-Nuee, Puissance, Poursuite'],
 'GRUNTF_5': [ARBO, 'Feinte, Poinglace, Vive-Attaque, Ball\'Ombre'],
 'GRUNTM_28': ['Grobisou, Psyko, Poinglace, Cauchemar', 'Lance-Flamme, Coup-Croix, Poing-Eclair, Brouillard', 'Poing-Eclair, Coup-Croix, Poing De Feu, Poinglace'],
 'ROSS': [WEEZ, 'Tonnerre, Coud\'Boue, Vive-Attaque, Cage-Eclair'],
 'MITCH': ['Morphing', 'Rafale Psy, Mur Lumiere, Protection, Ball\'Ombre'],
 'EXECUTIVEF_2': [ARBO, VILE, PERS, 'Bec Vrille, Tenebres, Feinte, Poursuite'],
 'EXECUTIVEM_4': [GOLB, RATI, 'Detritus, Brouillard, Explosion, Deflagration', HOUN],
}
BC = {
 'GRUNTM_20': {0: 'Hypnose, Cauchemar, Psyko, Poing-Eclair', 1: 'Tranche, Eclate-Roc, Feinte, Queue De Fer'},
 'GRUNTM_21': {1: MUK_BC}, 'GRUNTM_18': {1: MUK_BC},
 'JED': {2: 'Fatal-Foudre, Meteores, Mur Lumiere, Explosion'},
 'GRUNTM_19': {0: WEEZ_BC, 1: 'Double-Dard, Dard-Nuee, Puissance, Hate'},
 'GRUNTM_28': {1: 'Lance-Flamme, Coup-Croix, Poing-Eclair, Onde Folie', 2: 'Tonnerre, Coup-Croix, Poing De Feu, Poinglace'},
 'ROSS': {0: WEEZ_BC, 1: 'Tonnerre, Coud\'Boue, Queue De Fer, Cage-Eclair'},
}
C = {
 'GRUNTM_21': {0: CROB}, 'GRUNTM_17': {0: CROB}, 'GRUNTM_18': {2: CROB},
 'JED': {0: 'Verrouillage, Elecanon, Triplattaque, Cage-Eclair', 1: 'Verrouillage, Elecanon, Triplattaque, Soin'},
}
# Admins : équipes B et C complètes (trois équipes distinctes)
FULL = {
 'EXECUTIVEF_2': {'B': [ARBO, VILE, PERS_BC, CROB, MURK], 'C': [ARBO, VILE, PERS_BC, CROB, HOUN, MURK]},
 'EXECUTIVEM_4': {'B': [CROB, RATI, 'Detritus, Brouillard, Prlvt Destin, Explosion', 'Mania, Fatal-Foudre, Blizzard, Queue De Fer', HOUN],
                  'C': [CROB, RATI, 'Detritus, Brouillard, Prlvt Destin, Explosion', 'Mania, Fatal-Foudre, Blizzard, Queue De Fer', 'Hypnose, Devoreve, Ball\'Ombre, Prlvt Destin', HOUN]},
}
def norm(x): return ''.join(c for c in unicodedata.normalize('NFD', x.upper()) if unicodedata.category(c) != 'Mn').replace(' ', '').replace("'", '').replace('.', '').replace('-', '')
FR = {norm(v): k for k, v in MV.items()}
out, bad = ['# Sets zone 5-7 partie 5 (générés par realiste_zone5e_sets.py)'], 0
for l in open('realiste_zone5e.txt', encoding='utf-8'):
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
            for mv in s.split(','):
                if FR[norm(mv.strip())] not in ok: bad += 1; print('ILLÉGAL', t, k, m, mv.strip())
        out.append(f"{c} {t}{'' if k == 'A' else '/' + k} | " + ' | '.join(f'{m}: {s}' for m, s in zip(mons, sets)))
if bad: sys.exit(f'{bad} attaque(s) illégale(s)')
open('realiste_zone5e_sets.txt', 'w', encoding='utf-8').write('\n'.join(out) + '\n')
print(len(out) - 1, 'lignes, toutes légales')
