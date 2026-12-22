# Génère realiste_zone5e.txt (Planque Rocket ; validé le 21/12) : B = A+4, C = A+8 (+ évolutions en C).
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
A = [
 ('GRUNTM GRUNTM_20', '39 HYPNO, 40 GLIGAR'), ('GRUNTM GRUNTM_21', '39 GOLBAT, 39 MUK, 40 RATICATE'),
 ('SCIENTIST JED', '39 MAGNETON, 39 PORYGON, 40 ELECTRODE'), ('GRUNTM GRUNTM_16', '39 RATICATE, 39 RATICATE, 39 RATICATE, 39 RATICATE'),
 ('GRUNTM GRUNTM_17', '40 GOLBAT'), ('GRUNTM GRUNTM_18', '39 RATICATE, 39 MUK, 39 GOLBAT'),
 ('GRUNTM GRUNTM_19', '39 WEEZING, 40 BEEDRILL'), ('GRUNTF GRUNTF_5', '39 ARBOK, 40 SNEASEL'),
 ('GRUNTM GRUNTM_28', '39 JYNX, 39 MAGMAR, 39 ELECTABUZZ'), ('SCIENTIST ROSS', '39 WEEZING, 40 RAICHU'),
 ('SCIENTIST MITCH', '40 DITTO, 40 MR__MIME'),
]
EVO_C = {'GOLBAT': 'CROBAT', 'PORYGON': 'PORYGON2'}
def up(team, n, evo={}):
    return ', '.join(f'{int(l) + n} {evo.get(s, s)}' for l, s in (m.split() for m in team.split(', ')))
with open('realiste_zone5e.txt', 'w', encoding='utf-8') as f:
    f.write('# Zone 5-7, partie 2 : Planque Rocket (validée le 21/12). Format : CLASSE CONST | A | B | C\n')
    for h, t in A: f.write(f'{h} | {t} | {up(t, 4)} | {up(t, 8, EVO_C)}\n')
