# Génère realiste_zone5d.txt (Route 43 et Lac Colère ; validé le 21/12) : B = A+4, C = A+8 (+ évolutions en C).
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
A = [
 ('CAMPER SPENCER', '37 SANDSLASH, 38 GOLBAT'), ('POKEMANIAC BEN', '37 SLOWBRO, 38 RHYDON'),
 ('POKEMANIAC BRENT1', '37 LICKITUNG, 38 KANGASKHAN'), ('POKEMANIAC RON', '37 NIDOKING, 37 NIDOQUEEN'),
 ('FISHER MARVIN', '37 GYARADOS, 38 GYARADOS'), ('PICNICKER TIFFANY3', '37 CLEFABLE, 37 WIGGLYTUFF'),
 ('FISHER ANDRE', '37 SEADRA, 38 GYARADOS'), ('FISHER RAYMOND', '37 SEAKING, 38 VAPOREON'),
 ('COOLTRAINERM AARON', '38 VENUSAUR, 38 CHARIZARD, 38 BLASTOISE'), ('COOLTRAINERF LOIS', '38 SKIPLOOM, 38 NINETALES, 38 ESPEON'),
]
EVO_C = {'GOLBAT': 'CROBAT', 'SEADRA': 'KINGDRA'}
def up(team, n, evo={}):
    return ', '.join(f'{int(l) + n} {evo.get(s, s)}' for l, s in (m.split() for m in team.split(', ')))
with open('realiste_zone5d.txt', 'w', encoding='utf-8') as f:
    f.write('# Zone 5-7, partie 2 : Route 43 et Lac Colère (validée le 21/12). Format : CLASSE CONST | A | B | C\n')
    for h, t in A: f.write(f'{h} | {t} | {up(t, 4)} | {up(t, 8, EVO_C)}\n')
