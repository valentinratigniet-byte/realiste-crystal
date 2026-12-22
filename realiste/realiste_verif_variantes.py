# Vérifie dans la ROM compilée que chaque dresseur A/B/C pointe vers des équipes B (A+4 niveaux) et C (A+8), même espèces sauf évolutions.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re
F = '../'
rom = open(F + 'pokecrystal.gbc', 'rb').read(); sym = {}
for l in open(F + 'pokecrystal.sym'):
    m = re.match(r'([0-9a-f]+):([0-9a-f]+) (\S+)', l)
    if m: sym[m[3]] = (int(m[1], 16), int(m[2], 16))
def off(bank, a): return bank * 0x4000 + a - 0x4000
tb = sym['TrainerGroups'][0]; tg = off(*sym['TrainerGroups']); pb = sym['RealisteParties'][0]
def mons(a):
    ty = rom[a]; a += 1; out = []
    while rom[a] != 0xFF: out.append((rom[a], rom[a + 1])); a += 2 + (1 if ty & 2 else 0) + (4 if ty & 1 else 0)
    return ty, out
def party_a(cls, tid):
    p = rom[tg + 2 * (cls - 1)] | rom[tg + 2 * (cls - 1) + 1] << 8; a = off(tb, p)
    for _ in range(tid - 1):
        while rom[a] != 0xFF: a += 1
        a += 1
    while rom[a] != 0x50: a += 1
    return mons(a + 1)
# B peut avoir l'évolution du Pokémon de A (règle d'évolution du 22/12, realiste_evolutions.py)
import sys; sys.path.insert(0, '.')
from realiste_sets import SPC, EVO
def same_or_evo(a, b):
    x = SPC[b - 1]
    while x != SPC[a - 1] and x in EVO: x = EVO[x]
    return x == SPC[a - 1]
# Admins Rocket : trois équipes distinctes (seulement le nombre de Pokémon vérifié)
DISTINCT = {'EXECUTIVEM', 'EXECUTIVEF', 'PRYCE'}  # Frédo : +2 niveaux de A à B (limites 42/44)
names = re.findall(r'\tdb (\w+)(?: \| \w+)?, (\w+)', open(F + 'data/trainers/realiste_variants.asm', encoding='utf-8').read())
a = off(*sym['RealisteVariants']); n = bad = 0
while rom[a] != 0xFF:
    c, i = rom[a] & 0x7F, rom[a + 1]; dB, dC = (6, 11) if rom[a] & 0x80 else (4, 8)  # Route 27 : selon le total des badges
    pB = rom[a + 2] | rom[a + 3] << 8; pC = rom[a + 4] | rom[a + 5] << 8; a += 6; n += 1
    A, B, C = party_a(c, i), mons(off(pb, pB)), mons(off(pb, pC))
    if names[n - 1][0] in DISTINCT: pass
    elif not ([l + dB for l, _ in A[1]] == [l for l, _ in B[1]] and [l + dC for l, _ in A[1]] == [l for l, _ in C[1]]
            and all(same_or_evo(x, y) for (_, x), (_, y) in zip(A[1], B[1])) and A[0] == B[0] == C[0]):
        bad += 1; print('PB', c, i, A, B, C)
    if max(len(B[1]), len(C[1])) > 6: bad += 1
print(n, 'dresseurs vérifiés,', bad, 'problème(s)'); sys.exit(1 if bad else 0)
