# Réaliste Crystal — feuille de route

Copie à part du Cristal français (pokecrystal-fr + correctifs evo), centrée sur la difficulté. Décidé le 20/12.
Source : ce dépôt (clone de pokecrystal-fr). Compilation :
voir le README (Docker : `realiste/build_docker.sh`)
(vérifier l'heure du .gbc : Docker éteint = rien de recompilé). La copie de base compile à l'identique de pokecrystal-fr.

## Règles en place (20/12, compile, PAS ENCORE TESTÉ EN JEU)
- Mode défini forcé (core.asm + option verrouillée sur DEFINI).
- Aucun objet en combat : Sac limité aux Balls (pack.asm) ; dresseurs sans objets (attributes.asm).
- DV parfaits (dvs.asm) + expérience de stats max (BossStatExp, move_mon.asm) : 16 champions, Conseil 4, Peter, rival, Red, Blue.
- IA des champions pour tous les dresseurs (attributes.asm).
- Dresseurs ordinaires et rival : niveaux +10 % (parties.asm).
- Limite de niveau selon les badges (RealisteLevelCap, home/pokedex_flags.asm) : plus d'expérience ni de Super Bonbon au-delà. Table à recaler sur les équipes définitives.
- Objets de soin : prix ×2.
- Nuzlocke : pas de soin au Centre ni de rappel pour un K.O. ; un K.O. ne va pas au PC ; une capture par zone (1re rencontre, herbes/pêche/Coup d'Boule, dès qu'on a des Balls ; rencontres fixes libres). Si toute l'équipe est K.O., le 1er Pokémon revient (sinon blocage).

## Règles de composition (décidées avec Valentin)
- Les dresseurs ordinaires restent au niveau de la limite ou en dessous ; les **boss de zone** (rival, Sage Joachim, chef des Sbires, champions…) peuvent la dépasser (21/12).
- Avant la Ligue : revanche obligatoire contre les 8 champions de Johto, équipes au niveau du Conseil 4 (à coder après les équipes).
- Limites de niveau : 8 (rival de Ville Griotte), 11 (Joachim), 13 (Albert) ; 18 (Puits Ramoloss), 21 (Hector) ; suite à fixer zone par zone.

## Attaques (21/12)
- 42 attaques passées aux puissances/précisions récentes (moves.asm, lignes « Réaliste : valeurs récentes ») ; hausses de précision seulement ; Lance-Flamme, Surf, Laser Glace, Tonnerre, Déflagration, Blizzard, Fatal-Foudre, Hydrocanon gardent leur puissance ; PP et types inchangés. Taillade plafonnée à 4x (fury_cutter.asm). Détail : ATTAQUES_COMPARAISON.md.

## Équipes faites
- Zones 1 à 3 (début -> Blanche) : équipes + sets validés par Valentin. Fichiers : Sources/realiste_zone1.txt, realiste_zone2.txt, realiste_zone3_sets.txt ; outils realiste_equipe.py, realiste_sets.py (attaques légales), realiste_sets_ecrire.py.
- Limites : 8 / 11 / 13 (Albert) ; 18 / 21 (Hector) ; 23 (rival d'Écorcia) / 27 (Blanche).

## Zones 5-7 : équipes A/B/C (21/12)
- Après Mortimer, Chuck / Jasmine / Frédo dans l'ordre choisi. Tous les dresseurs de ces zones ont 3 équipes : A (aucun des badges Tempête/Minéral/Glacier), B (1), C (2). Choix au chargement (RealisteTrainerVariant, engine/battle/read_trainer_party.asm ; liste data/trainers/realiste_variants.asm).
- Limites : A 40 puis 42 après Peter au Lac Colère (EVENT_DECIDED_TO_HELP_LANCE), B 44, C 48.
- CT : A = obtenables sans ces 3 badges ; B/C = + Dynamopoing, Queue de Fer, Vent Glace, Vol.
- Fait : Routes 38-39 + Phare (20 dresseurs) : realiste_zone5a.txt + realiste_zone5a_sets.py ; Jasmine : realiste_jasmine_sets.txt ; Routes 40-41 + Irisia + Chuck (20) : realiste_zone5b_gen.py + realiste_zone5b_sets.py (vérifie la légalité des attaques). Outils : realiste_variantes.py (B/C), realiste_sets_ecrire.py (CONST/B, CONST/C).
- Place : IA dans sa propre section ; équipes B/C dans "Realiste Trainer Parties" (data/trainers/realiste_parties.asm, sans nom), copiées à la volée dans sRealisteParty (SRAM banque 0, hors sauvegarde) puis lues comme l'équipe Mystery Gift. "Enemy Trainers" redescendu à 0x2CAB / 0x4000. Vérif : Sources/realiste_verif_variantes.py.
- Fait aussi : Route 42 + Mont Creuset (6, realiste_zone5c_*), Route 43 + Lac Colère (10, realiste_zone5d_*) ; Léviator rouge 40 / 44 / 48 selon les badges (RealisteRedGyaradosLevel, move_mon.asm). Intello Hugh (Mont Creuset 2F, Cascade) reporté à la zone de la Route de Glace.
- Fait aussi : Planque Rocket (11 sbires/scientifiques + 2 admins à 3 équipes distinctes, realiste_zone5e_*) ; pièges sauvages (Voltorbe/Racaillou/Smogo, 3 Électrode) 39 / 43 / 47 via RealisteBadgeLevel (ex RealisteRedGyaradosLevel). Admins : IV normaux (règle IV parfaits = champions, rival, Conseil 4, Red).
- Fait aussi : arène d'Acajou + Frédo (même 6 Pokémon, Vent Glace dans ses 3 équipes) et Route 44 (realiste_zone5f_*). 3 badges = équipe C (correctif RealisteTrainerVariant).
- Équipes des dresseurs des zones 5-7 : TERMINÉES le 21/12 (83 dresseurs A/B/C). Reportés : Intello Hugh (Mont Creuset 2F), revanches téléphoniques.
- Sauvages zones 5-7 FAITS le 21/12 : herbes niveau 35 (realiste_sauvages.py), surf/pêche/arbres/rochers (realiste_eau_z5.py, usage unique ; groupes FISHGROUP_R_Z5_SEA/FRESH 33/35/41, Léviator du Lac aux mêmes niveaux ; TREEMON_SET_R_ZONE5 33, R_ROCK5 35). En jeu : +4 niveaux par badge Tempête/Minéral/Glacier (2 au plus) sur les repères Route 38 → Route 44 (RealisteWildZoneBonus, appelé par herbes/surf, pêche, arbres/rochers).
- Reportés : Tourb'Îles et Mont Creuset 2F (avec la Route de Glace).
- Testé le 21/12 dans l'émulateur PyBoy (Sources/realiste_test_cpu.py, code de la ROM exécuté) : 640 lectures d'équipe A/B/C conformes (0 à 3 badges), limites 40/42/44/48, bonus des sauvages zones 5-7 (2 badges au plus, rien hors zone). À relancer après chaque modification.
- À faire : test en partie réelle (combats, affichage), il faut une sauvegarde vers Oliville.

## Zone 4 (21/12)
- Route 36 -> Mortimer : équipes + sets validés (Sources/realiste_zone4_sets.txt). Limites 31 jusqu'au rival de la Tour Cendrée (EVENT_REALISTE_BEAT_RIVAL3), puis 34. Simularbre niveau 30.
- Règle des sets : une CT/CS n'est utilisée que si elle est obtenable avant le boss de la zone (vérifié dans maps/ et data/items/marts.asm). Attaques apprises par Fantominus non évolué (B) acceptées.
- RealisteLevelCap déplacée hors de ROM0 (pleine) vers engine/pokemon/move_mon.asm, appelée par farcall (limite renvoyée dans b).

## Pokémon sauvages (21/12)
- Zones 1-3 refaites (herbe et grottes, 18 lieux) : Sources/realiste_sauvages.py ; table d'apparition 25/20/15/15/10/10/5 % (probabilities.asm) ; bonus de niveau aléatoire d'origine (+0 à +4) gardé volontairement.
- Pêche (Canne 12/18, Super Canne 30, Méga Canne 45 ; 4 groupes FISHGROUP_R_*), surf (28-32), rochers (25) et arbres (20) des zones 1-3 : Sources/realiste_eau.py (validé 21/12). Niveaux Super/Méga Canne, surf, rochers estimés : à recaler quand les limites des zones 4+ seront fixées.
- Le banc de Qwilfish (appel téléphonique) ne s'applique plus à la Route 32 (groupe Réaliste à la place).
- Reste : zones 4+.
- Comparatif Legacy / Kaizo : COMPARAISON_LEGACY_KAIZO.md (aucun des deux n'ajoute d'attaque ni d'animation).

## En cours
- Équipes des 16 champions, Conseil 4, Maître et Red : à composer AVEC Valentin. Brouillon : `EQUIPES_BROUILLON.md` (✚ = ajouts proposés).

## Confort (21/12)
- Course : maintenir B en marchant = vitesse du vélo + sprite de course de Crystal Legacy (état PLAYER_RUN), validée en jeu le 22/12.
- Icônes du menu Pokémon : une icône par espèce, avec sa couleur, reprises de Crystal Legacy (script Sources/realiste_port_icones.py ; fichiers d'avant dans Sources/realiste_sauvegarde_icones_avant).

## Zone 8 (22/12) : Tour Radio -> Sandra
- Une seule équipe par dresseur (les 3 badges du choix sont obtenus).
- Règle à partir d'ici : au moins 3 Pokémon par dresseur (4 minimum pour tous à partir de la zone 8b, 22/12) ; un boss qui fait monter la limite de niveau a toujours 6 Pokémon ; tous les Pokémon au stade final (sauf le Nosferalto du rival, qui évolue à la Route Victoire).
- Limites : 50 pendant la Tour Radio (jusqu'à EVENT_CLEARED_RADIO_TOWER), puis 53 jusqu'à Sandra. Cadres Rocket et rival : Pokémon le plus fort à 52 ; Sandra à 56 (IV/EV parfaits).
- Ordre : 8a Tour Radio + sous-sol + rival ; 8b Intello Hugh (Mont Creuset 2F) ; 8c arène d'Ébènelle + Sandra + Antre du Dragon ; 8d Route 45. Sauvages : Route de Glace, Tourb'Îles, Route 45, Antre (44-48).
- Route 46 (3 dresseurs niveaux 15-19, accessibles depuis la Route 29) : à rattacher à la zone 3.
- 8a FAIT le 22/12 : Tour Radio + sous-sol + rival (28 dresseurs, Sources/realiste_zone8a_sets.py), limite 50/53 (EVENT_CLEARED_RADIO_TOWER), testé dans PyBoy (668 lectures, limites OK).
- Évolutions (22/12) : les starters du rival évoluent désormais (fin de la règle « 2e stade »). Rétroactif sur toutes les équipes Réaliste : un Pokémon évolue s'il a le niveau de son évolution, dès 30 pour pierre et bonheur, dès 38 pour échange (Roche Royale, Peau Métal, Écaille Draco, Améliorator), si son set reste légal (59 + 32 évolutions ; exception : Nosferalto du rival). Script rejouable Sources/realiste_evolutions.py (--dry pour simuler) : À RELANCER après toute régénération d'équipes par un ancien script *_gen.py / *_sets.py.
- 8b-d FAIT le 22/12 : Hugh, arène d'Ébènelle + Sandra (6 Pokémon, top 56), Antre du Dragon, Route 45 (18 dresseurs, Sources/realiste_zone8b_sets.py) ; Tour Radio passée à 4 Pokémon minimum.
- Sauvages zone 8 FAITS le 22/12 : Route de Glace, Tourb'Îles, Mont Creuset 2F, Caverne Sombre côté Ébènelle, Route 45 (realiste_sauvages.py), surf/pêche/arbres (realiste_eau_z8.py, usage unique). Niveau de base 34 (Canne 32, Super 34, Méga 40, arbres 32) + 4 par badge Minéral/Tempête/Glacier, les 3 comptés (RealisteZone8Maps / RealisteBadgeLevel3, move_mon.asm) -> 46 avec les 3 badges. Testé dans PyBoy.
- Reste zone 8 : rien côté dresseurs ; revanches téléphoniques et Route 46 (zone 3) plus tard.

## Zone 9 (Routes 27/26, Route Victoire, Ligue) — équipes validées le 22/12
- Limites : 57 après Sandra jusqu'au rival de la Route Victoire (EVENT_REALISTE_BEAT_RIVAL5), puis 62 pour la Ligue.
- Route 27 (accessible en surfant dès le 4e badge) : équipes A/B/C selon le TOTAL des badges de Johto (A <= 6 : niv. 44-45, B = 7 : +6, C = 8 : +11), drapeau REALISTE_TOTAL_BADGES dans realiste_variants.asm.
- Route 26 : 54-56 ; rival : 6 Pokémon, top 59, Nostenfer ; Conseil 6 Pokémon (tops 63/64/65/66), Peter top 68.
- Sets écrits (Sources/realiste_zone9_sets.py, CT zone 8 + Dracosouffle, Lance-Soleil, Séisme) ; tests : 738 lectures d'équipe, 89 dresseurs à variantes, limites 57/62. Sets à faire valider par Valentin.
- Sets zone 9 validés le 22/12. Sauvages zone 9 FAITS le 22/12 (Sources/realiste_sauvages_z9.py, usage unique) : niveau 54 (Canne 52, Super 54, Méga 60, arbres 52) ; Route 27 -6 avec 7 badges, -12 avec 6 ou moins (RealisteRoute27Level) ; groupes de pêche FISHGROUP_R_Z9_SEA/FRESH, arbres TREEMON_SET_R_ZONE9. Testé dans PyBoy. ZONE 9 TERMINÉE.
- Suite : Route 46 (zone 3), revanches téléphoniques et des champions, Kanto / Red (après la Ligue), IA type Run & Bun, test en jeu par Valentin.

## Compléments du 22/12 (après la zone 9)
- Route 46 (zone 3) FAIT : Laurent, Erin, Edgar à 4 Pokémon, niv. 22-23 (Sources/realiste_route46_sets.py).
- Correction : le 1er combat de Gavin (Route 26), Parry (Route 45) et Anthony (Route 33) utilise GAVEN3 / PARRY3 / ANTHONY2, pas le n°1 ; blocs échangés dans parties.asm, fichiers de sets renommés.
- 15 dresseurs oubliés FAITS (Sources/realiste_oublies_sets.py) : Ruines d'Alpha + Caves Jumelles B1F (zone 4, niv. 29-30), Caves Jumelles B2F + île de la Route 34 (zones 5-7, A/B/C), 3 Sages de la Tour Ferraille (zone 8, niv. 51-52).
- Zarbi : niveau 12 (zone 2).
- Revanches par téléphone FAITES : 24 dresseurs, 76 combats (Sources/realiste_revanches.py pour les équipes, realiste_revanches_sets.py pour les attaques). Niveau selon l'étape qui débloque : vol Doublonville 22, Rosalia 30, Oliville/Irisia/Acajou/Lac Colère 38, Planque Rocket 41, Tour Radio/Ébènelle 50, Ligue 60, courant de Kanto 64 (provisoire). 4 Pokémon, 5 après la Ligue.
- Tests : 898 lectures d'équipe, tout est bon (zone 2 et revanches ajoutées au test).
- Suite décidée par Valentin : IA de combat type Run & Bun, puis Kanto / Red (+ revanches des champions à créer).

## IA de combat type Run & Bun (22/12, 5 changements validés et faits)
1. Recherche du K.O. (RealisteKillPass, engine/battle/ai/scoring.asm) : si une attaque met K.O. au jet bas (~84 %), seules ces attaques restent ; prioritaires (Vive-Attaque, Mach Punch, Vitesse Extrême) d'abord.
2. Plus forts dégâts : les autres attaques offensives +3 au lieu de +1 (AI_Aggressive).
3. Changement calculé (RealisteOffensiveSwitch, switch.asm + items.asm) : aucune attaque au moins normalement efficace et un coéquipier fait mieux -> change, une fois par Pokémon (wRealisteSwitchedOut).
   + correctif pret du bug d'origine « AI makes a false assumption about CheckTypeMatchup » (toutes les vérifications de type de l'IA étaient fausses).
4. Remplaçant après K.O. (RealisteBestReplacement, appelé par FindMonInOTPartyToSwitchIntoBattle) : le plus de dégâts au Pokémon du joueur.
5. Pas de boost si menacé (RealisteSetupGuard) : si une attaque du joueur peut mettre K.O. ce tour, boosts +10.
- Tests : Sources/realiste_test_ia.py (15 cas, tout est bon) + realiste_test_cpu.py.

## Kanto (après la Ligue) — commencé le 22/12
- Niveaux validés : + 2 par badge de Kanto pour les dresseurs de Kanto (repères Bourg Palette -> Route 22 ; RealisteKantoLevel, read_trainer_party.asm), les sauvages de Kanto (RealisteWildZoneBonus) et les revanches par téléphone « courant de Kanto » (base 66, table RealisteKantoRematches).
- Limite : 70 + 2 par badge de Kanto (86 avec les 8), 92 après Blue (EVENT_BEAT_BLUE).
- Champions de Kanto FAITS (Sources/realiste_kanto_sets.py) : 6 Pokémon au stade final, niveaux 66-70 avec 0 badge de Kanto (+2 par badge, donc top 84 pour le 8e). Blue fixe 88-92, Red fixe 95-100 (Pikachu gardé, exception dans realiste_evolutions.py). CT : zone 9 + CT de Kanto + tuteur (Lance-Flamme, Tonnerre, Laser Glace) ; Giga-Sangsue réservée à Érika, Toxik à Jeannine.
- Tests : 955 lectures d'équipe (Kanto avec 0/1/3/7 badges, revanches Kanto), limites Kanto, sauvages Kanto : tout est bon.
- Sets des champions validés. 94 dresseurs de Kanto FAITS (4 Pokémon au stade final, 60/60/61/62 à 0 badge de Kanto ; Sources/realiste_kanto_dresseurs_sets.py).
- Sauvages de Kanto FAITS (Sources/realiste_sauvages_kanto.py, usage unique) : stade final, niveau 58 (+2 par badge de Kanto) ; pêche FISHGROUP_R_KANTO_SEA/FRESH (56/58/64) ; Route 28 + Mont Argenté fixes 86-90 (FISHGROUP_R_SILVER). Kanto n'a pas d'arbres ni de rochers.
- Correction : TrainerClassAttributes (read_trainer_attributes.asm) remis dans la section de l'IA (« Enemy Trainers AI ») : l'IA lisait les drapeaux changement/objets dans la mauvaise banque depuis la séparation ; libère aussi la place des équipes.
- Tests : 1 331 lectures d'équipe, IA 15/15, tout est bon.
- Reste : dresseurs du Mont Argenté (aucun hors Red), revanches des champions de Johto (à créer), test en jeu.

## Revanches après Red (22/12)
- Red : 6 Pokémon niveau 100, Mewtwo à la place de Mentali ; EVENT_REALISTE_BEAT_RED posé après sa défaite ; limite 100 ensuite.
- 16 champions + Peter : revanche niveau 100 (6 Pokémon, stade final, IV/EV parfaits) en reparlant au champion dans son arène après Red (oui/non, à volonté) ; Peter niveau 100 à la Ligue après Red (LancesRoom).
- Légendaires : Albert Lugia, Hector Celebi, Mortimer Ho-Oh, Jasmine Raikou, Frédo Artikodin, Sandra Suicune, Pierre Entei, Major Bob Électhor, Morgane Mew, Auguste Sulfura, Red Mewtwo.
- Fichiers : Sources/realiste_revanches_champions_sets.py (équipes + attaques, Red compris) puis realiste_revanches_far.py (range les 17 revanches dans RealisteParties, table RealisteFarParties ; parties.asm ne garde que le nom). NE PAS passer ces 17 revanches par realiste_sets_ecrire.py (la banque d'origine déborde).
- Les niveaux >= 100 ne prennent jamais le bonus de Kanto (RealisteKantoLevel).
- Fin du jeu (22/12) : Red n°1 (95-100, Mentali) -> 16 revanches (EVENT_REALISTE_REMATCH_*) -> Ligue niveau 100 (Conseil WILL2/KOGA2/BRUNO2/KAREN2 + Peter LANCE2, EVENT_REALISTE_BEAT_LEAGUE100) -> Red n°2 (RED2, Mewtwo, niveau 100, EVENT_REALISTE_BEAT_RED_FINAL). Avant, Red dit seulement « (Bats les 16 champions et la LIGUE niveau 100.) ».
- Place : le choix d'équipe (RealisteTrainerVariant + tables) est sorti de la banque « Enemy Trainers » vers « Realiste Trainer Parties » (engine/battle/realiste_variant.asm, appelé par farcall).
- Tests : 1 353 lectures d'équipe, tout est bon. Reste : objets tenus (règle proposée), test en jeu.

## Objets tenus des dresseurs (22/12)
- Règle validée par Valentin : objet fétiche à 100 % (Ballelumière, Masse Os, Bâton, Poudre Métal) ; Leveinard : Restes, toujours, sinon l'objet le plus utile.
- Par espèce (Sources/realiste_objets.py -> data/trainers/realiste_held_items.asm) : rapide et offensif -> objet de son type offensif ; lent, offensif et peu de PV -> Vive Griffe ; sinon Restes.
- Selon les attaques (RealisteGiveHeldItem, realiste_variant.asm, appelé par TrainerType1/2) : Repos -> Baie Menthe, Reflet/Lilliput -> Poudre Claire, attaque à critiques élevés -> Lentilscope (jamais à la place d'un fétiche).
- Tous les dresseurs (A/B/C, revanches, Red), jamais les sauvages. Tests : 1 387 lectures, tout est bon.

## Pokémon obtenables (22/12)
- Sources/realiste_obtenables.py : 231/240 hors légendaires dans les données (sauvages, pêche, arbres, cadeaux, échanges, Œuf Étrange, évolutions, œufs).
- 22/12 : 240/240. Sauvages ajoutés : Germignon Route 36 (niv. 7, 5 %), Héricendre Route 31 (niv. 6, 10 %), Kaiminus Route 32 (niv. 12, 5 %), Rhinocorne Route 45 (niv. 34, 10 %), Florizarre Route 24 et Dracaufeu Route 3 (niv. 58, 5 %), Tortank surf Routes 19-20 (niv. 58, 10 %).
- Cadeau : 1re arrivée au Port de Carmin, le PROF. CHEN offre 1 starter de Kanto au choix, forme de base niveau 58 (EVENT_REALISTE_KANTO_STARTER).
- 22/12 (validé) : TOUS les stades de tous les non-légendaires apparaissent à l'état sauvage, starters (3 stades × 6) tous à 10 % ; placement dans Sources/realiste_tous_stades.py (rejouable, refuse de faire disparaître une espèce) ; contrôle : realiste_obtenables.py (« jamais à l'état sauvage : [] »).

## Ajouts du 23/12 (faits, testés, envoyés sur GitHub)
- Règles au choix en début de partie (Nuzlocke, limite de niveau, objets en combat, style Défini) ; dépôt public + branche `english` (CI verte).
- Nuzlocke : clause des doublons (famille vivante en équipe/PC → rencontre non comptée), clause du chromatique (toujours capturable, zone non consommée), défaite = fin de la partie (sauvegarde effacée, règle stricte même avec des Pokémon au PC).
- Expérience ×5 (sauvages et dresseurs, en plus du ×1,5 des dresseurs).
- Objets tenus : seulement chez les boss avant le 4e badge ; Albert et Hector : seulement des Restes, sur le 6e Pokémon.
- Limite de niveau appliquée aux adversaires, champions, Blue et Red compris (RealisteKantoLevel, .done).
- Boss : EV au maximum retirés (ils donnaient des PV au-dessus du maximum, barre de PV cassée) ; DV aléatoires (GetTrainerDVs 0/0 = Random, LoadEnemyMon relit les DV de l'équipe adverse). Remplace « IV/EV parfaits » plus haut.
- Résumé : 4e page DV, EV (expérience de stat) et bonheur.
- Tests : 1 399 lectures d'équipe, IA 15/15, tout est bon (FR et EN).

## À finir
1. **Test en partie réelle** (partie de Valentin lancée le 23/12) : rien n'a encore été joué au-delà du début. À vérifier en jouant :
   - barre de PV des boss droite dès le début du combat (correctif du 23/12 non vu en jeu) ;
   - difficulté d'Albert et d'Hector après les baisses du 23/12 (niveau 13, Restes seules, DV aléatoires) ;
   - fin de partie Nuzlocke (message, sauvegarde effacée, retour à l'écran titre) : jamais testée, les tests automatiques ne peuvent pas redémarrer la console ;
   - clauses des doublons et du chromatique en vraie capture ;
   - équipes A/B/C des zones 5-7 (sauvegarde vers Oliville), IA Run & Bun, Kanto, fin du jeu niveau 100.
2. **Ajuster la difficulté** selon les retours de Valentin, arène par arène.
3. **Captures d'écran** pour les README (mGBA, F12) : écran titre, règles de départ, 4e page du résumé, un combat de boss.
4. **Version anglaise** : aucun test en jeu (seulement les tests automatiques et la CI).
