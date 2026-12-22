# Génère realiste_zone5a_sets.txt (sets A/B/C validés le 21/12) à partir de realiste_zone5a.txt.
# A[dresseur] = sets par position ; BC = changements pour B et C, C = changements en plus pour C.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
A = {
 'TOBY': ['Bec Vrille, Triplattaque, Hate, Vive-Attaque', 'Cru-Aile, Vive-Attaque, Jet De Sable, Retour', 'Hypnose, Cauchemar, Choc Mental, Cru-Aile'],
 'HARRY': ['Seisme, Surf, Amnesie, Poinglace', 'Surf, Bomb-Beurk, Bouclier, Ligotage'],
 'DANA1': ['Tonnerre, Cage-Eclair, Poing De Feu, Mur Lumiere', 'Surf, Psyko, Laser Glace, Entrave'],
 'CHAD1': ['Rafale Psy, Mur Lumiere, Protection, Ball\'Ombre', 'Fatal-Foudre, Cage-Eclair, Triplattaque, Ultrason', 'Triplattaque, Soin, Adaptation2, Blizzard'],
 'VALERIE': ['Vampigraine, Poudre Dodo, Mega-Sangsue, Protection', 'Danse-Fleur, Poudre Dodo, Rayon Lune, Acide'],
 'OLIVIA': ['Surf, Soin, Voile Miroir, Picanon', 'Grobisou, Psyko, Poinglace, Cauchemar'],
 'DEREK1': ['Tonnerre, Vive-Attaque, Cage-Eclair, Reflet', 'Tonnerre, Coud\'Boue, Vive-Attaque, Cage-Eclair'],
 'RUTH': ['Tonnerre, Doux Baiser, Vive-Attaque, Reflet', 'Doux Baiser, Encore, Meteores, Rune Protect'],
 'EUGENE': ['Hypnose, Surf, Plaquage, Poinglace', 'Croc Fatal, Croc De Mort, Vive-Attaque, Tunnel', 'Ecrasement, Surf, Guillotine, Armure'],
 'NORMAN': ['Malediction, Surf, Choc Mental, Coup D\'Boule', 'Repli, Surf, Choc Mental, Malediction'],
 'JAIME': ['Hypnose, Morsure, Feinte, Ball\'Ombre', 'Onde Folie, Poursuite, Feinte, Charme'],
 'ALFRED': ['Hypnose, Cauchemar, Choc Mental, Protection', 'Deflagration, Ecrasement, Hypnose, Double Pied'],
 'HUEY1': ['Danse Pluie, Surf, Hypnose, Plaquage', 'Surf, Bomb-Beurk, Ligotage, Onde Boreale'],
 'THEO': ['Bec Vrille, Feinte, Poursuite, Tenebres', 'Bec Vrille, Triplattaque, Vive-Attaque, Coud\'Boue', 'Cru-Aile, Vive-Attaque, Jet De Sable, Retour'],
 'PRESTON': ['Lance-Flamme, Onde Folie, Rune Protect, Hypnose', 'Roue De Feu, Machouille, Plaquage, Groz\'Yeux'],
 'TERRELL': ['Laser Glace, Surf, Plaquage, Onde Folie', 'Hypnose, Surf, Cognobidon, Plaquage'],
 'CONNIE1': ['Boul\'Armure, Roulade, Surf, Damocles', 'Danseflamme, Ecrasement, Belier, Vive-Attaque'],
 'KENT': ['Ecrasement, Guillotine, Abri, Surf', 'Surf, Etincelle, Onde Folie, Cage-Eclair'],
 'DENIS': ['Bec Vrille, Triplattaque, Hate, Fleau', 'Feinte, Poursuite, Tenebres, Bec Vrille', 'Bec Vrille, Triplattaque, Vive-Attaque, Feinte'],
 'ERNEST': ['Coup-Croix, Frappe Atlas, Poing De Feu, Puissance', 'Hypnose, Surf, Plaquage, Poinglace', 'Seisme, Surf, Amnesie, Plaquage'],
}
BC = {
 'TOBY': {1: 'Vol, Vive-Attaque, Jet De Sable, Retour'},
 'OLIVIA': {0: 'Surf, Soin, Voile Miroir, Pouv.Antique'},
 'DEREK1': {1: 'Tonnerre, Coud\'Boue, Queue De Fer, Cage-Eclair'},
 'RUTH': {1: 'Doux Baiser, Encore, Vol, Rune Protect'},
 'EUGENE': {2: 'Pince-Masse, Surf, Guillotine, Armure'},
 'JAIME': {1: 'Onde Folie, Regard Noir, Feinte, Charme'},
 'THEO': {2: 'Vol, Vive-Attaque, Jet De Sable, Retour'},
 'PRESTON': {1: 'Roue De Feu, Machouille, Plaquage, Hate'},
 'CONNIE1': {1: 'Danseflamme, Ecrasement, Hate, Vive-Attaque'},
 'KENT': {0: 'Pince-Masse, Guillotine, Abri, Surf'},
 'DENIS': {2: 'Bec Vrille, Triplattaque, Vive-Attaque, Hate'},
 'ERNEST': {0: 'Coup-Croix, Frappe Atlas, Poing De Feu, Dynamopoing'},
}
C = {
 'CHAD1': {2: 'Verrouillage, Elecanon, Triplattaque, Soin'},
 'DEREK1': {0: 'Tonnerre, Coud\'Boue, Queue De Fer, Cage-Eclair', 1: 'Fatal-Foudre, Reflet, Coud\'Boue, Vive-Attaque'},
 'RUTH': {0: 'Tonnerre, Doux Baiser, Vive-Attaque, Queue De Fer'},
 'EUGENE': {0: 'Hypnose, Surf, Sacrifice, Poinglace'},
 'NORMAN': {0: 'Malediction, Surf, Choc Mental, Amnesie', 1: 'Amnesie, Surf, Choc Mental, Repli'},
 'HUEY1': {0: 'Danse Pluie, Surf, Hypnose, Sacrifice'},
 'TERRELL': {1: 'Hypnose, Cognobidon, Sacrifice, Surf'},
 'ERNEST': {1: 'Hypnose, Surf, Sacrifice, Plaquage'},
}
out = ['# Sets zone 5-7 partie 1 (générés par realiste_zone5a_sets.py)']
for l in open('realiste_zone5a.txt', encoding='utf-8'):
    if not l.strip() or l.startswith('#'): continue
    head, *teams = [x.strip() for x in l.split('|')]
    c, t = head.split()
    for k, team in zip('ABC', teams):
        sets = list(A[t])
        if k in 'BC': sets = [BC.get(t, {}).get(i, s) for i, s in enumerate(sets)]
        if k == 'C': sets = [C.get(t, {}).get(i, s) for i, s in enumerate(sets)]
        mons = [m.strip() for m in team.split(',')]
        assert len(mons) == len(sets), t
        out.append(f"{c} {t}{'' if k == 'A' else '/' + k} | " + ' | '.join(f'{m}: {s}' for m, s in zip(mons, sets)))
open('realiste_zone5a_sets.txt', 'w', encoding='utf-8').write('\n'.join(out) + '\n')
print(len(out) - 1, 'lignes')
