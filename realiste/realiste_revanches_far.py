# Range les revanches après Red (realiste_revanches_champions_sets.txt : 16 champions, Peter, Conseil, Red n°2) dans la banque RealisteParties
# (data/trainers/realiste_parties.asm, table RealisteFarParties) ; parties.asm ne garde que le nom (lu par
# Battle_GetTrainerName). Rejouable : à relancer après realiste_revanches_champions_sets.py.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re, unicodedata
from realiste_sets import MV
R = '../'
def norm(x): return ''.join(c for c in unicodedata.normalize('NFD', x.upper()) if unicodedata.category(c) != 'Mn').replace(' ', '').replace("'", '').replace('.', '').replace('-', '')
FR = {norm(v): k for k, v in MV.items()}
GROUP = {'FALKNER': 'Falkner', 'BUGSY': 'Bugsy', 'WHITNEY': 'Whitney', 'MORTY': 'Morty', 'CHUCK': 'Chuck', 'JASMINE': 'Jasmine', 'PRYCE': 'Pryce',
         'CLAIR': 'Clair', 'BROCK': 'Brock', 'MISTY': 'Misty', 'LT_SURGE': 'LtSurge', 'ERIKA': 'Erika', 'JANINE': 'Janine', 'SABRINA': 'Sabrina',
         'BLAINE': 'Blaine', 'BLUE': 'Blue', 'CHAMPION': 'Champion'}
blocks, table = [], []
P = open(R + 'data/trainers/parties.asm', encoding='utf-8').read()
for l in open('realiste_revanches_champions_sets.txt', encoding='utf-8'):
    if l.startswith('#'): continue
    head, *mons = [x.strip() for x in l.split('|')]; cls, const = head.split()
    lab = f'RealisteParty_{cls}_{const}'
    rows = []
    for m in mons:
        lv_sp, mv = m.split(':'); lv, sp = lv_sp.split()
        rows.append(f'\tdb {lv}, {sp + ",":11s} ' + ', '.join(FR[norm(x)] for x in mv.split(',')))
    blocks.append(f'{lab}: ; {cls} {const} (revanche après Red)\n\tdb TRAINERTYPE_MOVES\n' + '\n'.join(rows) + '\n\tdb -1 ; end\n')
    table.append(f'\tdb {cls}, {const}\n\tdw {lab}\n')
    # parties.asm : bloc n°2 de la classe réduit au nom
    tag = 'LANCE' if cls == 'CHAMPION' else cls
    m = re.search(rf'(\t; {tag} \(2\) ; Réaliste : revanche après Red\n\tdb "([^"]+)", )TRAINERTYPE_\w+[^\n]*\n(?:\tdb (?!-1)[^\n]*\n)*\tdb -1 ; end\n', P)
    assert m, cls
    P = P[:m.start()] + f'{m[1]}TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)\n\tdb -1 ; end\n' + P[m.end():]
open(R + 'data/trainers/parties.asm', 'w', encoding='utf-8', newline='').write(P)
p = R + 'data/trainers/realiste_parties.asm'; s = open(p, encoding='utf-8').read()
M1, M2 = '; --- Réaliste : revanches après Red (realiste_revanches_far.py) ---\n', '; --- fin des revanches après Red ---\n'
if M1 in s: s = s[:s.index(M1)] + s[s.index(M2) + len(M2):]
s = s.rstrip('\n') + '\n\n' + M1 + 'RealisteFarParties::\n; db classe, ID ; dw équipe (sans nom), copiée dans sRealisteParty par RealisteTrainerVariant\n' + ''.join(table) + '\tdb -1\n\n' + '\n'.join(blocks) + M2
open(p, 'w', encoding='utf-8', newline='').write(s)
print(len(table), 'revanches rangées')
