# Zone 8a (Tour Radio + sous-sol + rival, équipes validées le 22/12) : génère realiste_zone8a_sets.txt et vérifie la légalité.
# Une seule équipe par dresseur. Stade final partout (22/12), sauf le Nosferalto du rival (évolue à la Route Victoire). CT : toutes celles obtenables avant la libération de la Tour Radio (= TM_BC des zones 5-7).
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import sys, unicodedata
from realiste_sets import legal, MV
TM_A = {'MUD_SLAP','NIGHTMARE','FLASH','ROAR','SWIFT','FURY_CUTTER','HEADBUTT','CUT','SWEET_SCENT','ROLLOUT','DIG','ATTRACT','RETURN','FRUSTRATION','FIRE_PUNCH','ICE_PUNCH','THUNDERPUNCH','THUNDER','BLIZZARD','FIRE_BLAST','ROCK_SMASH','ENDURE','SURF','SHADOW_BALL','STRENGTH','SWAGGER','SNORE','DETECT','HIDDEN_POWER','DEFENSE_CURL','SLUDGE_BOMB','THIEF','WHIRLPOOL'}
TM = TM_A | {'DYNAMICPUNCH','IRON_TAIL','ICY_WIND','FLY'}
RATI = 'Croc Fatal, Croc De Mort, Vive-Attaque, Tunnel'; RATI2 = "Croc Fatal, Puissance, Croc De Mort, Ball'Ombre"; RATI3 = 'Croc Fatal, Vive-Attaque, Fatal-Foudre, Blizzard'
HOUN = "Lance-Flamme, Machouille, Feinte, Ball'Ombre"; HOUN_BOSS = "Lance-Flamme, Machouille, Bomb-Beurk, Ball'Ombre"
MUK = 'Detritus, Lilliput, Poing De Feu, Poing-Eclair'; MUK2 = 'Bomb-Beurk, Regard Noir, Poinglace, Dynamopoing'
WEEZ = 'Detritus, Brouillard, Deflagration, Explosion'; WEEZ2 = 'Bomb-Beurk, Fatal-Foudre, Prlvt Destin, Explosion'; WEEZ3 = 'Detritus, Buee Noire, Deflagration, Destruction'
GOLB = 'Cru-Aile, Onde Folie, Morsure, Vampirisme'; GOLB2 = 'Cru-Aile, Ultrason, Morsure, Regard Noir'
CROB = 'Vol, Onde Folie, Morsure, Vampirisme'; CROB_BOSS = 'Vol, Onde Folie, Feinte, Vampirisme'
MURK = 'Bec Vrille, Tenebres, Feinte, Vol'
VILE = 'Poudre Dodo, Danse-Fleur, Bomb-Beurk, Rayon Lune'; BELL = 'Para-Spore, Danse-Fleur, Rayon Lune, Synthese'
ARBO = 'Intimidation, Bomb-Beurk, Machouille, Tunnel'; ARBO2 = 'Ligotage, Bomb-Beurk, Machouille, Grincement'
MAGN = 'Fatal-Foudre, Cage-Eclair, Triplattaque, Ultrason'; MAGN2 = 'Elecanon, Verrouillage, Triplattaque, Meteores'
ELEC = 'Fatal-Foudre, Meteores, Mur Lumiere, Explosion'
HYPN = 'Hypnose, Cauchemar, Psyko, Poing-Eclair'; HYPN2 = 'Psyko, Poinglace, Poing De Feu, Hypnose'
PORY = 'Triplattaque, Soin, Fatal-Foudre, Blizzard'
RHYD = 'Ecrasement, Eboulement, Tunnel, Grimace'
NINE = 'Lance-Flamme, Onde Folie, Vive-Attaque, Hypnose'
ARCA = 'Deflagration, Machouille, Belier, Hurlement'
MAGM = 'Lance-Flamme, Poing-Eclair, Coup-Croix, Onde Folie'
SNEA = 'Feinte, Poinglace, Tranche, Vive-Attaque'
SCYT = 'Tranche, Cru-Aile, Danse-Lames, Vive-Attaque'
PERS = "Tranche, Feinte, Hypnose, Ball'Ombre"
MACH = 'Coup-Croix, Poing De Feu, Poinglace, Tunnel'
GENG = "Hypnose, Devoreve, Ball'Ombre, Prlvt Destin"
HAUN = "Hypnose, Cauchemar, Ball'Ombre, Onde Folie"
KADA = 'Psyko, Soin, Poinglace, Poing De Feu'
RIVAL = [('49 GOLBAT', GOLB), ('48 MAGNETON', MAGN), ('49 GENGAR', HAUN), ('50 SNEASEL', SNEA), ('49 ALAKAZAM', KADA)]
T = [
 ('GRUNTM GRUNTM_3', [('47 RATICATE', RATI), ('47 ARBOK', ARBO), ('47 HOUNDOOM', HOUN), ('48 RATICATE', RATI3)]),
 ('GRUNTM GRUNTM_4', [('47 MUK', MUK), ('47 WEEZING', WEEZ3), ('47 MUK', MUK2), ('48 WEEZING', WEEZ)]),
 ('GRUNTM GRUNTM_5', [('46 RATICATE', RATI), ('46 RATICATE', RATI2), ('47 RATICATE', RATI3), ('47 RATICATE', 'Croc Fatal, Grimace, Croc De Mort, Tunnel'), ('48 RATICATE', RATI)]),
 ('GRUNTM GRUNTM_6', [('47 CROBAT', GOLB), ('47 MURKROW', MURK), ('48 CROBAT', GOLB2), ('48 CROBAT', CROB)]),
 ('GRUNTF GRUNTF_2', [('47 MURKROW', MURK), ('47 PERSIAN', PERS), ('48 VILEPLUME', VILE), ('49 ARBOK', ARBO)]),
 ('GRUNTM GRUNTM_7', [('47 WEEZING', WEEZ3), ('47 MUK', MUK), ('47 CROBAT', GOLB), ('47 RATICATE', RATI)]),
 ('GRUNTM GRUNTM_8', [('47 MUK', MUK2), ('47 RATICATE', RATI), ('48 HOUNDOOM', HOUN), ('49 WEEZING', WEEZ)]),
 ('GRUNTM GRUNTM_9', [('47 CROBAT', GOLB), ('47 MUK', MUK), ('48 RATICATE', RATI2), ('49 WEEZING', WEEZ2)]),
 ('SCIENTIST MARC', [('47 ELECTABUZZ', 'Poing-Eclair, Poing De Feu, Poinglace, Coup-Croix'), ('48 MAGNETON', MAGN), ('48 ELECTRODE', ELEC), ('49 MAGNETON', MAGN2)]),
 ('GRUNTM GRUNTM_10', [('47 CROBAT', GOLB), ('47 MUK', MUK), ('47 RATICATE', RATI2), ('48 CROBAT', CROB)]),
 ('GRUNTF GRUNTF_4', [('47 ARBOK', ARBO), ('47 BELLOSSOM', BELL), ('48 ARBOK', ARBO2), ('48 VILEPLUME', VILE)]),
 ('SCIENTIST RICH', [('48 ELECTRODE', ELEC), ('48 HYPNO', HYPN), ('48 MAGNETON', MAGN), ('49 PORYGON2', PORY)]),
 ('EXECUTIVEM EXECUTIVEM_2', [('50 MAGNETON', MAGN2), ('50 HYPNO', HYPN2), ('51 RATICATE', RATI3), ('52 CROBAT', CROB_BOSS)]),
 ('EXECUTIVEM EXECUTIVEM_3', [('50 WEEZING', WEEZ), ('50 WEEZING', WEEZ2), ('50 MUK', MUK2), ('51 WEEZING', WEEZ3), ('52 WEEZING', 'Bomb-Beurk, Brouillard, Deflagration, Explosion')]),
 ('EXECUTIVEF EXECUTIVEF_1', [('50 VILEPLUME', VILE), ('50 MURKROW', MURK), ('51 PERSIAN', PERS), ('51 CROBAT', CROB), ('52 ARBOK', ARBO)]),
 ('EXECUTIVEM EXECUTIVEM_1', [('50 WEEZING', WEEZ), ('50 MACHAMP', MACH), ('50 SNEASEL', SNEA), ('51 CROBAT', CROB_BOSS), ('51 GENGAR', GENG), ('52 HOUNDOOM', HOUN_BOSS)]),
 ('GRUNTM GRUNTM_11', [('47 MUK', MUK), ('47 WEEZING', WEEZ3), ('47 HOUNDOOM', HOUN), ('48 RATICATE', RATI)]),
 ('GRUNTM GRUNTM_25', [('47 WEEZING', WEEZ), ('47 RATICATE', RATI3), ('48 MUK', MUK2), ('48 RHYDON', RHYD)]),
 ('BURGLAR DUNCAN', [('47 WEEZING', WEEZ3), ('47 WEEZING', WEEZ2), ('47 HOUNDOOM', HOUN), ('49 MAGMAR', MAGM)]),
 ('BURGLAR EDDIE', [('47 WEEZING', WEEZ), ('47 NINETALES', NINE), ('47 MAGMAR', MAGM), ('49 ARCANINE', ARCA)]),
 ('GRUNTM GRUNTM_13', [('47 RATICATE', 'Croc Fatal, Grimace, Croc De Mort, Tunnel'), ('48 RATICATE', RATI), ('49 RATICATE', RATI2), ('50 RATICATE', RATI3)]),
 ('GRUNTF GRUNTF_3', [('47 ARBOK', ARBO), ('47 MURKROW', MURK), ('48 VILEPLUME', VILE), ('48 BELLOSSOM', BELL)]),
 ('GRUNTM GRUNTM_24', [('47 WEEZING', WEEZ), ('47 MUK', MUK2), ('48 WEEZING', WEEZ2), ('48 SNEASEL', 'Feinte, Poinglace, Combo-Griffe, Vive-Attaque')]),
 ('GRUNTM GRUNTM_14', [('47 SCIZOR', SCYT), ('47 ARBOK', ARBO), ('48 RATICATE', RATI), ('48 CROBAT', GOLB)]),
 ('GRUNTM GRUNTM_15', [('47 HYPNO', HYPN), ('47 GENGAR', GENG), ('48 MUK', MUK), ('49 WEEZING', WEEZ3)]),
 ('RIVAL1 RIVAL1_4_TOTODILE', RIVAL + [('52 FERALIGATR', 'Surf, Machouille, Poinglace, Grimace')]),
 ('RIVAL1 RIVAL1_4_CHIKORITA', RIVAL + [('52 MEGANIUM', "Tranch'Herbe, Plaquage, Synthese, Vampigraine")]),
 ('RIVAL1 RIVAL1_4_CYNDAQUIL', RIVAL + [('52 TYPHLOSION', 'Lance-Flamme, Meteores, Vive-Attaque, Tunnel')]),
]
def norm(x): return ''.join(c for c in unicodedata.normalize('NFD', x.upper()) if unicodedata.category(c) != 'Mn').replace(' ', '').replace("'", '').replace('.', '').replace('-', '')
FR = {norm(v): k for k, v in MV.items()}
out, bad = ['# Sets zone 8a : Tour Radio + sous-sol + rival (générés par realiste_zone8a_sets.py)'], 0
for head, team in T:
    assert len(team) >= 4 or len(team) == 6, head  # 4 minimum (22/12)
    for m, s in team:
        lv, sp = m.split(); lvm, egg, tm = legal(sp, int(lv))
        ok = set(lvm) | set(egg) | {x for x in tm if x in TM}
        for mv in s.split(','):
            if FR[norm(mv.strip())] not in ok: bad += 1; print('ILLÉGAL', head, m, mv.strip())
    out.append(head + ' | ' + ' | '.join(f'{m}: {s}' for m, s in team))
if bad: sys.exit(f'{bad} attaque(s) illégale(s)')
open('realiste_zone8a_sets.txt', 'w', encoding='utf-8').write('\n'.join(out) + '\n')
print(len(out) - 1, 'dresseurs, toutes les attaques légales')
