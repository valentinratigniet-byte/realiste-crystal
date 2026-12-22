# Revanches par téléphone (méthode validée le 22/12) : niveau selon l'étape qui débloque la revanche,
# thème de l'équipe d'origine, 4 Pokémon (5 après la Ligue), évolutions selon la règle du 22/12 (realiste_evolutions.LEVO).
# Génère les équipes (sans attaques) : python realiste_revanches.py [--fr]
import os; os.chdir(os.path.dirname(os.path.abspath(__file__)))  # chemins relatifs au dossier realiste/ du dépôt
import sys
from realiste_evolutions import LEVO
from realiste_sets import SPN
LV = {'G': 22, 'E': 30, 'O': 38, 'H': 41, 'R': 50, 'L': 60, 'K': 66}
ETAPE = {'G': 'vol Doublonville', 'E': 'vol Rosalia', 'O': 'vol Oliville/Irisia/Acajou/Lac Colère', 'H': 'Planque Rocket', 'R': 'Tour Radio / vol Ébènelle', 'L': 'Ligue battue', 'K': 'courant de Kanto'}
R = {  # dresseur : (4 Pokémon de base, 5e après la Ligue, [(constante, étape)])
 'YOUNGSTER JOEY': ('RATTATA PIDGEY NIDORAN_M RATTATA', 'SPEAROW', [('JOEY2', 'G'), ('JOEY3', 'O'), ('JOEY4', 'R'), ('JOEY5', 'L')]),
 'BUG_CATCHER WADE': ('CATERPIE WEEDLE LEDYBA SPINARAK', 'SCYTHER', [('WADE2', 'G'), ('WADE3', 'O'), ('WADE4', 'R'), ('WADE5', 'L')]),
 'FISHER RALPH': ('GOLDEEN QWILFISH POLIWAG MAGIKARP', 'REMORAID', [('RALPH2', 'E'), ('RALPH3', 'O'), ('RALPH4', 'L'), ('RALPH5', 'K')]),
 'PICNICKER LIZ': ('NIDORAN_F BELLSPROUT ODDISH NIDORAN_M', 'CLEFAIRY', [('LIZ2', 'E'), ('LIZ3', 'H'), ('LIZ4', 'R'), ('LIZ5', 'L')]),
 'HIKER ANTHONY': ('GEODUDE MACHOP CUBONE ONIX', 'RHYHORN', [('ANTHONY1', 'O'), ('ANTHONY3', 'R'), ('ANTHONY4', 'L'), ('ANTHONY5', 'K')]),
 'CAMPER TODD': ('GEODUDE PSYDUCK SANDSHREW SLUGMA', 'PHANPY', [('TODD2', 'O'), ('TODD3', 'R'), ('TODD4', 'L'), ('TODD5', 'K')]),
 'PICNICKER GINA': ('HOPPIP ODDISH SUNKERN BULBASAUR', 'TANGELA', [('GINA2', 'O'), ('GINA3', 'R'), ('GINA4', 'L'), ('GINA5', 'K')]),
 'BUG_CATCHER ARNIE': ('VENONAT SPINARAK PARAS YANMA', 'SCYTHER', [('ARNIE2', 'O'), ('ARNIE3', 'R'), ('ARNIE4', 'L'), ('ARNIE5', 'K')]),
 'SCHOOLBOY ALAN': ('NATU TANGELA WOOPER YANMA', 'GIRAFARIG', [('ALAN2', 'O'), ('ALAN3', 'R'), ('ALAN4', 'L'), ('ALAN5', 'K')]),
 'LASS DANA': ('PSYDUCK MARILL PIKACHU MAREEP', 'CHINCHOU', [('DANA2', 'O'), ('DANA3', 'R'), ('DANA4', 'L'), ('DANA5', 'K')]),
 'SCHOOLBOY CHAD': ('MR__MIME ABRA DROWZEE MAGNEMITE', 'PORYGON', [('CHAD2', 'O'), ('CHAD3', 'R'), ('CHAD4', 'L'), ('CHAD5', 'K')]),
 'SCHOOLBOY JACK': ('ODDISH GROWLITHE BELLSPROUT VOLTORB', 'MAGNEMITE', [('JACK2', 'O'), ('JACK3', 'R'), ('JACK4', 'L'), ('JACK5', 'K')]),
 'SAILOR HUEY': ('TENTACOOL KRABBY MACHOP POLIWAG', 'HORSEA', [('HUEY2', 'R'), ('HUEY3', 'L'), ('HUEY4', 'K')]),
 'FISHER TULLY': ('GOLDEEN CHINCHOU SHELLDER QWILFISH', 'POLIWAG', [('TULLY2', 'H'), ('TULLY3', 'L'), ('TULLY4', 'K')]),
 'POKEMANIAC BRENT': ('LICKITUNG PORYGON SLOWPOKE KANGASKHAN', 'CHANSEY', [('BRENT2', 'H'), ('BRENT3', 'L'), ('BRENT4', 'K')]),
 'PICNICKER TIFFANY': ('JIGGLYPUFF MAREEP SNUBBULL CLEFAIRY', 'TOGEPI', [('TIFFANY1', 'R'), ('TIFFANY2', 'L'), ('TIFFANY4', 'K')]),
 'BIRD_KEEPER VANCE': ('SPEAROW HOOTHOOT DODUO PIDGEY', 'FARFETCH_D', [('VANCE2', 'L'), ('VANCE3', 'K')]),
 'FISHER WILTON': ('REMORAID KRABBY MAGIKARP GOLDEEN', 'CHINCHOU', [('WILTON2', 'L'), ('WILTON3', 'K')]),
 'HIKER PARRY': ('DIGLETT ONIX GEODUDE SWINUB', 'PHANPY', [('PARRY1', 'L'), ('PARRY2', 'K')]),
 'PICNICKER ERIN': ('PIKACHU VULPIX GROWLITHE PONYTA', 'PONYTA', [('ERIN2', 'L'), ('ERIN3', 'K')]),
 'COOLTRAINERM GAVEN': ('VICTREEBEL KINGLER FLAREON SCIZOR', 'VILEPLUME', [('GAVEN1', 'L'), ('GAVEN2', 'K')]),
 'COOLTRAINERF BETH': ('NINETALES ARCANINE FLAREON RAPIDASH', 'MAGMAR', [('BETH2', 'L'), ('BETH3', 'K')]),
 'BIRD_KEEPER JOSE': ('PIDGEOT NOCTOWL DODRIO FARFETCH_D', 'FEAROW', [('JOSE1', 'L'), ('JOSE3', 'K')]),
 'COOLTRAINERF REENA': ('NIDOQUEEN NIDOKING STARMIE STARMIE', 'LAPRAS', [('REENA2', 'L'), ('REENA3', 'K')]),
}
def evo(sp, lv):
    while sp in LEVO and lv >= LEVO[sp][0]: sp = LEVO[sp][1]
    return sp
def teams():
    for who, (base, fifth, tiers) in R.items():
        c = who.split()[0]
        for const, e in tiers:
            lv = LV[e]; sp = base.split() + ([fifth] if e in 'LK' else [])
            lvs = [lv] * (len(sp) - 1) + [lv + 1]
            sp = sp[:-1] + [sp[-1]] if e in 'LK' else sp
            yield who, c, const, e, [(l, evo(s, l)) for l, s in zip(lvs, sp)]
if __name__ == '__main__':
    fr = '--fr' in sys.argv; cur = None
    for who, c, const, e, t in teams():
        if who != cur: print(f'\n{who}'); cur = who
        print(f'  {const:9} {ETAPE[e]:38}', ', '.join(f'{l} {SPN[s] if fr else s}' for l, s in t))
