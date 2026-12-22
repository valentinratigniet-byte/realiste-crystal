# Zone 8b-d (Hugh, arène d'Ébènelle + Sandra, Antre du Dragon, Route 45 ; équipes validées le 22/12) :
# génère realiste_zone8b_sets.txt et vérifie la légalité. Limite 53 ; 4 Pokémon minimum, stade final.
# CT : celles de la Tour Radio + Zénith, Cascade, Repos, Blabla Dodo ; Dracosouffle seulement pour Sandra (sa CT).
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import sys, unicodedata
from realiste_sets import legal, MV
TM_A = {'MUD_SLAP','NIGHTMARE','FLASH','ROAR','SWIFT','FURY_CUTTER','HEADBUTT','CUT','SWEET_SCENT','ROLLOUT','DIG','ATTRACT','RETURN','FRUSTRATION','FIRE_PUNCH','ICE_PUNCH','THUNDERPUNCH','THUNDER','BLIZZARD','FIRE_BLAST','ROCK_SMASH','ENDURE','SURF','SHADOW_BALL','STRENGTH','SWAGGER','SNORE','DETECT','HIDDEN_POWER','DEFENSE_CURL','SLUDGE_BOMB','THIEF','WHIRLPOOL'}
TM = TM_A | {'DYNAMICPUNCH','IRON_TAIL','ICY_WIND','FLY','SUNNY_DAY','WATERFALL','REST','SLEEP_TALK'}
DRAG1 = 'Cage-Eclair, Surf, Souplesse, Ouragan'; DRAG2 = 'Fatal-Foudre, Blizzard, Souplesse, Rune Protect'; DRAG3 = 'Deflagration, Surf, Hate, Ouragan'
GYA1 = 'Cascade, Morsure, Ouragan, Fatal-Foudre'; GYA2 = 'Hydrocanon, Danse Pluie, Morsure, Blizzard'
KIN1 = 'Surf, Ouragan, Brouillard, Hate'; KIN2 = 'Hydrocanon, Ouragan, Blizzard, Hate'
AERO = 'Cru-Aile, Pouv.Antique, Morsure, Deflagration'
CHAR = 'Lance-Flamme, Cru-Aile, Tranche, Draco-Rage'
AMPH = 'Fatal-Foudre, Poing De Feu, Cage-Eclair, Mur Lumiere'
LAP1 = 'Laser Glace, Surf, Onde Folie, Plaquage'; LAP2 = 'Laser Glace, Surf, Fatal-Foudre, Berceuse'
STAR = 'Surf, Fatal-Foudre, Blizzard, Soin'
LANT = 'Surf, Fatal-Foudre, Onde Folie, Ultrason'
DONP = "Seisme, Tour Rapide, Damocles, Roulade"; GOLE = "Seisme, Eboulement, Explosion, Boul'Armure"
STEE = 'Machouille, Queue De Fer, Tunnel, Tempetesable'; SAND = 'Tranche, Tunnel, Griffe Acier, Dard-Venin'
MACH = 'Coup-Croix, Frappe Atlas, Poinglace, Tunnel'; PRIM = 'Coup-Croix, Mania, Eboulement, Poinglace'
MAGM = 'Lance-Flamme, Poing-Eclair, Coup-Croix, Onde Folie'
T = [
 ('SUPER_NERD HUGH', [('51 LANTURN', LANT), ('51 CLOYSTER', 'Picanon, Laser Glace, Abri, Picots'), ('51 OCTILLERY', 'Octazooka, Rafale Psy, Laser Glace, Ultrason'), ('52 KINGDRA', 'Surf, Cascade, Ouragan, Brouillard')]),
 ('COOLTRAINERM PAUL', [('50 DRAGONAIR', DRAG1), ('50 GYARADOS', GYA1), ('50 KINGDRA', KIN1), ('51 DRAGONAIR', DRAG2)]),
 ('COOLTRAINERM MIKE', [('51 DRAGONAIR', DRAG3), ('51 CHARIZARD', CHAR), ('51 AERODACTYL', AERO), ('52 DRAGONAIR', DRAG1)]),
 ('COOLTRAINERF LOLA', [('50 KINGDRA', KIN2), ('50 AMPHAROS', AMPH), ('51 DRAGONAIR', DRAG2), ('52 AERODACTYL', AERO)]),
 ('COOLTRAINERM CODY', [('51 KINGDRA', KIN1), ('51 KINGDRA', KIN2), ('51 LAPRAS', LAP1), ('52 GYARADOS', GYA2)]),
 ('COOLTRAINERF FRAN', [('51 KINGDRA', KIN2), ('51 CHARIZARD', CHAR), ('52 DRAGONAIR', DRAG3), ('53 GYARADOS', GYA1)]),
 ('CLAIR CLAIR1', [('53 DRAGONAIR', 'Cage-Eclair, Surf, Souplesse, Dracosouffle'), ('54 GYARADOS', 'Cascade, Morsure, Fatal-Foudre, Dracosouffle'),
                   ('54 AERODACTYL', 'Cru-Aile, Pouv.Antique, Deflagration, Hate'), ('55 KINGDRA', 'Hydrocanon, Dracosouffle, Blizzard, Hate'),
                   ('55 DRAGONITE', 'Colere, Fatal-Foudre, Deflagration, Cage-Eclair'), ('56 KINGDRA', 'Surf, Dracosouffle, Vent Glace, Repos')]),
 ('COOLTRAINERM DARIN', [('51 DRAGONAIR', 'Ligotage, Surf, Draco-Rage, Souplesse'), ('51 AERODACTYL', AERO), ('52 KINGDRA', KIN1), ('52 GYARADOS', GYA1)]),
 ('COOLTRAINERF CARA', [('50 KINGDRA', KIN1), ('50 LANTURN', LANT), ('50 STARMIE', STAR), ('51 KINGDRA', KIN2)]),
 ('TWINS LEAANDPIA1', [('50 DRAGONAIR', 'Cage-Eclair, Ouragan, Deflagration, Souplesse'), ('50 DRAGONAIR', 'Cage-Eclair, Ouragan, Blizzard, Souplesse'), ('51 LAPRAS', LAP1), ('51 LAPRAS', LAP2)]),
 ('BLACKBELT_T KENJI3', [('51 HITMONTOP', 'Triple Pied, Mach Punch, Detection, Vive-Attaque'), ('51 PRIMEAPE', PRIM), ('51 HITMONLEE', 'Pied Voltige, Ultimawashi, Mach Punch, Lire-Esprit'), ('52 MACHAMP', 'Coup-Croix, Poing De Feu, Poing-Eclair, Tunnel')]),
 ('HIKER ERIK', [('50 MACHAMP', MACH), ('50 DONPHAN', DONP), ('51 GOLEM', GOLE), ('51 STEELIX', STEE)]),
 ('HIKER MICHAEL', [('50 SANDSLASH', SAND), ('51 RHYDON', 'Ecrasement, Eboulement, Tunnel, Grimace'), ('51 MAROWAK', 'Osmerang, Eboulement, Danse-Lames, Mania'), ('52 GOLEM', 'Seisme, Eboulement, Explosion, Poing De Feu')]),
 ('HIKER PARRY3', [('51 PILOSWINE', 'Blizzard, Belier, Eboulement, Brume'), ('51 DONPHAN', DONP), ('51 GOLEM', GOLE), ('52 STEELIX', STEE)]),
 ('HIKER TIMOTHY', [('50 DUGTRIO', 'Seisme, Tranche, Triplattaque, Jet De Sable'), ('50 DONPHAN', DONP), ('50 SANDSLASH', SAND), ('51 DUGTRIO', 'Ampleur, Tranche, Feinte, Bomb-Beurk')]),
 ('COOLTRAINERM RYAN', [('50 PIDGEOT', 'Cru-Aile, Vive-Attaque, Jet De Sable, Hate'), ('51 ELECTABUZZ', 'Fatal-Foudre, Coup-Croix, Poinglace, Poing De Feu'), ('51 MAGMAR', MAGM), ("52 HERACROSS", "Koud'Korne, Contre, Riposte, Tenacite")]),
 ('COOLTRAINERF KELLY', [('50 AZUMARILL', 'Surf, Damocles, Poinglace, Danse Pluie'), ('51 BLASTOISE', 'Surf, Morsure, Poinglace, Abri'), ('51 LAPRAS', LAP2), ('52 STARMIE', STAR)]),
 ('CAMPER QUENTIN', [('51 FEAROW', 'Bec Vrille, Furie, Vive-Attaque, Hate'), ('51 PRIMEAPE', 'Coup-Croix, Mania, Frappe Atlas, Grincement'), ('51 KANGASKHAN', 'Uppercut, Morsure, Poing-Eclair, Poinglace'), ('52 TAUROS', 'Mania, Poursuite, Fatal-Foudre, Deflagration')]),
]
def norm(x): return ''.join(c for c in unicodedata.normalize('NFD', x.upper()) if unicodedata.category(c) != 'Mn').replace(' ', '').replace("'", '').replace('.', '').replace('-', '')
FR = {norm(v): k for k, v in MV.items()}
out, bad = ['# Sets zone 8b-d : Hugh, Ébènelle + Sandra, Antre du Dragon, Route 45 (générés par realiste_zone8b_sets.py)'], 0
for head, team in T:
    assert len(team) >= 4, head
    if head.startswith('CLAIR'): assert len(team) == 6
    for m, s in team:
        lv, sp = m.split(); lvm, egg, tm = legal(sp, int(lv))
        ok = set(lvm) | set(egg) | {x for x in tm if x in TM or (head.startswith('CLAIR') and x == 'DRAGONBREATH')}
        for mv in s.split(','):
            if FR[norm(mv.strip())] not in ok: bad += 1; print('ILLÉGAL', head, m, mv.strip())
    out.append(head + ' | ' + ' | '.join(f'{m}: {s}' for m, s in team))
if bad: sys.exit(f'{bad} attaque(s) illégale(s)')
open('realiste_zone8b_sets.txt', 'w', encoding='utf-8').write('\n'.join(out) + '\n')
print(len(out) - 1, 'dresseurs, toutes les attaques légales')
