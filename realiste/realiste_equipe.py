# Remplace l'équipe d'un dresseur de Réaliste Crystal : python realiste_equipe.py CLASSE CONST "7 RATTATA" "5 SENTRET" ...
# (équipe sans attaques imposées : TRAINERTYPE_NORMAL, attaques apprises par niveau)
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re, sys
F = "../"
c, t, mons = sys.argv[1], sys.argv[2], sys.argv[3:]
TC = open(F + "constants/trainer_constants.asm", encoding="utf-8").read()
i = re.findall(r"const (\w+)", TC.split(f"trainerclass {c} ")[1].split("trainerclass")[0]).index(t)
classes = re.findall(r"trainerclass (\w+)", TC)
ptrs = re.findall(r"dw (\w+)", open(F + "data/trainers/party_pointers.asm", encoding="utf-8").read())
g = ptrs[classes.index(c) - 1] + ":"  # classes[0] = TRAINER_NONE
p = F + "data/trainers/parties.asm"
s = open(p, encoding="utf-8").read()
a = s.index("\n" + g + "\n")
starts = [m.start() for m in re.finditer(r'(?m)^\tdb "', s[a:])]
st = a + starts[i]
end = s.index("\tdb -1 ; end", st)
head = s[st:s.index("\n", st) + 1]
head = re.sub(r"TRAINERTYPE_\w+", "TRAINERTYPE_NORMAL", head)
body = "".join(f"\tdb {int(m.split()[0]):2d}, {m.split()[1]} ; Réaliste (Valentin)\n" for m in mons)
s = s[:st] + head + body + s[end:]
open(p, "w", encoding="utf-8", newline="").write(s)
print(head.strip(), "->", ", ".join(mons))
