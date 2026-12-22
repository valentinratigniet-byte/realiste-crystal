# Écrit des équipes avec attaques (TRAINERTYPE_MOVES) dans Réaliste Crystal.
# Entrée : fichier texte, une ligne par dresseur :  CLASSE CONST | NIV ESPECE: Attaque, Attaque... | NIV ESPECE: ...
# Équipes B/C (zones 5-7) : CONST/B ou CONST/C, écrites dans realiste_parties.asm (voir realiste_variantes.py).
# Les attaques sont en français (noms du jeu, accents et casse ignorés).
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re, sys, unicodedata
sys.path.insert(0, ".")
from realiste_sets import F, MV, SPC
def norm(x): return "".join(c for c in unicodedata.normalize("NFD", x.upper()) if unicodedata.category(c) != "Mn").replace(" ", "").replace("'", "").replace(".", "").replace("-", "")
FR = {norm(v): k for k, v in MV.items()}
TC = open(F + "constants/trainer_constants.asm", encoding="utf-8").read()
classes = re.findall(r"trainerclass (\w+)", TC)
ptrs = re.findall(r"dw (\w+)", open(F + "data/trainers/party_pointers.asm", encoding="utf-8").read())
p = F + "data/trainers/parties.asm"
s = open(p, encoding="utf-8").read()
for line in open(sys.argv[1], encoding="utf-8"):
    if not line.strip() or line.startswith("#"): continue
    parts = [x.strip() for x in line.split("|")]
    c, t = parts[0].split()
    t, _, var = t.partition("/")
    if var:  # équipe B/C : bloc RealisteParty_CLASSE_CONST_B/C de realiste_parties.asm (realiste_variantes.py)
        q = F + "data/trainers/realiste_parties.asm"; r = open(q, encoding="utf-8").read()
        st = r.index("\n", r.index(f"RealisteParty_{c}_{t}_{var}:")) + 1
        end = r.index("\tdb -1 ; end", st)
        body = "\tdb TRAINERTYPE_MOVES\n"
        for mon in parts[1:]:
            lv, sp = mon.split(":")[0].split(); assert sp in SPC, sp
            ms = [FR[norm(m)] for m in mon.split(":")[1].split(",") if m.strip()]; assert 1 <= len(ms) <= 4, mon
            body += f"\tdb {int(lv):2d}, {sp + ',':11s} {', '.join(ms + ['NO_MOVE'] * (4 - len(ms)))} ; Réaliste (Valentin)\n"
        open(q, "w", encoding="utf-8", newline="").write(r[:st] + body + r[end:])
        print(c, t, var, "ok"); continue
    i = re.findall(r"const (\w+)", TC.split(f"trainerclass {c} ")[1].split("trainerclass")[0]).index(t)
    a = s.index("\n" + ptrs[classes.index(c) - 1] + ":\n")
    st = a + [m.start() for m in re.finditer(r'(?m)^\tdb "', s[a:])][i]
    end = s.index("\tdb -1 ; end", st)
    head = re.sub(r"TRAINERTYPE_\w+", "TRAINERTYPE_MOVES", s[st:s.index("\n", st) + 1])
    body = ""
    for mon in parts[1:]:
        lvsp, mvs = mon.split(":")
        lv, sp = lvsp.split()
        assert sp in SPC, sp
        ms = [FR[norm(m)] for m in mvs.split(",") if m.strip()]
        assert 1 <= len(ms) <= 4, mon
        ms += ["NO_MOVE"] * (4 - len(ms))
        body += f"\tdb {int(lv):2d}, {sp + ',':11s} {', '.join(ms)} ; Réaliste (Valentin)\n"
    s = s[:st] + head + body + s[end:]
    print(head.strip().split(",")[0], "ok")
open(p, "w", encoding="utf-8", newline="").write(s)
