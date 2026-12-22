# Réaliste Crystal : objets tenus des dresseurs (règle validée le 22/12 : objet fétiche à 100 %, sinon l'objet le plus utile).
# Écrit data/trainers/realiste_held_items.asm : un objet par espèce (RealisteHeldItems), donné à chaque Pokémon de dresseur
# sans objet par RealisteGiveHeldItem (engine/battle/realiste_variant.asm), qui le remplace selon les attaques :
# Repos -> Baie Menthe, Reflet/Lilliput -> Poudre Claire, attaque à critiques élevés -> Lentilscope (jamais à la place d'un objet fétiche).
# Par espèce : fétiche ; sinon rapide et offensif (vit. >= 90, attaque ou att. spé. >= 90) -> objet de son type offensif ;
# lent, offensif et peu de PV (vit. < 60, attaque ou att. spé. >= 100, PV < 90) -> Vive Griffe ; sinon -> Restes.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re
R = '../'
SIG = {'PIKACHU': 'LIGHT_BALL', 'CUBONE': 'THICK_CLUB', 'MAROWAK': 'THICK_CLUB', 'FARFETCH_D': 'STICK', 'DITTO': 'METAL_POWDER'}  # Leveinard : Restes, toujours (Valentin, 22/12)
TYPE_ITEM = {'NORMAL': 'PINK_BOW', 'FIGHTING': 'BLACKBELT_I', 'FLYING': 'SHARP_BEAK', 'POISON': 'POISON_BARB', 'GROUND': 'SOFT_SAND', 'ROCK': 'HARD_STONE',
             'BUG': 'SILVERPOWDER', 'GHOST': 'SPELL_TAG', 'STEEL': 'METAL_COAT', 'FIRE': 'CHARCOAL', 'WATER': 'MYSTIC_WATER', 'GRASS': 'MIRACLE_SEED',
             'ELECTRIC': 'MAGNET', 'PSYCHIC_TYPE': 'TWISTEDSPOON', 'ICE': 'NEVERMELTICE', 'DRAGON': 'DRAGON_FANG', 'DARK': 'BLACKGLASSES'}
SPECIAL = {'FIRE', 'WATER', 'GRASS', 'ELECTRIC', 'PSYCHIC_TYPE', 'ICE', 'DRAGON', 'DARK'}
pc = open(R + 'constants/pokemon_constants.asm', encoding='utf-8').read()
species = re.findall(r'\tconst (\w+)', pc.split('NUM_POKEMON')[0])
inc = re.findall(r'INCLUDE "(data/pokemon/base_stats/\w+\.asm)"', open(R + 'data/pokemon/base_stats.asm', encoding='utf-8').read())
assert len(inc) == len(species) == 251, (len(inc), len(species))
out, stats = [], {}
for sp, f in zip(species, inc):
    b = open(R + f, encoding='utf-8').read()
    hp, at, de, spd, sa, sd = map(int, re.search(r'db\s+(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+)', b).groups())
    t1, t2 = re.search(r'db (\w+), (\w+) ; type', b).groups()
    if sp in SIG: it = SIG[sp]
    elif spd >= 90 and max(at, sa) >= 90:
        want_special = sa > at
        pick = [t for t in (t1, t2) if (t in SPECIAL) == want_special]
        it = TYPE_ITEM[(pick or [t1])[0]]
    elif spd < 60 and max(at, sa) >= 100 and hp < 90: it = 'QUICK_CLAW'
    else: it = 'LEFTOVERS'
    out.append(f'\tdb {it:13s}; {sp}')
    stats[it] = stats.get(it, 0) + 1
open(R + 'data/trainers/realiste_held_items.asm', 'w', encoding='utf-8', newline='').write(
    '; Réaliste Crystal : objet tenu par espèce pour les Pokémon de dresseurs (écrit par Sources/realiste_objets.py)\n'
    'RealisteHeldItems::\n' + '\n'.join(out) + '\n')
print(sorted(stats.items(), key=lambda x: -x[1]))
