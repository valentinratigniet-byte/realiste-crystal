# Réaliste Crystal : tests du code de la ROM compilée, exécuté par l'émulateur PyBoy (sans fenêtre, sans sauvegarde).
# Chaque test repart du même instantané (écran titre), écrit la RAM voulue, appelle la routine et lit le résultat.
#   python -X utf8 realiste_test_cpu.py
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import io, re, sys, glob, unicodedata
from pyboy import PyBoy

S = './'
F = S + '../'
sym = {}
for l in open(F + 'pokecrystal.sym'):
    m = re.match(r'([0-9a-f]+):([0-9a-f]+) (\S+)', l)
    if m: sym[m[3]] = (int(m[1], 16), int(m[2], 16))
A = lambda n: sym[n][1]
TRAP = open(F + 'pokecrystal.gbc', 'rb').read()[:0x4000].find(bytes([0x18, 0xFE]))  # « jr @ » en ROM0 : adresse de retour

pb = PyBoy(F + 'pokecrystal.gbc', window='null', sound_emulated=False)
for _ in range(900): pb.tick()  # jusqu'à l'écran titre
snap = io.BytesIO(); pb.save_state(snap)

def call(label, ram={}, regs={}):
    snap.seek(0); pb.load_state(snap)
    for a, v in ram.items(): pb.memory[a] = v
    bank, addr = sym[label]
    rf = pb.register_file
    sp = rf.SP - 0x20
    pb.memory[sp] = TRAP & 0xFF; pb.memory[sp + 1] = TRAP >> 8
    rf.SP = sp
    if bank:
        pb.memory[0x2000] = bank; pb.memory[A('hROMBank')] = bank
    for r, v in regs.items(): setattr(rf, r, v)
    rf.PC = addr
    for k in range(120):
        pb.tick()
        if rf.PC == TRAP:  # revenue dans la boucle « jr @ » (crochet PyBoy évité : il bloque sur cette boucle)
            if DEBUG: print(label, k + 1, 'image(s)', flush=True)
            return rf
    raise RuntimeError(f'{label} ne revient pas')

def norm(x): return ''.join(c for c in unicodedata.normalize('NFD', x.upper()) if unicodedata.category(c) != 'Mn').replace(' ', '').replace("'", '').replace('.', '').replace('-', '')
pc = open(F + 'constants/pokemon_constants.asm', encoding='utf-8').read()
SP = {n: i + 1 for i, n in enumerate(re.findall(r'\tconst (\w+)', pc.split('NUM_POKEMON')[0]))}
MOVES = {n: i for i, n in enumerate(re.findall(r'\tconst (\w+)', open(F + 'constants/move_constants.asm', encoding='utf-8').read()))}
sys.path.insert(0, S); from realiste_sets import MV
FR = {norm(v): k for k, v in MV.items()}
TC = open(F + 'constants/trainer_constants.asm', encoding='utf-8').read()
classes = re.findall(r'trainerclass (\w+)', TC)
def tid(c, t): return re.findall(r'const (\w+)', TC.split(f'trainerclass {c} ')[1].split('trainerclass')[0]).index(t) + 1

maps = open(F + 'constants/map_constants.asm', encoding='utf-8').read()
def mapid(name):
    g = 0
    for l in maps.splitlines():
        if l.startswith('\tnewgroup'): g += 1; k = 0
        m = re.match(r'\tmap_const (\w+),', l)
        if m:
            k += 1
            if m[1] == name: return g, k
ko = 0
DEBUG = len(sys.argv) > 1
def check(nom, ok, detail=''):
    global ko
    if not ok: ko += 1; print('ÉCHEC', nom, detail)

# 1. Équipes A/B/C : ReadTrainerParty avec 0, 1, 2 et 3 des badges Minéral/Tempête/Glacier
BADGES = {'A': [0x0F], 'B': [0x1F, 0x2F, 0x4F], 'C': [0x3F, 0x5F, 0x6F, 0x7F]}  # 4 premiers badges + combinaisons
n = 0
ZONE8 = sorted(glob.glob(S + 'realiste_zone8*_sets.txt'))  # zone 8 : une seule équipe, lue avec 7 badges
ZONE9 = [S + 'realiste_zone9_sets.txt']  # Route 27 : total des badges (A <= 6, B = 7, C = 8)
B9 = {'A': [0x0F, 0x3F], 'B': [0x7F], 'C': [0xFF]}
for f in sorted(glob.glob(S + 'realiste_zone5*_sets.txt')) + [S + 'realiste_jasmine_sets.txt'] + ZONE8 + ZONE9 + [S + 'realiste_route46_sets.txt', S + 'realiste_oublies_sets.txt', S + 'realiste_zone2_sets.txt', S + 'realiste_revanches_sets.txt']:
    for l in open(f, encoding='utf-8'):
        if not l.strip() or l.startswith('#'): continue
        head, *mons = [x.strip() for x in l.split('|')]
        c, t = head.split(); t, _, var = t.partition('/'); var = var or 'A'
        want = [(int(m.split(':')[0].split()[0]), SP[m.split(':')[0].split()[1]], [MOVES[FR[norm(x)]] for x in m.split(':')[1].split(',')]) for m in mons]
        for b in ([0x7F] if f in ZONE8 else B9[var] if f in ZONE9 else BADGES[var]):
            ram = {A('wOtherTrainerClass'): classes.index(c), A('wOtherTrainerID'): tid(c, t),
                   A('wJohtoBadges'): b, A('wInBattleTowerBattle'): 0, A('wLinkMode'): 0}
            cap = call('RealisteLevelCap', ram).B  # niveaux adverses bloqués à la limite en cours (23/12)
            want_c = [(min(lv, cap), sp, mv) for lv, sp, mv in want]
            call('ReadTrainerParty', ram)
            got = []
            for i in range(pb.memory[A('wOTPartyCount')]):
                m0 = A('wOTPartyMon1') + 48 * i
                got.append((pb.memory[m0 + 0x1F], pb.memory[m0], [x for x in pb.memory[m0 + 2:m0 + 6] if x]))
            check(f'{c} {t} {var} badges={b:#04x}', got == want_c, f'\n  attendu {want_c}\n  obtenu  {got}')
            n += 1
            if DEBUG: print(got, want, flush=True); sys.exit()
# Kanto : champions lus dans une arène de Kanto avec 0, 1, 3 et 7 badges de Kanto (+ 2 par badge) ; Blue et Red fixes ;
# revanches « courant de Kanto » lues à Johto (Route 30) avec 5 badges de Kanto : + 10
def evflag(name):  # numéro d'événement : const et const_skip avancent de 1, const_next N saute à N
    i = 0
    for l in open(F + 'constants/event_flags.asm', encoding='utf-8'):
        m = re.match(r'\t(const_def|const_skip|const_next|const) ?(\w*)', l)
        if not m: continue
        if m[1] == 'const_def': i = int(m[2] or 0)
        elif m[1] == 'const_next': i = int(m[2], 0)
        elif m[1] == 'const' and m[2] == name: return A('wEventFlags') + i // 8, 1 << (i % 8)
        else: i += 1
    raise KeyError(name)
def read_levels(c, t, kb, mp, events=()):
    global CAP
    g, k = mapid(mp)
    ram = {A('wOtherTrainerClass'): classes.index(c), A('wOtherTrainerID'): tid(c, t), A('wJohtoBadges'): 0xFF,
           A('wKantoBadges'): kb, A('wMapGroup'): g, A('wMapNumber'): k, A('wInBattleTowerBattle'): 0, A('wLinkMode'): 0}
    for e in events:
        ad, bit = evflag(e); ram[ad] = ram.get(ad, 0) | bit
    CAP = call('RealisteLevelCap', ram).B
    call('ReadTrainerParty', ram)
    return [pb.memory[A('wOTPartyMon1') + 48 * i + 0x1F] for i in range(pb.memory[A('wOTPartyCount')])]
for l in open(S + 'realiste_kanto_sets.txt', encoding='utf-8').readlines() + open(S + 'realiste_kanto_dresseurs_sets.txt', encoding='utf-8').readlines():
    if l.startswith('#'): continue
    head, *mons = [x.strip() for x in l.split('|')]; c, t = head.split(); base = [int(m.split()[0]) for m in mons]
    for kb in (0, 0x01, 0x07, 0x7F):
        d = 0 if c in ('BLUE', 'RED') else 2 * bin(kb).count('1')
        got = read_levels(c, t, kb, 'PEWTER_GYM'); check(f'Kanto {head} badges Kanto={kb:#04x}', got == [min(x + d, CAP) for x in base], f'obtenu {got}'); n += 1
        if kb == 0:
            want = [(SP[m.split(':')[0].split()[1]], [MOVES[FR[norm(x)]] for x in m.split(':')[1].split(',')]) for m in mons]
            gotm = [(pb.memory[A('wOTPartyMon1') + 48 * i], [x for x in pb.memory[A('wOTPartyMon1') + 48 * i + 2:A('wOTPartyMon1') + 48 * i + 6] if x]) for i in range(len(got))]
            check(f'Kanto {head} espèces/attaques', gotm == want, f'\n  attendu {want}\n  obtenu  {gotm}')
for l in open(S + 'realiste_revanches_sets.txt', encoding='utf-8'):
    if l.startswith('#') or ' | 66 ' not in l: continue
    head, *mons = [x.strip() for x in l.split('|')]; c, t = head.split(); base = [int(m.split()[0]) for m in mons]
    got = read_levels(c, t, 0x1F, 'ROUTE_30'); check(f'revanche Kanto {head}', got == [min(x + 10, CAP) for x in base], f'obtenu {got}'); n += 1
for l in open(S + 'realiste_revanches_champions_sets.txt', encoding='utf-8'):  # revanches après Red : niveau 100 partout, même à Kanto
    if l.startswith('#'): continue
    head, *mons = [x.strip() for x in l.split('|')]; c, t = head.split()
    got = read_levels(c, t, 0xFF, 'PEWTER_GYM', ('EVENT_BEAT_ELITE_FOUR', 'EVENT_REALISTE_BEAT_RED')); check(f'revanche {head} niveau 100', got == [100] * 6, f'obtenu {got}'); n += 1
    want = [(SP[m.split(':')[0].split()[1]], [MOVES[FR[norm(x)]] for x in m.split(':')[1].split(',')]) for m in mons]
    gotm = [(pb.memory[A('wOTPartyMon1') + 48 * i], [x for x in pb.memory[A('wOTPartyMon1') + 48 * i + 2:A('wOTPartyMon1') + 48 * i + 6] if x]) for i in range(6)]
    check(f'revanche {head} espèces/attaques', gotm == want, f'\n  attendu {want}\n  obtenu  {gotm}')
got = read_levels('COOLTRAINERM', 'GAVEN3', 0x1F, 'ROUTE_26'); check('Route 26 sans décalage Kanto', got[0] == min(54, CAP), f'obtenu {got}')
# Limite de niveau appliquée aux adversaires, champions compris : Albert avant le 1er badge
g, k = mapid('VIOLET_GYM')
ram = {A('wOtherTrainerClass'): classes.index('FALKNER'), A('wOtherTrainerID'): tid('FALKNER', 'FALKNER1'), A('wJohtoBadges'): 0, A('wKantoBadges'): 0,
       A('wMapGroup'): g, A('wMapNumber'): k, A('wInBattleTowerBattle'): 0, A('wLinkMode'): 0}
cap = call('RealisteLevelCap', ram).B; call('ReadTrainerParty', ram)
got = [pb.memory[A('wOTPartyMon1') + 48 * i + 0x1F] for i in range(pb.memory[A('wOTPartyCount')])]
check(f'Albert bloqué à la limite {cap}', max(got) == cap and len(got) == 6, f'obtenu {got}'); n += 1
dvs = [(pb.memory[A('wOTPartyMon1DVs') + 48 * i], pb.memory[A('wOTPartyMon1DVs') + 48 * i + 1]) for i in range(6)]
check('DV des boss aléatoires (Albert)', len(set(dvs)) > 1 and (0xFF, 0xFF) not in dvs, f'obtenu {dvs}'); n += 1
# Objets tenus (realiste_objets.py) : fétiche, sinon Repos -> Baie Menthe, Reflet/Lilliput -> Poudre Claire, critique -> Lentilscope, sinon objet de l'espèce
IT = {k: i for i, k in enumerate(re.findall(r'\tconst (\w+)', open(F + 'constants/item_constants.asm', encoding='utf-8').read().split('NUM_ITEMS')[0]))}
HELD = re.findall(r'\tdb (\w+)\s*; (\w+)', open(F + 'data/trainers/realiste_held_items.asm', encoding='utf-8').read())
HELD = {SP[sp]: IT[it] for it, sp in HELD}
SIGS = {IT[x] for x in ('LIGHT_BALL', 'THICK_CLUB', 'STICK', 'METAL_POWDER')}
CRIT = {MOVES[x] for x in ('SLASH', 'KARATE_CHOP', 'RAZOR_LEAF', 'CRABHAMMER', 'CROSS_CHOP', 'AEROBLAST')}
def want_item(sp, mv):
    it = HELD[sp]
    if sp == SP['CHANSEY']: return IT['LEFTOVERS']
    if it in SIGS: return it
    if MOVES['REST'] in mv: return IT['MINT_BERRY']
    if MOVES['DOUBLE_TEAM'] in mv or MOVES['MINIMIZE'] in mv: return IT['BRIGHTPOWDER']
    if CRIT & set(mv): return IT['SCOPE_LENS']
    return it
for c, t, kb, mp, items in [('BUG_CATCHER', 'WADE1', 0x07, 'ROUTE_31', False), ('FALKNER', 'FALKNER1', 0x00, 'VIOLET_GYM', 'restes'), ('BUGSY', 'BUGSY1', 0x01, 'AZALEA_GYM', 'restes'), ('WHITNEY', 'WHITNEY1', 0x03, 'GOLDENROD_GYM', True)]:  # objets avant le 4e badge : boss seulement
    g, k = mapid(mp)
    call('ReadTrainerParty', {A('wOtherTrainerClass'): classes.index(c), A('wOtherTrainerID'): tid(c, t), A('wJohtoBadges'): kb,
                              A('wKantoBadges'): 0, A('wMapGroup'): g, A('wMapNumber'): k, A('wInBattleTowerBattle'): 0, A('wLinkMode'): 0})
    got = [pb.memory[A('wOTPartyMon1') + 48 * i + 1] for i in range(pb.memory[A('wOTPartyCount')])]
    check(f'objets {c} {t} badges={kb:#04x}', got == [0] * 5 + [IT['LEFTOVERS']] if items == 'restes' else all(got) if items else not any(got), f'obtenu {got}'); n += 1
for c, t, mp in [('RED', 'RED1', 'SILVER_CAVE_ROOM_3'), ('RED', 'RED2', 'SILVER_CAVE_ROOM_3'), ('CHAMPION', 'LANCE2', 'LANCES_ROOM'), ('FALKNER', 'FALKNER1', 'VIOLET_GYM'),
                 ('BRUNO', 'BRUNO2', 'BRUNOS_ROOM'), ('BUG_CATCHER', 'WADE1', 'ROUTE_31'), ('WHITNEY', 'WHITNEY2', 'GOLDENROD_GYM')]:
    read_levels(c, t, 0xFF, mp)
    for i in range(pb.memory[A('wOTPartyCount')]):
        m0 = A('wOTPartyMon1') + 48 * i; sp = pb.memory[m0]; mv = [x for x in pb.memory[m0 + 2:m0 + 6] if x]
        check(f'objet {c} {t} n°{i + 1}', pb.memory[m0 + 1] == want_item(sp, mv), f'obtenu {pb.memory[m0 + 1]}, attendu {want_item(sp, mv)}'); n += 1
print(n, 'lectures d\'équipe')

# 2. Limite de niveau (RealisteLevelCap, renvoyée dans b) : 4 badges = 40 (42 après Peter), 5 = 44, 6 = 48
lance = evflag('EVENT_DECIDED_TO_HELP_LANCE')
for b, lan, cap in [(0x0F, 0, 40), (0x0F, 1, 42), (0x1F, 1, 44), (0x2F, 0, 44), (0x3F, 1, 48), (0x6F, 1, 48)]:
    snap.seek(0); pb.load_state(snap); base = pb.memory[lance[0]]
    rf = call('RealisteLevelCap', {A('wJohtoBadges'): b, lance[0]: (base | lance[1]) if lan else (base & ~lance[1] & 0xFF)})
    check(f'limite badges={b:#04x} Peter={lan}', rf.B == cap, f'obtenu {rf.B}')
radio = evflag('EVENT_CLEARED_RADIO_TOWER')
for lib, cap in [(0, 50), (1, 53)]:  # zone 8 : 7 badges, Tour Radio libérée ou non
    snap.seek(0); pb.load_state(snap); base = pb.memory[radio[0]]
    rf = call('RealisteLevelCap', {A('wJohtoBadges'): 0x7F, radio[0]: (base | radio[1]) if lib else (base & ~radio[1] & 0xFF)})
    check(f'limite 7 badges Tour Radio libérée={lib}', rf.B == cap, f'obtenu {rf.B}')
riv5 = evflag('EVENT_REALISTE_BEAT_RIVAL5')
for bat, cap in [(0, 57), (1, 62)]:  # zone 9 : 8 badges, rival de la Route Victoire battu ou non
    snap.seek(0); pb.load_state(snap); base = pb.memory[riv5[0]]
    rf = call('RealisteLevelCap', {A('wJohtoBadges'): 0xFF, riv5[0]: (base | riv5[1]) if bat else (base & ~riv5[1] & 0xFF)})
    check(f'limite 8 badges rival battu={bat}', rf.B == cap, f'obtenu {rf.B}')
e4, blue = evflag('EVENT_BEAT_ELITE_FOUR'), evflag('EVENT_BEAT_BLUE')
red = evflag('EVENT_REALISTE_BEAT_RED')
for kb, bb, cap in [(0, 0, 70), (0x07, 0, 76), (0xFF, 0, 86), (0xFF, 1, 92), (0xFF, 2, 100)]:  # 2 = Blue et Red battus  # Kanto : 70 + 2 par badge de Kanto, 92 après Blue
    snap.seek(0); pb.load_state(snap); ram = {riv5[0]: pb.memory[riv5[0]] | riv5[1]}
    ram[e4[0]] = ram.get(e4[0], pb.memory[e4[0]]) | e4[1]
    v = ram.get(blue[0], pb.memory[blue[0]]); ram[blue[0]] = (v | blue[1]) if bb else (v & ~blue[1] & 0xFF)
    v = ram.get(red[0], pb.memory[red[0]]); ram[red[0]] = (v | red[1]) if bb == 2 else (v & ~red[1] & 0xFF)
    ram.update({A('wJohtoBadges'): 0xFF, A('wKantoBadges'): kb})
    rf = call('RealisteLevelCap', ram)
    check(f'limite Kanto badges={kb:#04x} Blue={bb}', rf.B == cap, f'obtenu {rf.B}')

nocap = evflag('EVENT_REALISTE_NO_LEVEL_CAP')  # choix du début : limite désactivée -> 100 ; puis remise à zéro
base = pb.memory[nocap[0]]
rf = call('RealisteLevelCap', {A('wJohtoBadges'): 0x0F, nocap[0]: base | nocap[1]}); check('limite désactivée au début', rf.B == 100, f'obtenu {rf.B}')
pb.memory[nocap[0]] = base & ~nocap[1] & 0xFF
rf = call('RealisteLevelCap', {A('wJohtoBadges'): 0x0F}); check('limite réactivée', rf.B < 100, f'obtenu {rf.B}')

# Clause des doublons (RealisteOwnsFamily) : carry si la famille de wTempEnemyMonSpecies est déjà dans l'équipe, vivante
for enemy, hp, want in [('RAICHU', 20, True), ('RAICHU', 0, False), ('PIDGEY', 20, False), ('PIKACHU', 20, True)]:
    ram = {A('wTempEnemyMonSpecies'): SP[enemy], A('wPartyCount'): 1, A('wPartySpecies'): SP['PICHU'], A('wPartySpecies') + 1: 0xFF,
           A('wPartyMon1HP'): 0, A('wPartyMon1HP') + 1: hp, A('wCurBox'): 0}
    rf = call('RealisteOwnsFamily', ram); got = bool(rf.F & 0x10)
    check(f'doublon {enemy} contre PICHU PV={hp}', got == want, f'carry {got}'); n += 1

# Clause du chromatique (RealisteZoneCheck) : zones toutes utilisées ; un chromatique reste capturable, pas un normal
for dvs, want in [((0xAA, 0xAA), 1), ((0x00, 0x00), 0)]:
    g, k = mapid('ROUTE_29')
    ram = {A('wBattleType'): 0, A('wNumBalls'): 1, A('wEnemyMonDVs'): dvs[0], A('wEnemyMonDVs') + 1: dvs[1], A('wMapGroup'): g, A('wMapNumber'): k}
    ram.update({A('wRealisteZones') + i: 0xFF for i in range(A('wRealisteCatchAllowed') - A('wRealisteZones'))})
    nz = evflag('EVENT_REALISTE_NO_NUZLOCKE'); ram[nz[0]] = pb.memory[nz[0]] & ~nz[1] & 0xFF  # règle Nuzlocke active
    call('RealisteZoneCheck', ram); got = pb.memory[A('wRealisteCatchAllowed')]
    check(f'chromatique DV={dvs}', got == want, f'obtenu {got}'); n += 1

# 3. Bonus des sauvages (RealisteWildZoneBonus) : Route 38 = +4 par badge (2 au plus), Route 37 = rien
for mp, b, want in [('ROUTE_38', 0x0F, 35), ('ROUTE_38', 0x1F, 39), ('ROUTE_38', 0x3F, 43), ('ROUTE_38', 0x7F, 43), ('LAKE_OF_RAGE', 0x2F, 39), ('ROUTE_37', 0x3F, 35),
                      # zone 8 : +4 par badge, les 3 comptés ; Caverne Sombre côté Mauville et Mont Creuset 1F inchangés
                      ('ROUTE_45', 0x0F, 35), ('ROUTE_45', 0x7F, 47), ('WHIRL_ISLAND_B2F', 0x2F, 39), ('ICE_PATH_1F', 0x6F, 43), ('MOUNT_MORTAR_2F_INSIDE', 0x7F, 47),
                      ('DARK_CAVE_VIOLET_ENTRANCE', 0x7F, 35), ('MOUNT_MORTAR_1F_INSIDE', 0x7F, 43),
                      # zone 9 : Route 27 selon le total des badges (8 = rien, 7 = -6, <= 6 = -12), Route 26 inchangée
                      ('ROUTE_27', 0xFF, 35), ('ROUTE_27', 0x7F, 29), ('ROUTE_27', 0x3F, 23), ('ROUTE_27', 0x0F, 23), ('ROUTE_26', 0xFF, 35),
                      # Kanto : + 2 par badge de Kanto (ici wKantoBadges = 0x07 -> + 6) ; Route 26 et Route Victoire exclues
                      ('ROUTE_3', 0xFF, 41), ('CERULEAN_GYM', 0xFF, 41), ('VICTORY_ROAD', 0xFF, 35), ('ROUTE_28', 0xFF, 35), ('SILVER_CAVE_ROOM_1', 0xFF, 35)]:
    g, k = mapid(mp)
    call('RealisteWildZoneBonus', {A('wMapGroup'): g, A('wMapNumber'): k, A('wJohtoBadges'): b, A('wKantoBadges'): 0x07 if b == 0xFF else 0, A('wCurPartyLevel'): 35})
    got = pb.memory[A('wCurPartyLevel')]
    check(f'sauvage {mp} badges={b:#04x}', got == want, f'obtenu {got}')

pb.stop(save=False)
print('Tout est bon' if not ko else f'{ko} échec(s)'); sys.exit(1 if ko else 0)
