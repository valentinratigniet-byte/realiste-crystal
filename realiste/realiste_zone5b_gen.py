# Génère realiste_zone5b.txt (Routes 40-41, Irisia, Chuck ; validé le 21/12) : B = A+4, C = A+8 (+ évolutions en C).
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
A = [
 ('SWIMMERF ELAINE', '38 STARMIE'), ('SWIMMERF PAULA', '37 STARMIE, 37 CLOYSTER'),
 ('SWIMMERM SIMON', '37 TENTACRUEL, 37 QWILFISH'), ('SWIMMERM RANDALL', '37 CLOYSTER, 38 BLASTOISE'),
 ('SWIMMERF KAYLEE', '37 SEAKING, 37 LANTURN, 37 QUAGSIRE'), ('SWIMMERF SUSIE', '37 GOLDUCK, 37 SEAKING'),
 ('SWIMMERF DENISE', '38 DEWGONG'), ('SWIMMERF KARA', '37 SEADRA, 37 STARMIE'), ('SWIMMERF WENDY', '37 SEADRA, 37 SEADRA'),
 ('SWIMMERM CHARLIE', '37 CLOYSTER, 37 TENTACRUEL'), ('SWIMMERM GEORGE', '36 TENTACRUEL, 36 TENTACRUEL, 37 STARMIE, 37 OCTILLERY'),
 ('SWIMMERM BERKE', '37 LANTURN, 38 QWILFISH'), ('SWIMMERM KIRK', '37 GYARADOS, 37 GYARADOS'), ('SWIMMERM MATHEW', '37 QWILFISH, 37 KINGLER'),
 ('MYSTICALMAN EUSINE', '38 HYPNO, 38 GENGAR, 39 ELECTRODE'),
 ('BLACKBELT_T YOSHI', '37 HITMONTOP, 38 HITMONLEE'), ('BLACKBELT_T LAO', '37 MACHOKE, 38 HITMONCHAN'),
 ('BLACKBELT_T NOB', '37 MACHOKE, 38 MACHAMP'), ('BLACKBELT_T LUNG', '37 POLIWRATH, 38 PRIMEAPE'),
 ('CHUCK CHUCK1', '41 PRIMEAPE, 41 HITMONLEE, 41 HITMONCHAN, 41 HITMONTOP, 42 HERACROSS, 43 POLIWRATH'),
]
EVO_C = {'SEADRA': 'KINGDRA'}
def up(team, n, evo={}):
    return ', '.join(f'{int(l) + n} {evo.get(s, s)}' for l, s in (m.split() for m in team.split(', ')))
with open('realiste_zone5b.txt', 'w', encoding='utf-8') as f:
    f.write('# Zone 5-7, partie 2 : Routes 40-41, Irisia, Chuck (validée le 21/12). Format : CLASSE CONST | A | B | C\n')
    for h, t in A: f.write(f'{h} | {t} | {up(t, 4)} | {up(t, 8, EVO_C)}\n')
