# Kanto (après la Ligue) : champions de Kanto, Blue, Red (équipes validées le 22/12).
# Niveaux écrits = champion affronté avec 0 badge de Kanto (top 70) ; le jeu ajoute + 2 par badge de Kanto
# (RealisteKantoLevel, read_trainer_party.asm). Blue (top 92) et Red n°1 (top 100) : niveaux fixes. Red n°2 (fin du jeu) : realiste_revanches_champions_sets.py.
# CT : celles de la zone 9 + celles de Kanto (Casino de Céladopole, Grand Magasin 3F, Centrale, Tunnel Roche,
# Jadielle, toit du manoir) + tuteur de Doublonville (Lance-Flamme, Tonnerre, Laser Glace, débloqué par la Ligue).
# Giga-Sangsue réservée à Érika, Toxik à Jeannine (leurs CT).
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import sys
from realiste_sets import legal, MV
from realiste_zone9_sets import TM as TM_Z9
TM = TM_Z9 | {'DOUBLE_TEAM', 'PSYCHIC_M', 'HYPER_BEAM', 'CURSE', 'ZAP_CANNON', 'STEEL_WING', 'DREAM_EATER', 'PROTECT',
              'RAIN_DANCE', 'SANDSTORM', 'HIDDEN_POWER', 'FLAMETHROWER', 'THUNDERBOLT', 'ICE_BEAM'}
OWN = {'ERIKA': {'GIGA_DRAIN'}, 'JANINE': {'TOXIC'}}
L = (66, 67, 67, 68, 69, 70)
def team(*mons, lv=L): return [(l, sp, mv) for l, (sp, mv) in zip(lv, mons)]
T = [
 ('BROCK BROCK1', team(('KABUTOPS', 'SLASH ANCIENTPOWER SURF ENDURE'),
                       ('OMASTAR', 'HYDRO_PUMP ANCIENTPOWER ICE_BEAM PROTECT'),
                       ('AERODACTYL', 'ANCIENTPOWER WING_ATTACK EARTHQUAKE BITE'),
                       ('RHYDON', 'EARTHQUAKE ROCK_SLIDE IRON_TAIL FIRE_BLAST'),
                       ('GOLEM', 'EARTHQUAKE ROCK_SLIDE EXPLOSION DEFENSE_CURL'),
                       ('STEELIX', 'IRON_TAIL EARTHQUAKE ROCK_SLIDE CRUNCH'))),
 ('MISTY MISTY1', team(('GOLDUCK', 'SURF PSYCHIC_M ICE_BEAM CROSS_CHOP'),
                       ('QUAGSIRE', 'EARTHQUAKE SURF AMNESIA RAIN_DANCE'),
                       ('CLOYSTER', 'SURF SPIKES ICE_BEAM SPIKE_CANNON'),
                       ('GYARADOS', 'HYDRO_PUMP BITE THUNDERBOLT RAIN_DANCE'),
                       ('LAPRAS', 'SURF ICE_BEAM CONFUSE_RAY PERISH_SONG'),
                       ('STARMIE', 'SURF PSYCHIC_M THUNDERBOLT RECOVER'))),
 ('LT_SURGE LT_SURGE1', team(('ELECTRODE', 'THUNDERBOLT SCREECH LIGHT_SCREEN EXPLOSION'),
                             ('MAGNETON', 'ZAP_CANNON LOCK_ON TRI_ATTACK THUNDER_WAVE'),
                             ('AMPHAROS', 'THUNDERBOLT FIRE_PUNCH THUNDER_WAVE BODY_SLAM'),
                             ('JOLTEON', 'THUNDERBOLT PIN_MISSILE SHADOW_BALL AGILITY'),
                             ('RAICHU', 'THUNDER QUICK_ATTACK THUNDER_WAVE IRON_TAIL'),
                             ('ELECTABUZZ', 'THUNDERBOLT ICE_PUNCH CROSS_CHOP PSYCHIC_M'))),
 ('ERIKA ERIKA1', team(('JUMPLUFF', 'SLEEP_POWDER LEECH_SEED GIGA_DRAIN COTTON_SPORE'),
                       ('TANGELA', 'GIGA_DRAIN SLEEP_POWDER SLUDGE_BOMB GROWTH'),
                       ('SUNFLORA', 'SUNNY_DAY SOLARBEAM GIGA_DRAIN SYNTHESIS'),
                       ('EXEGGUTOR', 'PSYCHIC_M GIGA_DRAIN SLEEP_POWDER LEECH_SEED'),
                       ('VICTREEBEL', 'RAZOR_LEAF SLUDGE_BOMB SLEEP_POWDER SWORDS_DANCE'),
                       ('BELLOSSOM', 'SUNNY_DAY SOLARBEAM PETAL_DANCE MOONLIGHT'))),
 ('JANINE JANINE1', team(('ARIADOS', 'SLUDGE_BOMB SPIDER_WEB PSYCHIC_M TOXIC'),
                         ('WEEZING', 'SLUDGE_BOMB FLAMETHROWER THUNDERBOLT EXPLOSION'),
                         ('TENTACRUEL', 'SURF SLUDGE_BOMB ICE_BEAM BARRIER'),
                         ('MUK', 'SLUDGE_BOMB FIRE_PUNCH MINIMIZE TOXIC'),
                         ('CROBAT', 'WING_ATTACK CONFUSE_RAY MEAN_LOOK TOXIC'),
                         ('VENOMOTH', 'PSYCHIC_M SLUDGE_BOMB SLEEP_POWDER DOUBLE_TEAM'))),
 ('SABRINA SABRINA1', team(('JYNX', 'LOVELY_KISS ICE_BEAM PSYCHIC_M DREAM_EATER'),
                           ('GIRAFARIG', 'PSYCHIC_M CRUNCH AGILITY BATON_PASS'),
                           ('MR__MIME', 'PSYCHIC_M REFLECT LIGHT_SCREEN THUNDERBOLT'),
                           ('SLOWKING', 'SURF PSYCHIC_M AMNESIA FLAMETHROWER'),
                           ('ESPEON', 'PSYCHIC_M SHADOW_BALL MORNING_SUN BITE'),
                           ('ALAKAZAM', 'PSYCHIC_M FIRE_PUNCH RECOVER THUNDERPUNCH'))),
 ('BLAINE BLAINE1', team(('MAGCARGO', 'FLAMETHROWER ROCK_SLIDE EARTHQUAKE AMNESIA'),
                         ('MAGMAR', 'FIRE_BLAST THUNDERPUNCH CROSS_CHOP CONFUSE_RAY'),
                         ('NINETALES', 'FLAMETHROWER CONFUSE_RAY HYPNOSIS QUICK_ATTACK'),
                         ('HOUNDOOM', 'FLAMETHROWER CRUNCH SOLARBEAM SUNNY_DAY'),
                         ('ARCANINE', 'FLAMETHROWER EXTREMESPEED CRUNCH AGILITY'),
                         ('RAPIDASH', 'FIRE_BLAST STOMP AGILITY DOUBLE_KICK'))),
 ('BLUE BLUE1', team(('PIDGEOT', 'WING_ATTACK QUICK_ATTACK STEEL_WING AGILITY'),
                     ('ALAKAZAM', 'PSYCHIC_M RECOVER FIRE_PUNCH REFLECT'),
                     ('RHYDON', 'EARTHQUAKE ROCK_SLIDE THUNDERBOLT IRON_TAIL'),
                     ('EXEGGUTOR', 'PSYCHIC_M SOLARBEAM SUNNY_DAY SLEEP_POWDER'),
                     ('GYARADOS', 'HYDRO_PUMP DRAGONBREATH THUNDERBOLT RAIN_DANCE'),
                     ('ARCANINE', 'FLAMETHROWER EXTREMESPEED CRUNCH IRON_TAIL'), lv=(88, 88, 89, 90, 90, 92))),
 ('RED RED1', team(('ESPEON', 'PSYCHIC_M SHADOW_BALL MORNING_SUN BITE'),
                   ('SNORLAX', 'BODY_SLAM EARTHQUAKE REST SLEEP_TALK'),
                   ('VENUSAUR', 'SOLARBEAM SUNNY_DAY SLEEP_POWDER SYNTHESIS'),
                   ('CHARIZARD', 'FLAMETHROWER EARTHQUAKE WING_ATTACK BELLY_DRUM'),
                   ('BLASTOISE', 'SURF ICE_BEAM EARTHQUAKE RAPID_SPIN'),
                   ('PIKACHU', 'THUNDERBOLT QUICK_ATTACK THUNDER_WAVE IRON_TAIL'), lv=(95, 96, 97, 97, 97, 100))),
]
if __name__ == '__main__':
    out, bad = ['# Sets Kanto : champions (niveaux à 0 badge de Kanto, + 2 par badge en jeu), Blue, Red (générés par realiste_kanto_sets.py)'], 0
    for head, tm_team in T:
        assert len(tm_team) == 6, head
        cls = head.split()[0]
        for lv, sp, mvs in tm_team:
            lvm, egg, tm = legal(sp, lv); ok = set(lvm) | set(egg) | {x for x in tm if x in TM | OWN.get(cls, set())}
            for mv in mvs.split():
                if mv not in ok: bad += 1; print('ILLÉGAL', head, lv, sp, mv)
        out.append(head + ' | ' + ' | '.join(f'{lv} {sp}: ' + ', '.join(MV[m] for m in mvs.split()) for lv, sp, mvs in tm_team))
    if bad: sys.exit(f'{bad} attaque(s) illégale(s)')
    open('realiste_kanto_sets.txt', 'w', encoding='utf-8').write('\n'.join(out) + '\n')
    print(len(out) - 1, 'lignes, toutes les attaques légales')
