# Réaliste Crystal

[![CI](https://github.com/valentinratigniet-byte/realiste-crystal/actions/workflows/main.yml/badge.svg)](https://github.com/valentinratigniet-byte/realiste-crystal/actions/workflows/main.yml)

Une version **difficile** de *Pokémon Version Cristal* (version française), écrite en assembleur Game Boy Color à partir du désassemblage [pokecrystal-fr](https://github.com/qwilvove/pokecrystal-fr) (lui-même basé sur [pret/pokecrystal](https://github.com/pret/pokecrystal)).

L'idée : un Cristal pensé pour le **Nuzlocke**, où chaque dresseur a une vraie équipe, une IA qui joue pour gagner, et où la difficulté suit la progression du joueur.

> **Aucune ROM n'est fournie dans ce dépôt**, ni ici ni dans la CI. Le code se compile en une ROM ; il faut posséder le jeu d'origine.

---

## Ce qui change

### Règles de la partie
- **Limite de niveau** selon les badges : au-delà, plus d'expérience ni de Super Bonbon.
- **Nuzlocke intégré** : une capture par zone (la première rencontre), un Pokémon K.O. est perdu, pas de soin au Centre pour lui.
- **Aucun objet en combat** pour le joueur, **mode Défini** imposé.
- Objets de soin deux fois plus chers ; course en maintenant B.

### Dresseurs
- **Toutes les équipes refaites** zone par zone, à la main : plus de 400 dresseurs, chacun avec ses 4 attaques.
- Les attaques respectent la progression : une CT n'est utilisée que si le joueur peut l'avoir avant le boss de la zone.
- **4 Pokémon minimum** à partir de la Tour Radio, **6 pour les boss** qui font monter la limite de niveau.
- **Équipes A/B/C** : après Mortimer, le joueur choisit l'ordre de 3 arènes ; chaque dresseur de ces zones a 3 équipes selon le nombre de ces badges déjà obtenus.
- Champions, Conseil des 4, rival, Blue et Red : **IV et EV parfaits**.
- **Objets tenus** par tous les dresseurs : objet fétiche (Ballelumière, Masse Os…), sinon l'objet le plus utile selon le Pokémon et ses attaques (Restes, Baie Menthe avec Repos, Lentilscope avec une attaque à critiques, objets de type…).

### IA de combat (inspirée de Run & Bun)
1. **Cherche le K.O.** : si une attaque met K.O., elle est jouée (les attaques prioritaires d'abord).
2. Préfère l'attaque qui fait **le plus de dégâts**.
3. **Change de Pokémon** quand aucune attaque n'est efficace et qu'un coéquipier fait mieux.
4. Après un K.O., envoie **le meilleur remplaçant** (le plus de dégâts sur le Pokémon du joueur).
5. **Ne se boost pas** quand le joueur peut la mettre K.O. ce tour-ci.

Plus le correctif d'un bug d'origine du jeu (`CheckTypeMatchup`) qui faussait toutes les vérifications de type de l'IA.

### Pokémon sauvages
- Tables refaites (25/20/15/15/10/10/5 %), niveaux calés sur chaque zone, pêche par canne dans toutes les zones.
- **Les 240 Pokémon non légendaires sont trouvables à l'état sauvage, à tous les stades d'évolution**, les 18 formes des starters à 10 %.
- Évolutions par échange remplacées par des évolutions par niveau.

### Kanto et fin du jeu
- Kanto suit les badges : **+2 niveaux par badge de Kanto** pour les dresseurs et les sauvages ; limite 70 + 2 par badge, 92 après Blue.
- À l'arrivée au Port de Carmin, le Prof. Chen offre un starter de Kanto.
- **Fin du jeu** : Red, puis **revanches des 16 champions au niveau 100** (un légendaire dans 10 des équipes), **Ligue au niveau 100**, et un dernier combat contre **Red avec Mewtwo, toute l'équipe au niveau 100**.

---

## Compilation

Il faut [rgbds](https://github.com/gbdev/rgbds) **1.0.3** (voir [INSTALL.md](INSTALL.md) pour l'environnement).

```sh
make crystal          # produit pokecrystal.gbc
```

Ou avec Docker, sans rien installer d'autre (archive Linux de rgbds 1.0.3 posée dans `realiste/rgbds-1.0.3.tar.xz`) :

```sh
docker run --rm --memory=2g -v "$PWD:/src" debian:bookworm sh /src/realiste/build_docker.sh
```

## Tests

Les tests exécutent **le vrai code de la ROM** dans l'émulateur [PyBoy](https://github.com/Baekalfen/PyBoy) (appel direct des routines du jeu), puis comparent avec les équipes écrites dans `realiste/*.txt`.

| Script | Ce qu'il vérifie |
|---|---|
| `realiste_test_cpu.py` | ~1 400 lectures d'équipe (A/B/C selon les badges, Kanto selon les badges, revanches, niveau 100), objets tenus, limites de niveau, bonus des sauvages |
| `realiste_test_ia.py` | Les 5 comportements de l'IA sur 15 situations de combat |
| `realiste_verif_variantes.py` | Cohérence des équipes A/B/C |
| `realiste_evolutions.py --dry` | Aucune équipe n'a un Pokémon qui aurait dû évoluer |
| `realiste_obtenables.py` | Tous les Pokémon non légendaires obtenables, et à l'état sauvage |

```sh
pip install pyboy==2.9.1
python realiste/realiste_test_cpu.py
```

La CI GitHub compile la ROM et lance tous ces tests à chaque push.

## Organisation

| Dossier | Contenu |
|---|---|
| `realiste/` | Scripts Python : écriture des équipes et des attaques dans l'assembleur, sauvages, objets, tests |
| `realiste/*.txt` | Les équipes, zone par zone (`CLASSE ID \| niveau ESPÈCE: attaque, …`) |
| `docs/realiste/` | Feuille de route détaillée, comparatif avec Crystal Legacy et Crystal Kaizo+, évolutions |
| `engine/battle/ai/` | IA de combat |
| `engine/battle/read_trainer_party.asm`, `realiste_variant.asm` | Chargement des équipes (A/B/C, Kanto, revanches, objets) |
| `data/trainers/`, `data/wild/` | Équipes et Pokémon sauvages |

Les modifications du jeu sont repérées dans le code par des commentaires `; Réaliste`.

## État

Toutes les zones, de Bourg Geon à la fin du jeu, sont faites et passent les tests automatiques. **Le test en partie réelle est en cours.**

## Crédits

- [pret/pokecrystal](https://github.com/pret/pokecrystal) — le désassemblage de Pokémon Cristal.
- [qwilvove/pokecrystal-fr](https://github.com/qwilvove/pokecrystal-fr) — la version française (README d'origine : [README_pokecrystal-fr.md](README_pokecrystal-fr.md)).
- [Pokémon Crystal Legacy](https://github.com/cRz-Shadows/Pokemon_Crystal_Legacy) — icônes du menu par espèce et animation de course, reprises de ce projet.
- Pokémon © Nintendo / Creatures / GAME FREAK. Projet de fan, sans but commercial.
