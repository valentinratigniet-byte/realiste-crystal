# Équipes B et C (zones 5-7) : python realiste_variantes.py CLASSE CONST "B: 41 DODRIO, 41 PIDGEOT" "C: 45 DODRIO, 45 PIDGEOT"
# Écrit (ou remplace) les équipes B et C dans data/trainers/realiste_parties.asm (banque à part, sans nom)
# et inscrit le dresseur dans data/trainers/realiste_variants.asm (lu par RealisteTrainerVariant).
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re, sys
F = "../"
c, t = sys.argv[1], sys.argv[2]
teams = {a.split(':')[0].strip(): [m.split() for m in a.split(':')[1].split(',')] for a in sys.argv[3:]}
assert set(teams) == {'B', 'C'}
assert f"\tconst {t}" in open(F + "constants/trainer_constants.asm", encoding="utf-8").read(), t
P = F + "data/trainers/realiste_parties.asm"; s = open(P, encoding="utf-8").read()
for k in 'BC':
    lab = f"RealisteParty_{c}_{t}_{k}:"
    block = f"{lab} ; {c} {t} ({k})\n\tdb TRAINERTYPE_NORMAL\n" + ''.join(f'\tdb {int(lv):2d}, {sp}\n' for lv, sp in teams[k]) + '\tdb -1 ; end\n'
    if lab in s:
        a = s.index(lab); e = s.index("\tdb -1 ; end\n", a) + len("\tdb -1 ; end\n"); s = s[:a] + block + s[e:]
    else:
        s = s.rstrip("\n") + "\n\n" + block
open(P, "w", encoding="utf-8", newline="").write(s)
V = F + "data/trainers/realiste_variants.asm"; v = open(V, encoding="utf-8").read()
if f"\tdb {c}, {t}\n" not in v:
    v = v.replace("\tdb -1\n", f"\tdb {c}, {t}\n\tdw RealisteParty_{c}_{t}_B, RealisteParty_{c}_{t}_C\n\tdb -1\n")
    open(V, "w", encoding="utf-8", newline="").write(v)
print(c, t, "B/C écrites")
