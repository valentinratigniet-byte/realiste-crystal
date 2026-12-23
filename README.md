# Réaliste Crystal

[![CI](https://github.com/valentinratigniet-byte/realiste-crystal/actions/workflows/main.yml/badge.svg)](https://github.com/valentinratigniet-byte/realiste-crystal/actions/workflows/main.yml)

Une version **difficile** de *Pokémon Version Cristal* (version française), écrite en assembleur Game Boy Color à partir du désassemblage [pokecrystal-fr](https://github.com/qwilvove/pokecrystal-fr) (lui-même basé sur [pret/pokecrystal](https://github.com/pret/pokecrystal)).

🇬🇧 **English version**: branch [`english`](https://github.com/valentinratigniet-byte/realiste-crystal/tree/english) (same code, teams and tests, on pret/pokecrystal).

L'idée : un Cristal pensé pour le **Nuzlocke**, où chaque dresseur a une vraie équipe, une IA qui joue pour gagner, et où la difficulté suit la progression du joueur.

> **Aucune ROM n'est fournie dans ce dépôt**, ni ici ni dans la CI. Le code se compile en une ROM ; il faut posséder le jeu d'origine.

---

## Ce qui change

### Règles du défi : 4 choix au début de la partie

Au tout premier dialogue (ta mère, au rez-de-chaussée), le jeu affiche **« RÈGLES DU DÉFI RÉALISTE »** et pose 4 questions, **OUI** pour activer la règle, **NON** pour la désactiver. Le choix vaut pour toute la partie. Tout le reste de la difficulté (équipes, IA, sauvages, objets tenus, prix) s'applique dans tous les cas.

#### 1. Nuzlocke : une capture par zone, K.O. = perdu
| Si tu actives | Si tu désactives |
|---|---|
| **Seule la première rencontre sauvage d'une zone** peut être capturée (hautes herbes, pêche, Coup d'Boule). La règle commence dès que tu as des Poké Balls. Les rencontres fixes (Simularbre, Léviator rouge, légendaires…) restent libres. | Capture libre, partout. |
| Un Pokémon K.O. **n'est plus soigné** au Centre Pokémon, **ne peut pas être ranimé** (Rappel, Rappel Max, Cendre Sacrée sans effet) et **ne peut pas être déposé au PC** (il en ressortirait soigné). | Rappels, Centre et PC fonctionnent comme dans le jeu d'origine. |

> **Exemple** : sur la Route 30, tu rencontres d'abord un Roucool, que tu mets K.O. Le Wattouat que tu croises ensuite ne peut plus être capturé : le jeu affiche « Une seule capture par zone ! » et la Ball n'est pas utilisée. Plus tard, ton Héricendre tombe K.O. contre Albert : il reste à 0 PV pour le reste de la partie.
>
> **Clause des doublons** : si la première rencontre d'une zone est d'une famille que tu possèdes déjà **vivante** (dans l'équipe ou au PC), elle ne compte pas : le jeu affiche « Famille déjà capturée : cherche un autre POKéMON ! » et la prochaine rencontre de la zone reste ta chance de capture. Exemple : ton Pikachu est vivant au PC ; sur la Route 2, un Raichu apparaît en premier : il ne compte pas, le Pokémon suivant peut être capturé. Si ton Pikachu est K.O., le Raichu compte comme ta rencontre de zone.
>
> **Clause du chromatique** : un Pokémon chromatique (shiny) peut **toujours** être capturé, en plus de la capture de la zone, qu'il ne consomme pas.
>
> **Perdre = fin de la partie** : si toute ton équipe est K.O. (combat perdu, ou poison hors combat), le jeu affiche « Le défi NUZLOCKE s'arrête ici… », **efface la sauvegarde** et redémarre sur l'écran titre : il ne reste que Nouvelle partie. Même s'il te reste des Pokémon vivants au PC.

#### 2. Limite de niveau selon les badges
| Si tu actives | Si tu désactives |
|---|---|
| Au niveau de la limite, un Pokémon **ne gagne plus d'expérience** et le **Super Bonbon est refusé**. La limite monte avec les badges et certains combats clés. **Aucun Pokémon adverse ne dépasse la limite**, champions, rival et Red compris (ex. : le Roucoups d'Albert passe de 16 à 13). | Aucune limite (niveau 100). |

| Moment | Limite |
|---|---|
| Début → rival de Ville Griotte → Tour Chetiflor → Albert | 8 → 11 → 13 |
| Puits Ramoloss → Hector | 18 → 21 |
| Rival d'Écorcia → Blanche | 23 → 27 |
| Rival de la Tour Cendrée → Mortimer | 31 → 34 |
| Chuck / Jasmine / Frédo (ordre libre) | 40 (42 après Peter au Lac Colère), 44, 48 |
| Tour Radio → Sandra | 50 → 53 |
| Rival de la Route Victoire → Ligue | 57 → 62 |
| Kanto | 70 + 2 par badge de Kanto (86 avec les 8) |
| Après Blue → après Red | 92 → 100 |

> **Exemple** : avant Albert, la limite est à 13. Ton Germignon niveau 13 ne gagne plus d'expérience en battant des dresseurs : tu dois faire monter les autres membres de l'équipe. Une fois Albert battu, la limite passe à 18, puis à 21 après le Puits Ramoloss.

#### 3. Aucun objet en combat
| Si tu actives | Si tu désactives |
|---|---|
| En combat, **seules les Poké Balls** sont utilisables dans le Sac. Hors combat, tout s'utilise normalement (Potions, Rappels selon la règle 1…). | Tout le Sac s'utilise en combat, comme dans le jeu d'origine. |

> **Exemple** : contre Blanche, ton Pokémon est à 5 PV. Tu ne peux pas lui donner de Super Potion pendant le combat : il faut changer de Pokémon ou tenter le tout pour le tout. Après le combat, tu peux le soigner avec la même Super Potion.

#### 4. Style de combat DÉFINI imposé
| Si tu actives | Si tu désactives |
|---|---|
| Quand tu mets K.O. un Pokémon adverse, le jeu **ne te propose pas de changer** de Pokémon avant que le dresseur envoie le suivant. L'option est verrouillée sur DÉFINI. | Style CHOIX disponible dans les Options : le jeu annonce le prochain Pokémon adverse et te laisse changer gratuitement. |

> **Exemple** : tu mets K.O. le Roucool d'Albert. En DÉFINI, Albert envoie aussitôt son Hoothoot face à ton Pokémon actuel : pas de changement gratuit pour l'avantage de type.

### Autres règles (toujours actives)
- **4e page du résumé** (Start → POKéMON → STATS) : DV, EV (expérience de stat) et bonheur.
- **Expérience ×5** en combat sauvage et contre les dresseurs (pour suivre les limites de niveau sans farmer).
- Objets de soin deux fois plus chers en boutique.
- Course en maintenant B.

### Dresseurs
- **Toutes les équipes refaites** zone par zone, à la main : plus de 400 dresseurs, chacun avec ses 4 attaques.
- Les attaques respectent la progression : une CT n'est utilisée que si le joueur peut l'avoir avant le boss de la zone.
- **Albert et Hector : seulement des Restes**, sur leur Pokémon le plus fort.
- **Objets tenus seulement chez les boss avant le 4e badge** (champions, rival…), puis chez tous les dresseurs.
- **4 Pokémon minimum** à partir de la Tour Radio, **6 pour les boss** qui font monter la limite de niveau.
- **Équipes A/B/C** : après Mortimer, le joueur choisit l'ordre de 3 arènes ; chaque dresseur de ces zones a 3 équipes selon le nombre de ces badges déjà obtenus.
- Champions, Conseil des 4, rival, Blue et Red : **IV aléatoires**.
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
