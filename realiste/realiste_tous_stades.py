# Réaliste Crystal (validé le 22/12) : chaque stade de chaque Pokémon non légendaire apparaît à l'état sauvage ; starters à 10 %.
# Remplace un créneau (index 0-6 de l'herbe : 25/20/15/15/10/10/5 % ; 0-2 du surf : 60/30/10 %) à toute heure, niveau du créneau gardé.
# Rejouable : un créneau déjà marqué « trouvable » est d'abord remis à son espèce d'origine.
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import re
R = '../data/wild/'
G = {  # herbe : lieu -> {index: espèce}
 'ROUTE_36': {5: 'CHIKORITA'}, 'ROUTE_31': {5: 'CYNDAQUIL'}, 'ROUTE_32': {5: 'TOTODILE'},
 'ROUTE_30': {5: 'BULBASAUR', 4: 'ELEKID'}, 'ROUTE_46': {5: 'CHARMANDER', 4: 'SMOOCHUM'}, 'ROUTE_29': {5: 'SQUIRTLE'},
 'NATIONAL_PARK': {5: 'BAYLEEF'}, 'ROUTE_37': {5: 'QUILAVA', 3: 'FLAAFFY'}, 'ROUTE_35': {5: 'CROCONAW'},
 'TIN_TOWER_2F': {5: 'IVYSAUR'}, 'TIN_TOWER_3F': {5: 'CHARMELEON'}, 'TIN_TOWER_4F': {5: 'WARTORTLE'},
 'TIN_TOWER_5F': {5: 'KADABRA'}, 'TIN_TOWER_6F': {5: 'PORYGON'},
 'RUINS_OF_ALPH_OUTSIDE': {4: 'TOGEPI'}, 'DARK_CAVE_VIOLET_ENTRANCE': {4: 'TYROGUE'}, 'ROUTE_34': {5: 'CLEFAIRY'},
 'BURNED_TOWER_1F': {5: 'HAUNTER'}, 'ILEX_FOREST': {5: 'SKIPLOOM'}, 'ROUTE_43': {4: 'TOGETIC'},
 'MOUNT_MORTAR_1F_OUTSIDE': {4: 'PRIMEAPE'}, 'MOUNT_MORTAR_1F_INSIDE': {5: 'HITMONLEE'},
 'MOUNT_MORTAR_2F_INSIDE': {4: 'HITMONCHAN'}, 'MOUNT_MORTAR_B1F': {5: 'HITMONTOP'}, 'ROUTE_45': {5: 'RHYHORN'},
 'ROUTE_3': {5: 'CHARIZARD'}, 'ROUTE_24': {5: 'VENUSAUR', 6: 'BELLOSSOM'}, 'ROUTE_14': {4: 'MEGANIUM'}, 'ROUTE_16': {5: 'TYPHLOSION'},
 'ROUTE_5': {5: 'VAPOREON'}, 'ROUTE_7': {5: 'JOLTEON', 6: 'UMBREON'}, 'ROUTE_8': {5: 'FLAREON', 6: 'ESPEON'},
 'ROUTE_22': {5: 'NINETALES'}, 'ROUTE_25': {5: 'XATU'}, 'ROUTE_11': {5: 'AMPHAROS'}, 'ROUTE_13': {4: 'SCIZOR'},
 'ROUTE_6': {5: 'PORYGON2'}, 'ROUTE_10_NORTH': {6: 'AERODACTYL'},
}
W = {'ROUTE_19': {2: 'BLASTOISE'}, 'ROUTE_20': {2: 'BLASTOISE'}, 'VERMILION_PORT': {2: 'FERALIGATR'}, 'ROUTE_22': {2: 'DRAGONITE'},
     'ROUTE_12': {2: 'KINGDRA'}, 'ROUTE_4': {2: 'POLITOED'}, 'CINNABAR_ISLAND': {2: 'OMASTAR'}, 'ROUTE_21': {2: 'KABUTOPS'}}
TAG = re.compile(r'\tdb (\d+), \w+ ; Réaliste : trouvable \(était (\w+)\)')
def wild_species():
    out = set()
    for f in ['johto_grass', 'johto_water', 'kanto_grass', 'kanto_water']:
        out |= set(re.findall(r'\tdb \d+, ([A-Z]\w+)', open(R + f + '.asm', encoding='utf-8').read()))
    return out
before = wild_species()
for kind, files, table, n in [('grass', ['johto_grass', 'kanto_grass'], G, 7), ('water', ['johto_water', 'kanto_water'], W, 3)]:
    todo = dict(table)
    for f in files:
        s = open(R + f + '.asm', encoding='utf-8').read()
        s = TAG.sub(lambda m: f'\tdb {m[1]}, {m[2]}', s)  # remise à l'origine
        for mp, slots in table.items():
            k = f'def_{kind}_wildmons {mp}'
            if k + ' ' not in s and k + '\n' not in s: continue
            todo.pop(mp)
            a = s.index(k); b = s.index(f'end_{kind}_wildmons', a); lines = s[a:b].split('\n')
            mons = [i for i, l in enumerate(lines) if re.match(r'\tdb \d+, \w+', l)]
            for t in range(len(mons) // n):
                for idx, sp in slots.items():
                    i = mons[t * n + idx]; old = re.match(r'\tdb (\d+), (\w+)', lines[i])
                    lines[i] = f'\tdb {old[1]}, {sp} ; Réaliste : trouvable (était {old[2]})'
            if 'Réaliste' not in lines[0]: lines[0] += ' ; Réaliste'
            s = s[:a] + '\n'.join(lines) + s[b:]
        open(R + f + '.asm', 'w', encoding='utf-8', newline='').write(s)
    assert not todo, todo
after = wild_species()
lost = before - after - {'BLASTOISE'}
print('espèces sauvages perdues :', sorted(lost)); assert not lost
