# Réaliste Crystal (English)

[![CI](https://github.com/valentinratigniet-byte/realiste-crystal/actions/workflows/main.yml/badge.svg?branch=english)](https://github.com/valentinratigniet-byte/realiste-crystal/actions/workflows/main.yml?query=branch%3Aenglish)

A **hard** version of *Pokémon Crystal*, written in Game Boy Color assembly on top of the [pret/pokecrystal](https://github.com/pret/pokecrystal) disassembly.
This is the **English** branch; the French version lives on [`master`](https://github.com/valentinratigniet-byte/realiste-crystal) (based on [pokecrystal-fr](https://github.com/qwilvove/pokecrystal-fr)). Both share the same code, teams and tests.

The idea: a Crystal built for **Nuzlocke** runs, where every trainer has a real team, the AI plays to win, and the difficulty follows the player's progress.

> **No ROM is provided in this repository**, neither here nor in CI. The code builds into a ROM; you need to own the original game.

---

## What changes

### Challenge rules: 4 choices at the start of the game

At the very first dialogue (your mom, downstairs), the game shows **"REALISTE CHALLENGE RULES."** and asks 4 questions: **YES** turns the rule on, **NO** turns it off. The choice lasts for the whole game. Everything else (teams, AI, wild Pokémon, held items, prices) applies either way.

#### 1. Nuzlocke: one catch per area, fainted = gone
| If on | If off |
|---|---|
| **Only the first wild encounter of an area** can be caught (tall grass, fishing, Headbutt). The rule starts once you have Poké Balls. Static encounters (Sudowoodo, red Gyarados, legendaries…) stay free. | Catch freely, anywhere. |
| A fainted Pokémon is **not healed** at the Pokémon Center, **cannot be revived** (Revive, Max Revive, Sacred Ash have no effect) and **cannot be deposited in the PC** (it would come back healed). | Revives, Center and PC work as in the original game. |

> **Example**: on Route 30 you first meet a Pidgey and knock it out. The Mareep you meet next cannot be caught: the game says "Only one catch per area!" and the Ball is not used. Later, your Cyndaquil faints against Falkner: it stays at 0 HP for the rest of the game.
>
> **Dupes clause**: if the first encounter of an area belongs to a family you already own **alive** (in your party or in the PC), it doesn't count: the game says "Family already caught: find another POKéMON!" and the next encounter in that area is still your catch. Example: your Pikachu is alive in the PC; on Route 2 a Raichu shows up first: it doesn't count, the next Pokémon can be caught. If your Pikachu has fainted, the Raichu counts as your area encounter.
>
> **Shiny clause**: a shiny Pokémon can **always** be caught, on top of the area's catch, which it doesn't use up.
>
> **Losing = game over**: if your whole team faints (lost battle, or poison outside battle), the game says "The NUZLOCKE run ends here…", **erases the save file** and restarts on the title screen: only New Game is left. Even if you still have living Pokémon in the PC.

#### 2. Level cap based on badges
| If on | If off |
|---|---|
| At the cap, a Pokémon **gains no more experience** and **Rare Candy is refused**. The cap rises with badges and some key battles. **No opposing Pokémon goes above the cap**, Gym Leaders, rival and Red included (e.g. Falkner's Pidgeotto goes from 16 to 13). | No cap (level 100). |

| When | Cap |
|---|---|
| Start → Cherrygrove rival → Sprout Tower → Falkner | 8 → 11 → 13 |
| Slowpoke Well → Bugsy | 18 → 21 |
| Azalea rival → Whitney | 23 → 27 |
| Burned Tower rival → Morty | 31 → 34 |
| Chuck / Jasmine / Pryce (any order) | 40 (42 after Lance at the Lake of Rage), 44, 48 |
| Radio Tower → Clair | 50 → 53 |
| Victory Road rival → League | 57 → 62 |
| Kanto | 70 + 2 per Kanto badge (86 with all 8) |
| After Blue → after Red | 92 → 100 |

> **Example**: before Falkner the cap is 13. Your level 13 Chikorita no longer gains experience from trainers: you have to train the rest of your team. Once Falkner is beaten the cap goes up to 18, then 21 after the Slowpoke Well.

#### 3. No items in battle
| If on | If off |
|---|---|
| In battle, **only Poké Balls** can be used from the Pack. Outside battle everything works normally (Potions, Revives depending on rule 1…). | The whole Pack can be used in battle, as in the original game. |

> **Example**: against Whitney your Pokémon is at 5 HP. You cannot give it a Super Potion during the battle: switch out or go all in. After the battle you can heal it with that same Super Potion.

#### 4. SET battle style forced
| If on | If off |
|---|---|
| When you knock out an opposing Pokémon, the game **does not offer you to switch** before the trainer sends the next one. The option is locked on SET. | SHIFT style available in the Options: the game tells you the next opposing Pokémon and lets you switch for free. |

> **Example**: you knock out Falkner's Pidgey. In SET style, Falkner sends his Hoothoot right away against your current Pokémon: no free switch for a type advantage.

### Other rules (always on)
- **4th summary page** (Start → POKéMON → STATS): DVs, EVs (stat experience) and happiness.
- **Experience ×5** from wild and trainer battles (to keep up with the level caps without grinding).
- Healing items cost twice as much in shops.
- Run by holding B.

### Trainers
- **Every team rebuilt** area by area, by hand: over 400 trainers, each Pokémon with its 4 moves.
- Moves follow the progression: a TM is only used if the player can get it before the area's boss.
- **Falkner and Bugsy: Leftovers only**, on their strongest Pokémon.
- **Held items only for bosses before the 4th badge** (Gym Leaders, rival…), then for every trainer.
- **At least 4 Pokémon** from the Radio Tower on, **6 for bosses** that raise the level cap.
- **A/B/C teams**: after Morty you choose the order of 3 gyms; every trainer in those areas has 3 teams depending on how many of those badges you already have.
- Gym Leaders, Elite Four, rival, Blue and Red: **random IVs**.
- **Held items** for every trainer: the signature item (Light Ball, Thick Club…), otherwise the most useful item for that Pokémon and its moves (Leftovers, Mint Berry with Rest, Scope Lens with a high-critical move, type-boosting items…).

### Battle AI (inspired by Run & Bun)
1. **Goes for the KO**: if a move knocks you out, it is used (priority moves first).
2. Prefers the move that does **the most damage**.
3. **Switches** when none of its moves is effective and a teammate does better.
4. After a KO, sends **the best replacement** (the most damage against your Pokémon).
5. **Doesn't set up** when you can knock it out this turn.

Plus a fix for an original game bug (`CheckTypeMatchup`) that made every AI type check wrong.

### Wild Pokémon
- Rebuilt tables (25/20/15/15/10/10/5 %), levels matched to each area, all rods in every area.
- **All 240 non-legendary Pokémon can be found in the wild, at every evolution stage**, the 18 starter forms at 10 %.
- Trade evolutions replaced by level evolutions.

### Kanto and endgame
- Kanto follows your badges: **+2 levels per Kanto badge** for trainers and wild Pokémon; cap 70 + 2 per badge, 92 after Blue.
- When you arrive at Vermilion Port, Prof. Oak gives you a Kanto starter.
- **Endgame**: Red, then **level 100 rematches with all 16 Gym Leaders** (a legendary in 10 of the teams), a **level 100 League**, and a last battle against **Red with Mewtwo, whole team at level 100**.

---

## Building

You need [rgbds](https://github.com/gbdev/rgbds) **1.0.3** (see [INSTALL.md](INSTALL.md) for the environment).

```sh
make crystal          # builds pokecrystal.gbc
```

Or with Docker, nothing else to install (Linux rgbds 1.0.3 archive placed in `realiste/rgbds-1.0.3.tar.xz`):

```sh
docker run --rm --memory=2g -v "$PWD:/src" debian:bookworm sh /src/realiste/build_docker.sh
```

## Tests

The tests run **the ROM's real code** in the [PyBoy](https://github.com/Baekalfen/PyBoy) emulator (calling the game's routines directly), then compare with the teams written in `realiste/*.txt`.

| Script | What it checks |
|---|---|
| `realiste_test_cpu.py` | ~1,400 team reads (A/B/C by badges, Kanto by badges, rematches, level 100), held items, level caps, wild level bonus |
| `realiste_test_ia.py` | The 5 AI behaviours on 15 battle situations |
| `realiste_verif_variantes.py` | Consistency of the A/B/C teams |
| `realiste_evolutions.py --dry` | No team has a Pokémon that should have evolved |
| `realiste_obtenables.py` | Every non-legendary Pokémon obtainable, and found in the wild |

```sh
pip install pyboy==2.9.1
python realiste/realiste_test_cpu.py
```

GitHub CI builds the ROM and runs all these tests on every push.

## Layout

| Folder | Contents |
|---|---|
| `realiste/` | Python scripts (in French): writing teams and moves into the assembly, wild Pokémon, items, tests |
| `realiste/*.txt` | Teams, area by area (`CLASS ID \| level SPECIES: move, …`, French move names; `noms_fr_*.asm` keeps the French names so the scripts read them on this branch) |
| `docs/realiste/` | Detailed roadmap (French), comparison with Crystal Legacy and Crystal Kaizo+, evolutions |
| `engine/battle/ai/` | Battle AI |
| `engine/battle/read_trainer_party.asm`, `realiste_variant.asm` | Team loading (A/B/C, Kanto, rematches, held items) |
| `data/trainers/`, `data/wild/` | Teams and wild Pokémon |

Game changes are marked in the code with `; Réaliste` comments.

## Status

Every area, from New Bark Town to the endgame, is done and passes the automated tests. **Real playtesting is in progress** (on the French version first).

## Credits

- [pret/pokecrystal](https://github.com/pret/pokecrystal): the Pokémon Crystal disassembly.
- [qwilvove/pokecrystal-fr](https://github.com/qwilvove/pokecrystal-fr): the French version the project started from.
- [Pokémon Crystal Legacy](https://github.com/cRz-Shadows/Pokemon_Crystal_Legacy): per-species party menu icons and the running animation come from this project.
- Pokémon © Nintendo / Creatures / GAME FREAK. Fan project, non-commercial.
