# Génère realiste_zone5f.txt (Acajou (arène) et Route 44 ; validé le 21/12) : B = A+4, C = A+8 (+ évolutions en C).
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
A = [
 ('SKIER ROXANNE', '39 JYNX, 40 SNEASEL'), ('SKIER CLARISSA', '39 DEWGONG, 40 DELIBIRD'),
 ('BOARDER RONALD', '39 DEWGONG, 40 PILOSWINE'), ('BOARDER BRAD', '39 PILOSWINE, 40 SNEASEL'),
 ('BOARDER DOUGLAS', '39 CLOYSTER, 40 LAPRAS'),
 ('BIRD_KEEPER VANCE1', '39 PIDGEOT, 39 MURKROW, 40 XATU'), ('PSYCHIC_T PHIL', '39 XATU, 39 KADABRA, 40 GIRAFARIG'),
 ('FISHER WILTON1', '39 QWILFISH, 39 OCTILLERY, 40 SEAKING'), ('FISHER EDGAR', '39 OCTILLERY, 40 GYARADOS'),
 ('COOLTRAINERF CYBIL', '40 BUTTERFREE, 40 BELLOSSOM, 40 QUAGSIRE'), ('POKEMANIAC ZACH', '39 RHYDON, 40 HERACROSS'),
 ('COOLTRAINERM ALLEN', '40 CHARIZARD, 40 ELECTABUZZ'),
]
EVO_C = {'KADABRA': 'ALAKAZAM'}
def up(team, n, evo={}):
    return ', '.join(f'{int(l) + n} {evo.get(s, s)}' for l, s in (m.split() for m in team.split(', ')))
with open('realiste_zone5f.txt', 'w', encoding='utf-8') as f:
    f.write('# Zone 5-7, partie 2 : Acajou (arène) et Route 44 (validée le 21/12). Format : CLASSE CONST | A | B | C\n')
    for h, t in A: f.write(f'{h} | {t} | {up(t, 4)} | {up(t, 8, EVO_C)}\n')
