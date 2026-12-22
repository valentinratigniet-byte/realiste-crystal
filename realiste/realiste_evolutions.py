# Réaliste Crystal (22/12) : un Pokémon de dresseur évolue s'il a le niveau de son évolution (voir règle plus bas)
# et si son set d'attaques reste légal (realiste_sets.legal). Exception : le Nosferalto du rival.
# Rejouable : à relancer après toute régénération d'équipes. Met à jour parties.asm, realiste_parties.asm et les *_sets.txt.
#   python -X utf8 realiste_evolutions.py [--dry]
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re, sys, glob, unicodedata
from realiste_sets import F, legal, EA, LAB, SPC, MV
S = './'
DRY = '--dry' in sys.argv
# Règle du 22/12 : par niveau = son niveau ; pierre et bonheur = dès le niveau 30 ;
# échange (dans cette ROM : objets Roche Royale, Peau Métal, Écaille Draco, Améliorator) = dès le niveau 38.
# Évolution à embranchements : la 1re de la liste (ex. Ortide -> Rafflesia, Têtarte -> Tartard, Évoli -> Voltali).
TRADE_ITEMS = {'KINGS_ROCK', 'METAL_COAT', 'DRAGON_SCALE', 'UP_GRADE'}
LEVO = {}
for c in SPC:
    b = re.search(rf"(?ms)^{LAB[c]}EvosAttacks:\n(.*?)\tdb 0 ; no more evolutions", EA)
    for m in re.finditer(r"EVOLVE_(LEVEL|ITEM|HAPPINESS|TRADE), (\w+), (\w+)", b[1]):
        k, x, to = m.groups()
        lv = int(x) if k == 'LEVEL' else 38 if (k == 'TRADE' or x in TRADE_ITEMS) else 30
        if c != 'TYROGUE' and c not in LEVO: LEVO[c] = (lv, to)  # Debugant : selon les stats, ignoré
FRMV = {}
def norm(x): return ''.join(ch for ch in unicodedata.normalize('NFD', x.upper()) if unicodedata.category(ch) != 'Mn').replace(' ', '').replace("'", '').replace('.', '').replace('-', '')
FR = {norm(v): k for k, v in MV.items()}
def evolve(sp, lv, moves, rival):
    while sp in LEVO and lv >= LEVO[sp][0]:
        if rival and sp == 'GOLBAT': break
        if rival == 'RED' and sp == 'PIKACHU': break  # Pikachu de Red gardé (validé 22/12)
        nx = LEVO[sp][1]
        if moves:
            lvm, egg, tm = legal(nx, lv)
            if not set(moves) <= set(lvm) | set(egg) | set(tm): break
        sp = nx
    return sp
log = []
def asm(path, rival_of):
    s = open(path, encoding='utf-8').read(); out = []; who = ''
    for l in s.split('\n'):
        h = re.match(r'\t; (\w+) \(\d+\)|(RealisteParty_\w+):', l)
        if h: who = h[1] or h[2]
        m = re.match(r'(\tdb +(\d+), )(\w+)(,?)(.*)$', l)
        if m and 'Réaliste' in l and m[3] in SPC:
            mv = [x.strip() for x in m[5].split(';')[0].split(',') if x.strip() and x.strip() != 'NO_MOVE']
            nx = evolve(m[3], int(m[2]), mv, rival_of(who))
            if nx != m[3]:
                log.append(f'{path.split("/")[-1]:20} {who:28} {m[2]} {m[3]} -> {nx}')
                pad = len(m[3] + m[4]); l = m[1] + f'{nx + m[4]:{pad}s}' + m[5]
        out.append(l)
    if not DRY: open(path, 'w', encoding='utf-8', newline='').write('\n'.join(out))
# parties.asm : les commentaires « ; CLASSE (n) » ne donnent pas le nom ; le rival = blocs du groupe Rival1Group/Rival2Group
p = F + 'data/trainers/parties.asm'
s = open(p, encoding='utf-8').read(); out = []; grp = ''
for l in s.split('\n'):
    g = re.match(r'(\w+Group):$', l)
    if g: grp = g[1]
    m = re.match(r'(\tdb +(\d+), )(\w+)(,?)(.*)$', l)
    if m and 'Réaliste' in l and m[3] in SPC:
        mv = [x.strip() for x in m[5].split(';')[0].split(',') if x.strip() and x.strip() != 'NO_MOVE']
        nx = evolve(m[3], int(m[2]), mv, 'RED' if grp == 'RedGroup' else grp.startswith('Rival'))
        if nx != m[3]:
            log.append(f'parties.asm          {grp:28} {m[2]} {m[3]} -> {nx}')
            pad = len(m[3] + m[4]); l = m[1] + f'{nx + m[4]:{pad}s}' + m[5]
    out.append(l)
if not DRY: open(p, 'w', encoding='utf-8', newline='').write('\n'.join(out))
asm(F + 'data/trainers/realiste_parties.asm', lambda w: 'RIVAL' in w)
# fichiers de sets (utilisés par les tests) : « NIV ESPECE: attaques »
for f in glob.glob(S + 'realiste_*sets*.txt'):
    lines = []
    for l in open(f, encoding='utf-8'):
        if l.startswith('#') or '|' not in l: lines.append(l); continue
        head, *mons = l.rstrip('\n').split('|'); new = []
        for mo in mons:
            a, _, b = mo.partition(':'); lv, sp = a.split()
            mv = [FR[norm(x)] for x in b.split(',') if x.strip()]
            nx = evolve(sp, int(lv), mv, 'RED' if head.startswith('RED ') else 'RIVAL' in head)
            new.append(mo.replace(f' {sp}', f' {nx}', 1) if nx != sp else mo)
        lines.append('|'.join([head] + new) + '\n')
    if not DRY: open(f, 'w', encoding='utf-8').write(''.join(lines))
print('\n'.join(log)); print(len(log), 'évolution(s)', '(simulation)' if DRY else '')
if DRY and log: sys.exit(1)  # CI : une équipe devrait avoir évolué
