import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
# Réaliste Crystal : famille de chaque espèce (forme de base, bébés compris) pour la clause des doublons du Nuzlocke.
# Écrit ../data/pokemon/realiste_families.asm (RealisteFamilies : 1 octet par espèce = espèce de base de sa famille).
import re
R = '../'
SP = re.findall(r'\tconst (\w+)', open(R + 'constants/pokemon_constants.asm', encoding='utf-8').read().split('NUM_POKEMON')[0])
EV = open(R + 'data/pokemon/evos_attacks.asm', encoding='utf-8').read()
FIX = {n.replace('_', ''): n for n in SP}
pre = {}
for name, body in re.findall(r'\n(\w+)EvosAttacks:\n(.*?)\tdb 0 ; no more evolutions', EV, re.S):
    for to in re.findall(r'db EVOLVE_\w+, [^,\n]+, (?:[^,\n]+, )?(\w+)\n', body):
        pre[to] = FIX.get(name.upper(), name.upper())
def root(sp):
    while sp in pre: sp = pre[sp]
    return sp
assert root('PIKACHU') == 'PICHU' and root('HITMONTOP') == 'TYROGUE' and root('ESPEON') == 'EEVEE' and root('STEELIX') == 'ONIX'
out = ''.join(f'\tdb {root(sp):10s} ; {sp}\n' for sp in SP)
open(R + 'data/pokemon/realiste_families.asm', 'w', encoding='utf-8', newline='').write(
    '; Réaliste Crystal : forme de base de la famille de chaque espèce (écrit par realiste/realiste_familles.py)\nRealisteFamilies:\n' + out)
print(len(SP), 'espèces')
