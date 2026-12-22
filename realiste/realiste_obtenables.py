# Réaliste Crystal : quels Pokémon (hors légendaires) le joueur peut-il obtenir ? Sources : sauvages (herbe, eau, pêche, essaims,
# arbres/Éclate-Roc, concours), rencontres fixes, cadeaux, œufs, échanges, Œuf Étrange ; puis évolutions et reproduction.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re, glob
R = '../'
rd = lambda p: open(R + p, encoding='utf-8').read()
SP = re.findall(r'\tconst (\w+)', rd('constants/pokemon_constants.asm').split('NUM_POKEMON')[0])
LEG = {'ARTICUNO', 'ZAPDOS', 'MOLTRES', 'MEWTWO', 'MEW', 'RAIKOU', 'ENTEI', 'SUICUNE', 'LUGIA', 'HO_OH', 'CELEBI'}
S = set(SP); src = {}
def add(sp, how):
    if sp in S: src.setdefault(sp, how)
for f in ['johto_grass', 'johto_water', 'kanto_grass', 'kanto_water', 'swarm_grass', 'swarm_water', 'fish', 'treemons', 'bug_contest_mons']:
    for t in re.findall(r'\b[A-Z][A-Z0-9_]+\b', re.sub(r';[^\n]*', '', rd(f'data/wild/{f}.asm'))): add(t, f)
for f in glob.glob(R + 'maps/*.asm'):
    s = open(f, encoding='utf-8').read(); m = f.split('\\')[-1].split('/')[-1][:-4]
    for kind, t in re.findall(r'(givepoke|giveegg|loadwildmon) ([A-Z][A-Z0-9_]*)', s): add(t, f'{kind} ({m})')
for t in re.findall(r'npctrade \w+,\s*\w+,\s*(\w+)', rd('data/events/npc_trades.asm')): add(t, 'échange')
for t in re.findall(r'\tdb ([A-Z][A-Z0-9_]+)\n\tdb (?:NO_ITEM|\w+)\n\tdb \w+, \w+', rd('data/events/odd_eggs.asm')): add(t, 'Œuf Étrange')
WILD = {k for k, v in src.items() if not v.startswith(('givepoke', 'giveegg', 'échange', 'Œuf'))}
JAMAIS = [s for s in SP if s not in WILD and s not in LEG]
print('jamais à l\'état sauvage :', JAMAIS)  # règle du 22/12 : tous les stades apparaissent
# évolutions et reproduction
EV = rd('data/pokemon/evos_attacks.asm'); evo, pre = {}, {}
for name, body in re.findall(r'\n(\w+)EvosAttacks:\n(.*?)\tdb 0 ; no more evolutions', EV, re.S):
    for to in re.findall(r'db EVOLVE_\w+, [^,\n]+, (?:[^,\n]+, )?(\w+)\n', body): evo.setdefault(name.upper(), []).append(to); pre[to] = name.upper()
NAMEFIX = {n.replace('_', ''): n for n in SP}
evo = {NAMEFIX.get(k, k): v for k, v in evo.items()}; pre = {k: NAMEFIX.get(v, v) for k, v in pre.items()}
BABY = {'PIKACHU': 'PICHU', 'CLEFAIRY': 'CLEFFA', 'JIGGLYPUFF': 'IGGLYBUFF', 'JYNX': 'SMOOCHUM', 'ELECTABUZZ': 'ELEKID', 'MAGMAR': 'MAGBY',
        'HITMONLEE': 'TYROGUE', 'HITMONCHAN': 'TYROGUE', 'HITMONTOP': 'TYROGUE'}
changed = True
while changed:
    changed = False
    for sp in list(src):
        for to in evo.get(sp, []):
            if to not in src: src[to] = f'évolution de {sp}'; changed = True
        base = sp
        while base in pre: base = pre[base]
        for egg in {base, BABY.get(sp), BABY.get(base)} - {None}:
            if egg not in src and egg not in LEG: src[egg] = f'œuf ({sp})'; changed = True
miss = [sp for sp in SP if sp not in src and sp not in LEG and sp != 'UNOWN' or sp == 'UNOWN' and sp not in src]
print(len([s for s in SP if s in src and s not in LEG]), '/', len(SP) - len(LEG), 'obtenables (hors légendaires)')
print('manquants :', miss)
print('par œuf seulement :', {k: v for k, v in src.items() if v.startswith('œuf')})
print('DITTO :', src.get('DITTO'))
assert 'PIKACHU' in src and 'PICHU' in src  # contrôle : cadeau + œuf
assert not miss and not JAMAIS, 'règle : tous les Pokémon non légendaires, à tous les stades, à l\'état sauvage'
