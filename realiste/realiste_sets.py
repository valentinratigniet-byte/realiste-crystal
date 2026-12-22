# Attaques qu'un Pokémon peut légalement connaître à un niveau donné dans Réaliste Crystal :
# par niveau (lui et ses pré-évolutions), œuf (forme de base), CT/CS/tuteur.
# python realiste_sets.py "16 PIDGEY" "13 NATU" ...
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re, sys
F = "../"
def consts(p, start):
    out, on = [], False
    for l in open(F + p, encoding="utf-8"):
        m = re.match(r"\tconst (\w+)", l)
        if m and m[1] == start: on = True
        if on and m: out.append(m[1])
    return out
SPC = consts("constants/pokemon_constants.asm", "BULBASAUR")[:251]
MVC = consts("constants/move_constants.asm", "POUND")[:251]
MV = dict(zip(MVC, [n.title() for n in re.findall(r'li "([^"]+)"', open(F + "data/moves/names.asm", encoding="utf-8").read())]))
SPN = dict(zip(SPC, [n.title() for n in re.findall(r'dname "([^"]+)"', open(F + "data/pokemon/names.asm", encoding="utf-8").read())]))
EA = open(F + "data/pokemon/evos_attacks.asm", encoding="utf-8").read()
ptr = re.findall(r"dw (\w+)EvosAttacks", open(F + "data/pokemon/evos_attacks_pointers.asm", encoding="utf-8").read())
LAB = dict(zip(SPC, ptr))
EVO, LVL = {}, {}
for c in SPC:
    b = re.search(rf"(?ms)^{LAB[c]}EvosAttacks:\n(.*?)\tdb 0 ; no more evolutions\n(.*?)\tdb 0 ; no more level-up moves", EA)
    for m in re.finditer(r"EVOLVE_\w+, [^,\n]+(?:, \w+)?, (\w+)$", b[1], re.M):
        EVO[m[1]] = c
    LVL[c] = [(int(a), x) for a, x in re.findall(r"\tdb +(\d+), (\w+)", b[2])]
EG = open(F + "data/pokemon/egg_moves.asm", encoding="utf-8").read()
def chain(c):
    out = [c]
    while out[-1] in EVO: out.append(EVO[out[-1]])
    return out
def legal(c, lv):
    lvl, egg, tm = [], [], []
    for x in chain(c):
        lvl += [m for l, m in LVL[x] if l <= lv]
    base = chain(c)[-1]
    lab = LAB[base]
    m = re.search(rf"(?ms)^{lab}EggMoves:\n(.*?)\tdb -1", EG)
    if m: egg = re.findall(r"db (\w+)", m[1])
    bs = open(F + f"data/pokemon/base_stats/{c.lower()}.asm", encoding="utf-8").read()
    m = re.search(r"tmhm (.*)", bs)
    tm = [t.strip() for t in m[1].split(",")] if m else []
    return list(dict.fromkeys(lvl)), egg, tm
if __name__ == "__main__":
    for a in sys.argv[1:]:
        lv, c = a.split(); lv = int(lv)
        l, e, t = legal(c, lv)
        print(f"{SPN[c]} {lv}\n  niveau : {', '.join(MV[x] for x in l)}\n  oeuf : {', '.join(MV[x] for x in e) or '-'}\n  CT/CS : {', '.join(MV[x] for x in t)}")
