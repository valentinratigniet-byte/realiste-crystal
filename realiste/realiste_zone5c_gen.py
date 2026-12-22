# Génère realiste_zone5c.txt (Route 42 et Mont Creuset ; validé le 21/12) : B = A+4, C = A+8 (+ évolutions en C).
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
A = [
 ('FISHER TULLY1', '37 SEAKING, 37 QWILFISH, 38 LANTURN'), ('POKEMANIAC SHANE', '37 NIDOQUEEN, 38 KANGASKHAN'),
 ('HIKER BENJAMIN', '37 GRAVELER, 37 DUGTRIO, 38 RHYDON'), ('POKEMANIAC MILLER', '37 NIDOKING, 37 LICKITUNG, 37 RHYDON'),
 ('SUPER_NERD MARKUS', '37 SLOWBRO, 37 MUK, 38 WEEZING'), ('BLACKBELT_T KIYO', '37 PRIMEAPE, 38 HITMONLEE, 38 HITMONCHAN'),
]
EVO_C = {'GRAVELER': 'GOLEM'}
def up(team, n, evo={}):
    return ', '.join(f'{int(l) + n} {evo.get(s, s)}' for l, s in (m.split() for m in team.split(', ')))
with open('realiste_zone5c.txt', 'w', encoding='utf-8') as f:
    f.write('# Zone 5-7, partie 2 : Route 42 et Mont Creuset (validée le 21/12). Format : CLASSE CONST | A | B | C\n')
    for h, t in A: f.write(f'{h} | {t} | {up(t, 4)} | {up(t, 8, EVO_C)}\n')
