# Réaliste Crystal : tests de l'IA de combat (AIChooseMove) dans PyBoy, sur des combats montés à la main en RAM.
#   python -X utf8 realiste_test_ia.py
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import io, re, sys
from pyboy import PyBoy
S = './'; F = S + '../'
sym = {}
for l in open(F + 'pokecrystal.sym'):
    m = re.match(r'([0-9a-f]+):([0-9a-f]+) (\S+)', l)
    if m: sym[m[3]] = (int(m[1], 16), int(m[2], 16))
A = lambda n: sym[n][1]
TRAP = open(F + 'pokecrystal.gbc', 'rb').read()[:0x4000].find(bytes([0x18, 0xFE]))
MOVES = {n: i for i, n in enumerate(re.findall(r'\tconst (\w+)', open(F + 'constants/move_constants.asm', encoding='utf-8').read()))}
SPC = {n: i + 1 for i, n in enumerate(re.findall(r'\tconst (\w+)', open(F + 'constants/pokemon_constants.asm', encoding='utf-8').read().split('NUM_POKEMON')[0]))}
TYPES, _i = {}, 0
for _l in open(F + 'constants/type_constants.asm', encoding='utf-8'):
    _m = re.match(r'\t(const_def|const_next|const) ?(\w*)', _l)
    if not _m: continue
    if _m[1] == 'const_def': _i = int(_m[2] or 0)
    elif _m[1] == 'const_next': _i = int(_m[2], 0)
    else: TYPES[_m[2]] = _i; _i += 1
CLS = re.findall(r'trainerclass (\w+)', open(F + 'constants/trainer_constants.asm', encoding='utf-8').read())
pb = PyBoy(F + 'pokecrystal.gbc', window='null', sound_emulated=False)
for _ in range(900): pb.tick()
snap = io.BytesIO(); pb.save_state(snap)
def w16(ram, a, v): ram[a] = v >> 8; ram[a + 1] = v & 0xFF
def choose(enemy, moves, player, hp, seed, cls='COOLTRAINERM', pmoves=(), ehp=150):
    """enemy/player = (espèce, niveau, att, déf, vit, attspé, défspé, type1, type2) ; renvoie l'attaque choisie."""
    snap.seek(0); pb.load_state(snap); ram = {}
    for who, (sp, lv, at, de, spd, sa, sd, t1, t2) in (('wEnemyMon', enemy), ('wBattleMon', player)):
        ram[A(who + 'Species')] = SPC[sp]; ram[A(who + 'Level')] = lv
        for k, v in zip(('Attack', 'Defense', 'Speed', 'SpclAtk', 'SpclDef'), (at, de, spd, sa, sd)): w16(ram, A(who + k), v)
        ram[A(who + 'Type1')] = TYPES[t1]; ram[A(who + 'Type2')] = TYPES[t2]
        ram[A(who + 'Status')] = 0
    w16(ram, A('wBattleMonHP'), hp); w16(ram, A('wBattleMonMaxHP'), max(hp, 200)); w16(ram, A('wEnemyMonHP'), ehp); w16(ram, A('wEnemyMonMaxHP'), 150)
    for i in range(4): ram[A('wBattleMonMoves') + i] = MOVES[pmoves[i]] if i < len(pmoves) else 0
    for i in range(4):
        ram[A('wEnemyMonMoves') + i] = MOVES[moves[i]] if i < len(moves) else 0
        ram[A('wEnemyMonPP') + i] = 10 if i < len(moves) else 0
    for i in range(8): ram[A('wPlayerStatLevels') + i] = 7; ram[A('wEnemyStatLevels') + i] = 7
    for n in ('wPlayerSubStatus1', 'wPlayerSubStatus2', 'wPlayerSubStatus3', 'wPlayerSubStatus4', 'wPlayerSubStatus5',
              'wEnemySubStatus1', 'wEnemySubStatus2', 'wEnemySubStatus3', 'wEnemySubStatus4', 'wEnemySubStatus5',
              'wEnemyDisabledMove', 'wPlayerScreens', 'wEnemyScreens', 'wBattleWeather', 'wLinkMode', 'wInBattleTowerBattle', 'wEnemyTurnsTaken', 'wPlayerTurnsTaken'):
        ram[A(n)] = 0
    ram[A('wBattleMode')] = 2; ram[A('wTrainerClass')] = CLS.index(cls)
    ram[A('hRandomAdd')] = seed & 0xFF; ram[A('hRandomSub')] = (seed * 37 + 11) & 0xFF
    for a, v in ram.items(): pb.memory[a] = v
    bank, addr = sym['AIChooseMove']; rf = pb.register_file
    sp = rf.SP - 0x20; pb.memory[sp] = TRAP & 0xFF; pb.memory[sp + 1] = TRAP >> 8; rf.SP = sp
    pb.memory[0x2000] = bank; pb.memory[A('hROMBank')] = bank; rf.PC = addr
    for _ in range(300):
        pb.tick()
        if rf.PC == TRAP: break
    else: raise RuntimeError('AIChooseMove ne revient pas')
    inv = {v: k for k, v in MOVES.items()}
    return inv.get(pb.memory[A('wCurEnemyMove')], '?')
ko = 0
def test(nom, enemy, moves, player, hp, attendu, mini=1.0, n=24, **kw):
    global ko
    got = [choose(enemy, moves, player, hp, s * 7 + 3, **kw) for s in range(n)]
    part = got.count(attendu) / n
    ok = part >= mini
    if not ok: ko += 1
    print(('OK   ' if ok else 'ÉCHEC'), f'{nom} : {attendu} {part:.0%}', '' if ok else str({m: got.count(m) for m in set(got)}))
RAT = ('RATICATE', 50, 120, 80, 120, 60, 80, 'NORMAL', 'NORMAL')
EAU = ('VAPOREON', 50, 80, 80, 70, 100, 100, 'WATER', 'WATER')
# 1. K.O. possible avec Croc de Mort et Vive-Attaque : la prioritaire, toujours
test('K.O. prioritaire', RAT, ['TACKLE', 'HYPER_FANG', 'QUICK_ATTACK', 'TAIL_WHIP'], EAU, 15, 'QUICK_ATTACK')
# 2. K.O. seulement avec Croc de Mort : toujours elle
test('K.O. simple', RAT, ['TACKLE', 'HYPER_FANG', 'TAIL_WHIP', 'LEER'], EAU, 45, 'HYPER_FANG')
# 3. Pas de K.O. : l'attaque la plus forte nettement préférée
test('plus forts dégâts', RAT, ['TACKLE', 'HYPER_FANG', 'QUICK_ATTACK', 'BITE'], EAU, 200, 'HYPER_FANG', 0.75)
# 4. Type : contre un Spectre, pas d'attaque Normal ; Morsure (Ténèbres) est la seule utile
test('immunité', RAT, ['TACKLE', 'HYPER_FANG', 'QUICK_ATTACK', 'BITE'], ('GENGAR', 50, 70, 70, 110, 130, 80, 'GHOST', 'POISON'), 200, 'BITE', 0.9)
# 4b. Menace : le joueur peut mettre K.O. (Lance-Flamme contre un Insecte à 40 PV) : pas de Danse-Lames
FEU = ('CHARIZARD', 50, 110, 90, 120, 130, 100, 'FIRE', 'FLYING')
SCY = ('SCYTHER', 50, 130, 90, 120, 60, 80, 'BUG', 'FLYING')
test('menacé : pas de boost', SCY, ['SWORDS_DANCE', 'QUICK_ATTACK'], FEU, 200, 'QUICK_ATTACK', pmoves=['FLAMETHROWER'], ehp=40)
test('pas menacé : boost possible', SCY, ['SWORDS_DANCE', 'QUICK_ATTACK'], FEU, 200, 'SWORDS_DANCE', 0.3, pmoves=['TACKLE'], ehp=150)
# 5. Changement calculé (RealisteOffensiveSwitch) : wEnemySwitchMonParam = n° (1-6) du remplaçant, ou 0
def switch(cur_moves, ptypes, party, cur=0, deja=0):
    snap.seek(0); pb.load_state(snap); ram = {}
    for i in range(4): ram[A('wEnemyMonMoves') + i] = MOVES[cur_moves[i]] if i < len(cur_moves) else 0
    ram[A('wBattleMonType1')] = TYPES[ptypes[0]]; ram[A('wBattleMonType2')] = TYPES[ptypes[1]]
    ram[A('wOTPartyCount')] = len(party); ram[A('wCurOTMon')] = cur; ram[A('wRealisteSwitchedOut')] = deja
    L = A('wOTPartyMon2') - A('wOTPartyMon1')
    for k, (hp, mv) in enumerate(party):
        base = A('wOTPartyMon1') + k * L
        w16(ram, base + (A('wOTPartyMon1HP') - A('wOTPartyMon1')), hp)
        for i in range(4): ram[base + (A('wOTPartyMon1Moves') - A('wOTPartyMon1')) + i] = MOVES[mv[i]] if i < len(mv) else 0
    for a, v in ram.items(): pb.memory[a] = v
    bank, addr = sym['RealisteOffensiveSwitch']; rf = pb.register_file
    sp = rf.SP - 0x20; pb.memory[sp] = TRAP & 0xFF; pb.memory[sp + 1] = TRAP >> 8; rf.SP = sp
    pb.memory[0x2000] = bank; pb.memory[A('hROMBank')] = bank; rf.PC = addr
    for _ in range(60):
        pb.tick()
        if rf.PC == TRAP: return pb.memory[A('wEnemySwitchMonParam')]
    raise RuntimeError('RealisteOffensiveSwitch ne revient pas')
def tsw(nom, got, want):
    global ko
    if got != want: ko += 1
    print('OK   ' if got == want else 'ÉCHEC', f'{nom} : {got} (attendu {want})')
NORM = ['TACKLE', 'HYPER_FANG', 'QUICK_ATTACK']
PARTY = [(150, NORM), (150, ['WING_ATTACK', 'QUICK_ATTACK']), (150, ['BITE', 'TACKLE']), (0, ['SHADOW_BALL'])]
tsw('Normal contre Spectre : change pour Morsure', switch(NORM, ('GHOST', 'POISON'), PARTY), 3)
tsw('déjà retiré une fois : reste', switch(NORM, ('GHOST', 'POISON'), PARTY, deja=1), 0)
tsw('a Morsure : reste', switch(NORM + ['BITE'], ('GHOST', 'POISON'), PARTY), 0)
tsw('remplaçant K.O. ignoré, aucun meilleur : reste', switch(NORM, ('GHOST', 'POISON'), [(150, NORM), (150, ['TACKLE']), (0, ['BITE'])]), 0)
tsw('pas très efficace partout : change pour du neutre', switch(['WATER_GUN', 'SURF'], ('GRASS', 'WATER'), [(150, ['WATER_GUN']), (150, ['TACKLE'])]), 2)
tsw('que des attaques de statut : reste', switch(['GROWL', 'TAIL_WHIP'], ('GHOST', 'POISON'), PARTY), 0)
# 6. Remplaçant après K.O. (RealisteBestReplacement) : wEnemyAISwitchScore = n° (0-5) du plus dangereux
def best(player, party, cur=0):
    """party = [(espèce, niveau, PV, (att, déf, vit, attspé, défspé), attaques)]"""
    snap.seek(0); pb.load_state(snap); ram = {}
    sp, lv, at, de, spd, sa, sd, t1, t2 = player
    for k, v in zip(('Attack', 'Defense', 'Speed', 'SpclAtk', 'SpclDef'), (at, de, spd, sa, sd)): w16(ram, A('wBattleMon' + k), v)
    ram[A('wBattleMonType1')] = TYPES[t1]; ram[A('wBattleMonType2')] = TYPES[t2]; ram[A('wBattleMonLevel')] = lv
    for i in range(8): ram[A('wPlayerStatLevels') + i] = 7
    for n in ('wPlayerScreens', 'wEnemyScreens', 'wBattleWeather', 'wPlayerSubStatus1', 'wPlayerSubStatus2', 'wPlayerSubStatus3', 'wPlayerSubStatus4', 'wPlayerSubStatus5'): ram[A(n)] = 0
    ram[A('wOTPartyCount')] = len(party); ram[A('wCurOTMon')] = cur
    L = A('wOTPartyMon2') - A('wOTPartyMon1'); off = lambda n: A('wOTPartyMon1' + n) - A('wOTPartyMon1')
    for k, (spc, lvl, hp, st, mv) in enumerate(party):
        b = A('wOTPartyMon1') + k * L
        ram[b + off('Species')] = SPC[spc]; ram[b + off('Level')] = lvl; w16(ram, b + off('HP'), hp)
        for j, v in enumerate(st): w16(ram, b + off('Attack') + 2 * j, v)
        for i in range(4): ram[b + off('Moves') + i] = MOVES[mv[i]] if i < len(mv) else 0
    for a, v in ram.items(): pb.memory[a] = v
    bank, addr = sym['RealisteBestReplacement']; rf = pb.register_file
    spp = rf.SP - 0x20; pb.memory[spp] = TRAP & 0xFF; pb.memory[spp + 1] = TRAP >> 8; rf.SP = spp
    pb.memory[0x2000] = bank; pb.memory[A('hROMBank')] = bank; rf.PC = addr
    for _ in range(120):
        pb.tick()
        if rf.PC == TRAP: return pb.memory[A('wEnemyAISwitchScore')]
    raise RuntimeError('RealisteBestReplacement ne revient pas')
ST = (100, 80, 90, 90, 80)
GEN = ('GENGAR', 50, 70, 70, 110, 130, 80, 'GHOST', 'POISON')
tsw('remplaçant : Morsure contre Spectre', best(GEN, [('RATICATE', 50, 0, ST, NORM), ('PIDGEOT', 50, 120, ST, ['WING_ATTACK']), ('UMBREON', 50, 120, ST, ['BITE', 'TACKLE'])]), 2)
tsw('remplaçant : Électrik contre Eau', best(EAU, [('RATICATE', 50, 0, ST, NORM), ('CHARMANDER', 50, 120, ST, ['EMBER']), ('PIKACHU', 50, 120, ST, ['THUNDERSHOCK', 'THUNDER'])]), 2)
tsw('remplaçant : le K.O. et l actuel sont ignorés', best(EAU, [('PIKACHU', 50, 120, ST, ['THUNDER']), ('RATICATE', 50, 0, ST, ['HYPER_FANG']), ('CHARMANDER', 50, 120, ST, ['EMBER'])], cur=0), 2)
pb.stop(save=False)
print('Tout est bon' if not ko else f'{ko} échec(s)'); sys.exit(1 if ko else 0)
