INCLUDE "data/trainers/party_pointers.asm"

Trainers:
; Réaliste Crystal : champions à 6 Pokémon (lignes « ; Réaliste »), autres dresseurs +10 % de niveau
; Trainer data structure:
; - db "NAME@", TRAINERTYPE_* constant
; - 1 to 6 Pokémon:
;    * for TRAINERTYPE_NORMAL:     db level, species
;    * for TRAINERTYPE_MOVES:      db level, species, 4 moves
;    * for TRAINERTYPE_ITEM:       db level, species, item
;    * for TRAINERTYPE_ITEM_MOVES: db level, species, item, 4 moves
; - db -1 ; end

FalknerGroup:
	; FALKNER (1)
	db "FALKNER@", TRAINERTYPE_MOVES
	db 13, PIDGEY,     WING_ATTACK, MUD_SLAP, SAND_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db 13, HOOTHOOT,   WING_ATTACK, FAINT_ATTACK, SUPERSONIC, FORESIGHT ; Réaliste (Valentin)
	db 13, NATU,       NIGHT_SHADE, PECK, QUICK_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db 13, ZUBAT,      BITE, LEECH_LIFE, SUPERSONIC, QUICK_ATTACK ; Réaliste (Valentin)
	db 13, SPEAROW,    FURY_ATTACK, QUICK_ATTACK, FAINT_ATTACK, LEER ; Réaliste (Valentin)
	db 16, PIDGEOTTO,  WING_ATTACK, MUD_SLAP, FAINT_ATTACK, SAND_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; FALKNER (2) ; Réaliste : revanche après Red
	db "FALKNER@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

WhitneyGroup:
	; WHITNEY (1)
	db "WHITNEY@", TRAINERTYPE_MOVES
	db 27, CLEFAIRY,   DOUBLESLAP, ENCORE, MINIMIZE, SWEET_KISS ; Réaliste (Valentin)
	db 27, JIGGLYPUFF, SING, ROLLOUT, DEFENSE_CURL, DOUBLESLAP ; Réaliste (Valentin)
	db 27, GRANBULL,   BITE, ROAR, SCARY_FACE, LICK ; Réaliste (Valentin)
	db 27, TEDDIURSA,  FURY_SWIPES, FAINT_ATTACK, METAL_CLAW, LICK ; Réaliste (Valentin)
	db 27, FURRET,     FURY_SWIPES, QUICK_ATTACK, SLAM, DEFENSE_CURL ; Réaliste (Valentin)
	db 29, MILTANK,    ROLLOUT, STOMP, MILK_DRINK, DEFENSE_CURL ; Réaliste (Valentin)
	db -1 ; end

	; WHITNEY (2) ; Réaliste : revanche après Red
	db "WHITNEY@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

BugsyGroup:
	; BUGSY (1)
	db "BUGSY@", TRAINERTYPE_MOVES
	db 21, LEDIAN,     COMET_PUNCH, PSYBEAM, SUPERSONIC, LIGHT_SCREEN ; Réaliste (Valentin)
	db 21, SPINARAK,   NIGHT_SHADE, POISON_STING, CONSTRICT, SCARY_FACE ; Réaliste (Valentin)
	db 21, PARAS,      STUN_SPORE, LEECH_LIFE, SCRATCH, POISONPOWDER ; Réaliste (Valentin)
	db 21, BUTTERFREE, CONFUSION, SLEEP_POWDER, STUN_SPORE, SUPERSONIC ; Réaliste (Valentin)
	db 21, BEEDRILL,   TWINEEDLE, FURY_ATTACK, FOCUS_ENERGY, POISON_STING ; Réaliste (Valentin)
	db 23, SCYTHER,    FURY_CUTTER, QUICK_ATTACK, PURSUIT, FOCUS_ENERGY ; Réaliste (Valentin)
	db -1 ; end

	; BUGSY (2) ; Réaliste : revanche après Red
	db "BUGSY@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

MortyGroup:
	; MORTY (1)
	db "MORTY@", TRAINERTYPE_MOVES
	db 34, MISDREAVUS, PSYBEAM, CONFUSE_RAY, SHADOW_BALL, DESTINY_BOND ; Réaliste (Valentin)
	db 34, HAUNTER,    HYPNOSIS, NIGHTMARE, NIGHT_SHADE, CONFUSE_RAY ; Réaliste (Valentin)
	db 34, STANTLER,   STOMP, HYPNOSIS, BITE, LIGHT_SCREEN ; Réaliste (Valentin)
	db 34, NOCTOWL,    HYPNOSIS, CONFUSION, WING_ATTACK, REFLECT ; Réaliste (Valentin)
	db 35, HAUNTER,    MEAN_LOOK, PERISH_SONG, ENDURE, SHADOW_BALL ; Réaliste (Valentin)
	db 37, GENGAR,     HYPNOSIS, DREAM_EATER, THUNDERPUNCH, DESTINY_BOND ; Réaliste (Valentin)
	db -1 ; end

	; MORTY (2) ; Réaliste : revanche après Red
	db "MORTY@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

PryceGroup:
	; PRYCE (1)
	db "PRYCE@", TRAINERTYPE_NORMAL
	db 43, DEWGONG ; Réaliste (Valentin)
	db 43, CLOYSTER ; Réaliste (Valentin)
	db 43, JYNX ; Réaliste (Valentin)
	db 43, SNEASEL ; Réaliste (Valentin)
	db 44, LAPRAS ; Réaliste (Valentin)
	db 45, PILOSWINE ; Réaliste (Valentin)
	db -1 ; end

	; PRYCE (2) ; Réaliste : revanche après Red
	db "PRYCE@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

JasmineGroup:
	; JASMINE (1)
	db "JASMINE@", TRAINERTYPE_MOVES
	db 41, MAGNETON,   THUNDER, THUNDER_WAVE, TRI_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 41, SKARMORY,   DRILL_PECK, AGILITY, SAND_ATTACK, DETECT ; Réaliste (Valentin)
	db 41, FORRETRESS, DEFENSE_CURL, ROLLOUT, EXPLOSION, PROTECT ; Réaliste (Valentin)
	db 41, AMPHAROS,   THUNDERBOLT, COTTON_SPORE, IRON_TAIL, LIGHT_SCREEN ; Réaliste (Valentin)
	db 42, SCIZOR,     SWORDS_DANCE, METAL_CLAW, WING_ATTACK, AGILITY ; Réaliste (Valentin)
	db 43, STEELIX,    IRON_TAIL, DIG, SANDSTORM, ROCK_SLIDE ; Réaliste (Valentin)
	db -1 ; end

	; JASMINE (2) ; Réaliste : revanche après Red
	db "JASMINE@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

ChuckGroup:
	; CHUCK (1)
	db "CHUCK@", TRAINERTYPE_MOVES
	db 41, PRIMEAPE,   CROSS_CHOP, SEISMIC_TOSS, DIG, THUNDERPUNCH ; Réaliste (Valentin)
	db 41, HITMONLEE,  MIND_READER, HI_JUMP_KICK, ROLLING_KICK, MUD_SLAP ; Réaliste (Valentin)
	db 41, HITMONCHAN, MACH_PUNCH, FIRE_PUNCH, ICE_PUNCH, THUNDERPUNCH ; Réaliste (Valentin)
	db 41, HITMONTOP,  AGILITY, COUNTER, RAPID_SPIN, ROLLING_KICK ; Réaliste (Valentin)
	db 42, HERACROSS,  ENDURE, TAKE_DOWN, FURY_ATTACK, ROCK_SMASH ; Réaliste (Valentin)
	db 43, POLIWRATH,  HYPNOSIS, MIND_READER, SUBMISSION, SURF ; Réaliste (Valentin)
	db -1 ; end

	; CHUCK (2) ; Réaliste : revanche après Red
	db "CHUCK@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

ClairGroup:
	; CLAIR (1)
	db "CLAIR@", TRAINERTYPE_MOVES
	db 53, DRAGONAIR,  THUNDER_WAVE, SURF, SLAM, DRAGONBREATH ; Réaliste (Valentin)
	db 54, GYARADOS,   WATERFALL, BITE, THUNDER, DRAGONBREATH ; Réaliste (Valentin)
	db 54, AERODACTYL, WING_ATTACK, ANCIENTPOWER, FIRE_BLAST, AGILITY ; Réaliste (Valentin)
	db 55, KINGDRA,    HYDRO_PUMP, DRAGONBREATH, BLIZZARD, AGILITY ; Réaliste (Valentin)
	db 55, DRAGONITE,  OUTRAGE, THUNDER, FIRE_BLAST, THUNDER_WAVE ; Réaliste (Valentin)
	db 56, KINGDRA,    SURF, DRAGONBREATH, ICY_WIND, REST ; Réaliste (Valentin)
	db -1 ; end

	; CLAIR (2) ; Réaliste : revanche après Red
	db "CLAIR@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

Rival1Group:
	; RIVAL1 (1)
	db "?@", TRAINERTYPE_MOVES
	db  6, PIDGEY,     TACKLE, SAND_ATTACK, PURSUIT, MUD_SLAP ; Réaliste (Valentin)
	db  8, CHIKORITA,  RAZOR_LEAF, LEECH_SEED, TACKLE, GROWL ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (2)
	db "?@", TRAINERTYPE_MOVES
	db  6, PIDGEY,     TACKLE, SAND_ATTACK, PURSUIT, MUD_SLAP ; Réaliste (Valentin)
	db  8, CYNDAQUIL,  QUICK_ATTACK, TACKLE, SMOKESCREEN, LEER ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (3)
	db "?@", TRAINERTYPE_MOVES
	db  6, PIDGEY,     TACKLE, SAND_ATTACK, PURSUIT, MUD_SLAP ; Réaliste (Valentin)
	db  8, TOTODILE,   SCRATCH, RAGE, ANCIENTPOWER, LEER ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (4)
	db "?@", TRAINERTYPE_MOVES
	db 21, GASTLY,     LICK, HYPNOSIS, CURSE, NIGHT_SHADE ; Réaliste (Valentin)
	db 22, GOLBAT,      BITE, CONFUSE_RAY, LEECH_LIFE, QUICK_ATTACK ; Réaliste (Valentin)
	db 22, MAGNEMITE,  THUNDERSHOCK, SONICBOOM, THUNDER_WAVE, SUPERSONIC ; Réaliste (Valentin)
	db 25, BAYLEEF,    RAZOR_LEAF, LEECH_SEED, POISONPOWDER, SYNTHESIS ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (5)
	db "?@", TRAINERTYPE_MOVES
	db 21, GASTLY,     LICK, HYPNOSIS, CURSE, NIGHT_SHADE ; Réaliste (Valentin)
	db 22, GOLBAT,      BITE, CONFUSE_RAY, LEECH_LIFE, QUICK_ATTACK ; Réaliste (Valentin)
	db 22, MAGNEMITE,  THUNDERSHOCK, SONICBOOM, THUNDER_WAVE, SUPERSONIC ; Réaliste (Valentin)
	db 25, QUILAVA,    EMBER, QUICK_ATTACK, SMOKESCREEN, LEER ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (6)
	db "?@", TRAINERTYPE_MOVES
	db 21, GASTLY,     LICK, HYPNOSIS, CURSE, NIGHT_SHADE ; Réaliste (Valentin)
	db 22, GOLBAT,      BITE, CONFUSE_RAY, LEECH_LIFE, QUICK_ATTACK ; Réaliste (Valentin)
	db 22, MAGNEMITE,  THUNDERSHOCK, SONICBOOM, THUNDER_WAVE, SUPERSONIC ; Réaliste (Valentin)
	db 25, CROCONAW,   BITE, WATER_GUN, ANCIENTPOWER, LEER ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (7)
	db "?@", TRAINERTYPE_MOVES
	db 31, HAUNTER,    HYPNOSIS, NIGHTMARE, NIGHT_SHADE, CONFUSE_RAY ; Réaliste (Valentin)
	db 30, MAGNETON,   THUNDERSHOCK, THUNDER_WAVE, SONICBOOM, SUPERSONIC ; Réaliste (Valentin)
	db 31, GOLBAT,     WING_ATTACK, LEECH_LIFE, CONFUSE_RAY, BITE ; Réaliste (Valentin)
	db 31, SNEASEL,    FAINT_ATTACK, QUICK_ATTACK, ICE_PUNCH, SCREECH ; Réaliste (Valentin)
	db 33, MEGANIUM,    RAZOR_LEAF, BODY_SLAM, SYNTHESIS, LEECH_SEED ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (8)
	db "?@", TRAINERTYPE_MOVES
	db 31, HAUNTER,    HYPNOSIS, NIGHTMARE, NIGHT_SHADE, CONFUSE_RAY ; Réaliste (Valentin)
	db 30, MAGNETON,   THUNDERSHOCK, THUNDER_WAVE, SONICBOOM, SUPERSONIC ; Réaliste (Valentin)
	db 31, GOLBAT,     WING_ATTACK, LEECH_LIFE, CONFUSE_RAY, BITE ; Réaliste (Valentin)
	db 31, SNEASEL,    FAINT_ATTACK, QUICK_ATTACK, ICE_PUNCH, SCREECH ; Réaliste (Valentin)
	db 33, QUILAVA,    FLAME_WHEEL, QUICK_ATTACK, SMOKESCREEN, REVERSAL ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (9)
	db "?@", TRAINERTYPE_MOVES
	db 31, HAUNTER,    HYPNOSIS, NIGHTMARE, NIGHT_SHADE, CONFUSE_RAY ; Réaliste (Valentin)
	db 30, MAGNETON,   THUNDERSHOCK, THUNDER_WAVE, SONICBOOM, SUPERSONIC ; Réaliste (Valentin)
	db 31, GOLBAT,     WING_ATTACK, LEECH_LIFE, CONFUSE_RAY, BITE ; Réaliste (Valentin)
	db 31, SNEASEL,    FAINT_ATTACK, QUICK_ATTACK, ICE_PUNCH, SCREECH ; Réaliste (Valentin)
	db 33, FERALIGATR,   SURF, CRUNCH, ICE_PUNCH, SCARY_FACE ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (10)
	db "?@", TRAINERTYPE_MOVES
	db 49, GOLBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db 48, MAGNETON,   THUNDER, THUNDER_WAVE, TRI_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 49, GENGAR,     HYPNOSIS, NIGHTMARE, SHADOW_BALL, CONFUSE_RAY ; Réaliste (Valentin)
	db 50, SNEASEL,    FAINT_ATTACK, ICE_PUNCH, SLASH, QUICK_ATTACK ; Réaliste (Valentin)
	db 49, ALAKAZAM,   PSYCHIC_M, RECOVER, ICE_PUNCH, FIRE_PUNCH ; Réaliste (Valentin)
	db 52, MEGANIUM,   RAZOR_LEAF, BODY_SLAM, SYNTHESIS, LEECH_SEED ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (11)
	db "?@", TRAINERTYPE_MOVES
	db 49, GOLBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db 48, MAGNETON,   THUNDER, THUNDER_WAVE, TRI_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 49, GENGAR,     HYPNOSIS, NIGHTMARE, SHADOW_BALL, CONFUSE_RAY ; Réaliste (Valentin)
	db 50, SNEASEL,    FAINT_ATTACK, ICE_PUNCH, SLASH, QUICK_ATTACK ; Réaliste (Valentin)
	db 49, ALAKAZAM,   PSYCHIC_M, RECOVER, ICE_PUNCH, FIRE_PUNCH ; Réaliste (Valentin)
	db 52, TYPHLOSION, FLAMETHROWER, SWIFT, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (12)
	db "?@", TRAINERTYPE_MOVES
	db 49, GOLBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db 48, MAGNETON,   THUNDER, THUNDER_WAVE, TRI_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 49, GENGAR,     HYPNOSIS, NIGHTMARE, SHADOW_BALL, CONFUSE_RAY ; Réaliste (Valentin)
	db 50, SNEASEL,    FAINT_ATTACK, ICE_PUNCH, SLASH, QUICK_ATTACK ; Réaliste (Valentin)
	db 49, ALAKAZAM,   PSYCHIC_M, RECOVER, ICE_PUNCH, FIRE_PUNCH ; Réaliste (Valentin)
	db 52, FERALIGATR, SURF, CRUNCH, ICE_PUNCH, SCARY_FACE ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (13)
	db "?@", TRAINERTYPE_MOVES
	db 57, SNEASEL,    FAINT_ATTACK, ICE_PUNCH, SLASH, QUICK_ATTACK ; Réaliste (Valentin)
	db 58, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db 57, MAGNETON,   THUNDER, THUNDER_WAVE, TRI_ATTACK, ZAP_CANNON ; Réaliste (Valentin)
	db 58, GENGAR,     HYPNOSIS, DREAM_EATER, SHADOW_BALL, CONFUSE_RAY ; Réaliste (Valentin)
	db 58, ALAKAZAM,   PSYCHIC_M, RECOVER, ICE_PUNCH, FIRE_PUNCH ; Réaliste (Valentin)
	db 59, MEGANIUM,   SOLARBEAM, BODY_SLAM, SYNTHESIS, EARTHQUAKE ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (14)
	db "?@", TRAINERTYPE_MOVES
	db 57, SNEASEL,    FAINT_ATTACK, ICE_PUNCH, SLASH, QUICK_ATTACK ; Réaliste (Valentin)
	db 58, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db 57, MAGNETON,   THUNDER, THUNDER_WAVE, TRI_ATTACK, ZAP_CANNON ; Réaliste (Valentin)
	db 58, GENGAR,     HYPNOSIS, DREAM_EATER, SHADOW_BALL, CONFUSE_RAY ; Réaliste (Valentin)
	db 58, ALAKAZAM,   PSYCHIC_M, RECOVER, ICE_PUNCH, FIRE_PUNCH ; Réaliste (Valentin)
	db 59, TYPHLOSION, FLAMETHROWER, SWIFT, QUICK_ATTACK, EARTHQUAKE ; Réaliste (Valentin)
	db -1 ; end

	; RIVAL1 (15)
	db "?@", TRAINERTYPE_MOVES
	db 57, SNEASEL,    FAINT_ATTACK, ICE_PUNCH, SLASH, QUICK_ATTACK ; Réaliste (Valentin)
	db 58, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db 57, MAGNETON,   THUNDER, THUNDER_WAVE, TRI_ATTACK, ZAP_CANNON ; Réaliste (Valentin)
	db 58, GENGAR,     HYPNOSIS, DREAM_EATER, SHADOW_BALL, CONFUSE_RAY ; Réaliste (Valentin)
	db 58, ALAKAZAM,   PSYCHIC_M, RECOVER, ICE_PUNCH, FIRE_PUNCH ; Réaliste (Valentin)
	db 59, FERALIGATR, SURF, CRUNCH, ICE_PUNCH, EARTHQUAKE ; Réaliste (Valentin)
	db -1 ; end

PokemonProfGroup:

WillGroup:
	; WILL (1)
	db "WILL@", TRAINERTYPE_MOVES
	db 61, JYNX,       LOVELY_KISS, ICE_PUNCH, PSYCHIC_M, BLIZZARD ; Réaliste (Valentin)
	db 61, GIRAFARIG,  PSYBEAM, CRUNCH, AGILITY, BATON_PASS ; Réaliste (Valentin)
	db 62, EXEGGUTOR,  CONFUSION, EGG_BOMB, LEECH_SEED, SOLARBEAM ; Réaliste (Valentin)
	db 62, SLOWBRO,    PSYCHIC_M, SURF, AMNESIA, CURSE ; Réaliste (Valentin)
	db 62, ESPEON,     PSYCHIC_M, MORNING_SUN, SHADOW_BALL, BITE ; Réaliste (Valentin)
	db 63, XATU,       PSYCHIC_M, FUTURE_SIGHT, CONFUSE_RAY, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; WILL (2) ; Réaliste : revanche après Red
	db "WILL@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

PKMNTrainerGroup:
	; CAL (1)
	db "CAL@", TRAINERTYPE_NORMAL
	db 11, CHIKORITA
	db 11, CYNDAQUIL
	db 11, TOTODILE
	db -1 ; end

	; CAL (2)
	db "CAL@", TRAINERTYPE_NORMAL
	db 33, BAYLEEF
	db 33, QUILAVA
	db 33, CROCONAW
	db -1 ; end

	; CAL (3)
	db "CAL@", TRAINERTYPE_NORMAL
	db 56, MEGANIUM
	db 56, TYPHLOSION
	db 56, FERALIGATR
	db -1 ; end

BrunoGroup:
	; BRUNO (1)
	db "BRUNO@", TRAINERTYPE_MOVES
	db 63, HITMONTOP,  TRIPLE_KICK, MACH_PUNCH, DIG, DETECT ; Réaliste (Valentin)
	db 63, HITMONLEE,  HI_JUMP_KICK, MEGA_KICK, FORESIGHT, MACH_PUNCH ; Réaliste (Valentin)
	db 63, HITMONCHAN, THUNDERPUNCH, ICE_PUNCH, FIRE_PUNCH, MACH_PUNCH ; Réaliste (Valentin)
	db 64, STEELIX,    EARTHQUAKE, IRON_TAIL, ROCK_SLIDE, CRUNCH ; Réaliste (Valentin)
	db 64, HERACROSS,  MEGAHORN, EARTHQUAKE, REVERSAL, ENDURE ; Réaliste (Valentin)
	db 65, MACHAMP,    CROSS_CHOP, VITAL_THROW, EARTHQUAKE, FORESIGHT ; Réaliste (Valentin)
	db -1 ; end

	; BRUNO (2) ; Réaliste : revanche après Red
	db "BRUNO@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

KarenGroup:
	; KAREN (1)
	db "KAREN@", TRAINERTYPE_MOVES
	db 64, UMBREON,    FAINT_ATTACK, CONFUSE_RAY, MEAN_LOOK, MOONLIGHT ; Réaliste (Valentin)
	db 64, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, SLUDGE_BOMB, MOONLIGHT ; Réaliste (Valentin)
	db 65, MURKROW,    FAINT_ATTACK, DRILL_PECK, PURSUIT, NIGHT_SHADE ; Réaliste (Valentin)
	db 65, SNEASEL,    FAINT_ATTACK, ICE_PUNCH, SLASH, QUICK_ATTACK ; Réaliste (Valentin)
	db 65, GENGAR,     SHADOW_BALL, HYPNOSIS, DREAM_EATER, DESTINY_BOND ; Réaliste (Valentin)
	db 66, HOUNDOOM,   FLAMETHROWER, CRUNCH, PURSUIT, ROAR ; Réaliste (Valentin)
	db -1 ; end

	; KAREN (2) ; Réaliste : revanche après Red
	db "KAREN@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

KogaGroup:
	; KOGA (1)
	db "KOGA@", TRAINERTYPE_MOVES
	db 62, ARIADOS,    SPIDER_WEB, PSYCHIC_M, SLUDGE_BOMB, BATON_PASS ; Réaliste (Valentin)
	db 62, VENOMOTH,   PSYCHIC_M, SLEEP_POWDER, SLUDGE_BOMB, GUST ; Réaliste (Valentin)
	db 63, MUK,        SLUDGE_BOMB, ACID_ARMOR, MINIMIZE, FIRE_PUNCH ; Réaliste (Valentin)
	db 63, WEEZING,    SLUDGE_BOMB, SMOKESCREEN, FIRE_BLAST, EXPLOSION ; Réaliste (Valentin)
	db 63, FORRETRESS, SPIKES, EXPLOSION, PROTECT, ROLLOUT ; Réaliste (Valentin)
	db 64, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; KOGA (2) ; Réaliste : revanche après Red
	db "KOGA@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

ChampionGroup:
	; CHAMPION (1)
	db "LANCE@", TRAINERTYPE_MOVES
	db 65, GYARADOS,   HYDRO_PUMP, RAIN_DANCE, THUNDER, HYPER_BEAM ; Réaliste (Valentin)
	db 66, AERODACTYL, WING_ATTACK, ANCIENTPOWER, EARTHQUAKE, HYPER_BEAM ; Réaliste (Valentin)
	db 66, CHARIZARD,  FLAMETHROWER, WING_ATTACK, SLASH, EARTHQUAKE ; Réaliste (Valentin)
	db 67, DRAGONITE,  THUNDER_WAVE, TWISTER, THUNDER, HYPER_BEAM ; Réaliste (Valentin)
	db 67, DRAGONITE,  THUNDER_WAVE, DRAGONBREATH, BLIZZARD, HYPER_BEAM ; Réaliste (Valentin)
	db 68, DRAGONITE,  OUTRAGE, FIRE_BLAST, SAFEGUARD, HYPER_BEAM ; Réaliste (Valentin)
	db -1 ; end

	; LANCE (2) ; Réaliste : revanche après Red
	db "LANCE@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

BrockGroup:
	; BROCK (1)
	db "BROCK@", TRAINERTYPE_MOVES
	db 66, KABUTOPS,   SLASH, ANCIENTPOWER, SURF, ENDURE ; Réaliste (Valentin)
	db 67, OMASTAR,    HYDRO_PUMP, ANCIENTPOWER, ICE_BEAM, PROTECT ; Réaliste (Valentin)
	db 67, AERODACTYL, ANCIENTPOWER, WING_ATTACK, EARTHQUAKE, BITE ; Réaliste (Valentin)
	db 68, RHYDON,     EARTHQUAKE, ROCK_SLIDE, IRON_TAIL, FIRE_BLAST ; Réaliste (Valentin)
	db 69, GOLEM,      EARTHQUAKE, ROCK_SLIDE, EXPLOSION, DEFENSE_CURL ; Réaliste (Valentin)
	db 70, STEELIX,    IRON_TAIL, EARTHQUAKE, ROCK_SLIDE, CRUNCH ; Réaliste (Valentin)
	db -1 ; end

	; BROCK (2) ; Réaliste : revanche après Red
	db "BROCK@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

MistyGroup:
	; MISTY (1)
	db "MISTY@", TRAINERTYPE_MOVES
	db 66, GOLDUCK,    SURF, PSYCHIC_M, ICE_BEAM, CROSS_CHOP ; Réaliste (Valentin)
	db 67, QUAGSIRE,   EARTHQUAKE, SURF, AMNESIA, RAIN_DANCE ; Réaliste (Valentin)
	db 67, CLOYSTER,   SURF, SPIKES, ICE_BEAM, SPIKE_CANNON ; Réaliste (Valentin)
	db 68, GYARADOS,   HYDRO_PUMP, BITE, THUNDERBOLT, RAIN_DANCE ; Réaliste (Valentin)
	db 69, LAPRAS,     SURF, ICE_BEAM, CONFUSE_RAY, PERISH_SONG ; Réaliste (Valentin)
	db 70, STARMIE,    SURF, PSYCHIC_M, THUNDERBOLT, RECOVER ; Réaliste (Valentin)
	db -1 ; end

	; MISTY (2) ; Réaliste : revanche après Red
	db "MISTY@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

LtSurgeGroup:
	; LT_SURGE (1)
	db "LT.SURGE@", TRAINERTYPE_MOVES
	db 66, ELECTRODE,  THUNDERBOLT, SCREECH, LIGHT_SCREEN, EXPLOSION ; Réaliste (Valentin)
	db 67, MAGNETON,   ZAP_CANNON, LOCK_ON, TRI_ATTACK, THUNDER_WAVE ; Réaliste (Valentin)
	db 67, AMPHAROS,   THUNDERBOLT, FIRE_PUNCH, THUNDER_WAVE, BODY_SLAM ; Réaliste (Valentin)
	db 68, JOLTEON,    THUNDERBOLT, PIN_MISSILE, SHADOW_BALL, AGILITY ; Réaliste (Valentin)
	db 69, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, IRON_TAIL ; Réaliste (Valentin)
	db 70, ELECTABUZZ, THUNDERBOLT, ICE_PUNCH, CROSS_CHOP, PSYCHIC_M ; Réaliste (Valentin)
	db -1 ; end

	; LT_SURGE (2) ; Réaliste : revanche après Red
	db "LT.SURGE@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

ScientistGroup:
	; SCIENTIST (1)
	db "ROSS@", TRAINERTYPE_MOVES
	db 39, WEEZING,    SLUDGE, SMOKESCREEN, FIRE_BLAST, SELFDESTRUCT ; Réaliste (Valentin)
	db 40, RAICHU,     THUNDERBOLT, MUD_SLAP, QUICK_ATTACK, THUNDER_WAVE ; Réaliste (Valentin)
	db -1 ; end

	; SCIENTIST (2)
	db "MITCH@", TRAINERTYPE_MOVES
	db 40, DITTO,      TRANSFORM, NO_MOVE, NO_MOVE, NO_MOVE ; Réaliste (Valentin)
	db 40, MR__MIME,   PSYBEAM, LIGHT_SCREEN, REFLECT, SHADOW_BALL ; Réaliste (Valentin)
	db -1 ; end

	; SCIENTIST (3)
	db "JED@", TRAINERTYPE_MOVES
	db 39, MAGNETON,   THUNDER, THUNDER_WAVE, TRI_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 39, PORYGON2,    TRI_ATTACK, RECOVER, CONVERSION2, BLIZZARD ; Réaliste (Valentin)
	db 40, ELECTRODE,  THUNDER, SWIFT, LIGHT_SCREEN, SELFDESTRUCT ; Réaliste (Valentin)
	db -1 ; end

	; SCIENTIST (4)
	db "MARC@", TRAINERTYPE_MOVES
	db 47, ELECTABUZZ, THUNDERPUNCH, FIRE_PUNCH, ICE_PUNCH, CROSS_CHOP ; Réaliste (Valentin)
	db 48, MAGNETON,   THUNDER, THUNDER_WAVE, TRI_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 48, ELECTRODE,  THUNDER, SWIFT, LIGHT_SCREEN, EXPLOSION ; Réaliste (Valentin)
	db 49, MAGNETON,   ZAP_CANNON, LOCK_ON, TRI_ATTACK, SWIFT ; Réaliste (Valentin)
	db -1 ; end

	; SCIENTIST (5)
	db "RICH@", TRAINERTYPE_MOVES
	db 48, ELECTRODE,  THUNDER, SWIFT, LIGHT_SCREEN, EXPLOSION ; Réaliste (Valentin)
	db 48, HYPNO,      HYPNOSIS, NIGHTMARE, PSYCHIC_M, THUNDERPUNCH ; Réaliste (Valentin)
	db 48, MAGNETON,   THUNDER, THUNDER_WAVE, TRI_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 49, PORYGON2,   TRI_ATTACK, RECOVER, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db -1 ; end

ErikaGroup:
	; ERIKA (1)
	db "ERIKA@", TRAINERTYPE_MOVES
	db 66, JUMPLUFF,   SLEEP_POWDER, LEECH_SEED, GIGA_DRAIN, COTTON_SPORE ; Réaliste (Valentin)
	db 67, TANGELA,    GIGA_DRAIN, SLEEP_POWDER, SLUDGE_BOMB, GROWTH ; Réaliste (Valentin)
	db 67, SUNFLORA,   SUNNY_DAY, SOLARBEAM, GIGA_DRAIN, SYNTHESIS ; Réaliste (Valentin)
	db 68, EXEGGUTOR,  PSYCHIC_M, GIGA_DRAIN, SLEEP_POWDER, LEECH_SEED ; Réaliste (Valentin)
	db 69, VICTREEBEL, RAZOR_LEAF, SLUDGE_BOMB, SLEEP_POWDER, SWORDS_DANCE ; Réaliste (Valentin)
	db 70, BELLOSSOM,  SUNNY_DAY, SOLARBEAM, PETAL_DANCE, MOONLIGHT ; Réaliste (Valentin)
	db -1 ; end

	; ERIKA (2) ; Réaliste : revanche après Red
	db "ERIKA@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

YoungsterGroup:
	; YOUNGSTER (1)
	db "JOEY@", TRAINERTYPE_MOVES
	db  7, RATTATA,    QUICK_ATTACK, BITE, TAIL_WHIP, TACKLE ; Réaliste (Valentin)
	db  5, SENTRET,    TACKLE, DEFENSE_CURL, PURSUIT, NO_MOVE ; Réaliste (Valentin)
	db -1 ; end

	; YOUNGSTER (2)
	db "MIKEY@", TRAINERTYPE_MOVES
	db  7, PIDGEY,     TACKLE, SAND_ATTACK, FAINT_ATTACK, MUD_SLAP ; Réaliste (Valentin)
	db  5, RATTATA,    TACKLE, TAIL_WHIP, BITE, NO_MOVE ; Réaliste (Valentin)
	db -1 ; end

	; YOUNGSTER (3)
	db "ALBERT@", TRAINERTYPE_MOVES
	db 15, RATTATA,    HYPER_FANG, QUICK_ATTACK, FLAME_WHEEL, TAIL_WHIP ; Réaliste (Valentin)
	db 15, EKANS,      BITE, POISON_STING, WRAP, LEER ; Réaliste (Valentin)
	db 15, ZUBAT,      BITE, SUPERSONIC, LEECH_LIFE, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; YOUNGSTER (4)
	db "GORDON@", TRAINERTYPE_MOVES
	db 16, WOOPER,     WATER_GUN, MUD_SLAP, SLAM, TAIL_WHIP ; Réaliste (Valentin)
	db 16, GASTLY,     LICK, HYPNOSIS, CURSE, MEAN_LOOK ; Réaliste (Valentin)
	db -1 ; end

	; YOUNGSTER (5)
	db "SAMUEL@", TRAINERTYPE_MOVES
	db 24, RATICATE,    HYPER_FANG, QUICK_ATTACK, FLAME_WHEEL, BITE ; Réaliste (Valentin)
	db 24, SANDSLASH,  SLASH, METAL_CLAW, SAND_ATTACK, POISON_STING ; Réaliste (Valentin)
	db 24, FEAROW,     FURY_ATTACK, QUICK_ATTACK, FAINT_ATTACK, LEER ; Réaliste (Valentin)
	db 25, FEAROW,     FURY_ATTACK, PURSUIT, TRI_ATTACK, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; YOUNGSTER (6)
	db "IAN@", TRAINERTYPE_MOVES
	db 25, MANKEY,     KARATE_CHOP, FURY_SWIPES, COUNTER, LEER ; Réaliste (Valentin)
	db 25, DIGLETT,    MAGNITUDE, SAND_ATTACK, FAINT_ATTACK, ANCIENTPOWER ; Réaliste (Valentin)
	db -1 ; end

	; YOUNGSTER (7)
	db "JOEY@", TRAINERTYPE_MOVES
	db 22, RATICATE,   HYPER_FANG, QUICK_ATTACK, FOCUS_ENERGY, TAIL_WHIP ; Réaliste (Valentin)
	db 22, PIDGEOTTO,  GUST, QUICK_ATTACK, SAND_ATTACK, WHIRLWIND ; Réaliste (Valentin)
	db 22, NIDORINO,   DOUBLE_KICK, HORN_ATTACK, POISON_STING, LEER ; Réaliste (Valentin)
	db 23, RATICATE,   HYPER_FANG, QUICK_ATTACK, FOCUS_ENERGY, TAIL_WHIP ; Réaliste (Valentin)
	db -1 ; end

	; YOUNGSTER (8)
	db "JOEY@", TRAINERTYPE_MOVES
	db 38, RATICATE,   HYPER_FANG, SUPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 38, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 38, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db 39, RATICATE,   HYPER_FANG, SUPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db -1 ; end

	; YOUNGSTER (9)
	db "WARREN@", TRAINERTYPE_MOVES
	db 60, FEAROW,     DRILL_PECK, FURY_ATTACK, AGILITY, PURSUIT ; Réaliste (Valentin)
	db 60, RATICATE,   HYPER_FANG, SUPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 61, SANDSLASH,  SLASH, SWIFT, POISON_STING, DIG ; Réaliste (Valentin)
	db 62, PRIMEAPE,   CROSS_CHOP, THRASH, SCREECH, ROCK_SLIDE ; Réaliste (Valentin)
	db -1 ; end

	; YOUNGSTER (10)
	db "JIMMY@", TRAINERTYPE_MOVES
	db 60, RATICATE,   HYPER_FANG, SUPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 60, ARBOK,      SLUDGE_BOMB, EARTHQUAKE, GLARE, BITE ; Réaliste (Valentin)
	db 61, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db 62, FEAROW,     DRILL_PECK, FURY_ATTACK, AGILITY, PURSUIT ; Réaliste (Valentin)
	db -1 ; end

	; YOUNGSTER (11)
	db "OWEN@", TRAINERTYPE_MOVES
	db 60, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db 60, RATICATE,   HYPER_FANG, SUPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 61, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db 62, FEAROW,     DRILL_PECK, FURY_ATTACK, AGILITY, PURSUIT ; Réaliste (Valentin)
	db -1 ; end

	; YOUNGSTER (12)
	db "JASON@", TRAINERTYPE_MOVES
	db 60, SANDSLASH,  SLASH, SWIFT, POISON_STING, DIG ; Réaliste (Valentin)
	db 60, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, MEAN_LOOK ; Réaliste (Valentin)
	db 61, RATICATE,   HYPER_FANG, SUPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 62, ARBOK,      SLUDGE_BOMB, EARTHQUAKE, GLARE, BITE ; Réaliste (Valentin)
	db -1 ; end

	; YOUNGSTER (13)
	db "JOEY@", TRAINERTYPE_MOVES
	db 50, RATICATE,   HYPER_FANG, SUPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 50, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 50, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db 51, RATICATE,   HYPER_FANG, SUPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db -1 ; end

	; YOUNGSTER (14)
	db "JOEY@", TRAINERTYPE_MOVES
	db 60, RATICATE,   HYPER_FANG, SUPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 60, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 60, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db 60, RATICATE,   HYPER_FANG, SUPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 61, FEAROW,     DRILL_PECK, FURY_ATTACK, AGILITY, PURSUIT ; Réaliste (Valentin)
	db -1 ; end

SchoolboyGroup:
	; SCHOOLBOY (1)
	db "JACK@", TRAINERTYPE_MOVES
	db 25, GLOOM,      ACID, SLEEP_POWDER, ABSORB, STUN_SPORE ; Réaliste (Valentin)
	db 26, VOLTORB,    SONICBOOM, SCREECH, SELFDESTRUCT, TACKLE ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (2)
	db "KIPP@", TRAINERTYPE_MOVES
	db 60, ELECTRODE,  ROLLOUT, SCREECH, SONICBOOM, SELFDESTRUCT ; Réaliste (Valentin)
	db 60, MAGNETON,   TRI_ATTACK, THUNDER_WAVE, SONICBOOM, THUNDER ; Réaliste (Valentin)
	db 61, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db 62, AMPHAROS,   THUNDERPUNCH, FIRE_PUNCH, THUNDER_WAVE, COTTON_SPORE ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (3)
	db "ALAN@", TRAINERTYPE_MOVES
	db 30, TANGELA,    SLEEP_POWDER, MEGA_DRAIN, BIND, AMNESIA ; Réaliste (Valentin)
	db 29, GLOOM,      RAZOR_LEAF, ACID, STUN_SPORE, SYNTHESIS ; Réaliste (Valentin)
	db 29, JUMPLUFF,   LEECH_SEED, STUN_SPORE, ENCORE, REFLECT ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (4)
	db "JOHNNY@", TRAINERTYPE_MOVES
	db 60, VICTREEBEL, RAZOR_LEAF, SLEEP_POWDER, ACID, WRAP ; Réaliste (Valentin)
	db 60, BELLOSSOM,  PETAL_DANCE, SOLARBEAM, SUNNY_DAY, STUN_SPORE ; Réaliste (Valentin)
	db 61, PARASECT,   SPORE, SLASH, LEECH_LIFE, STUN_SPORE ; Réaliste (Valentin)
	db 62, JUMPLUFF,   LEECH_SEED, SLEEP_POWDER, MEGA_DRAIN, COTTON_SPORE ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (5)
	db "DANNY@", TRAINERTYPE_MOVES
	db 60, JYNX,       LOVELY_KISS, ICE_BEAM, PSYCHIC_M, DREAM_EATER ; Réaliste (Valentin)
	db 60, ELECTABUZZ, THUNDERBOLT, ICE_PUNCH, CROSS_CHOP, SWIFT ; Réaliste (Valentin)
	db 61, MAGMAR,     FIRE_PUNCH, CONFUSE_RAY, SMOKESCREEN, FLAMETHROWER ; Réaliste (Valentin)
	db 62, MR__MIME,   PSYBEAM, BARRIER, LIGHT_SCREEN, REFLECT ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (6)
	db "TOMMY@", TRAINERTYPE_MOVES
	db 60, XATU,       NIGHT_SHADE, FUTURE_SIGHT, DRILL_PECK, QUICK_ATTACK ; Réaliste (Valentin)
	db 60, ALAKAZAM,   PSYBEAM, RECOVER, FIRE_PUNCH, ICE_PUNCH ; Réaliste (Valentin)
	db 61, HYPNO,      HYPNOSIS, CONFUSION, HEADBUTT, DISABLE ; Réaliste (Valentin)
	db 62, MR__MIME,   PSYBEAM, BARRIER, LIGHT_SCREEN, REFLECT ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (7)
	db "DUDLEY@", TRAINERTYPE_MOVES
	db 60, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 60, BELLOSSOM,  PETAL_DANCE, SOLARBEAM, SUNNY_DAY, STUN_SPORE ; Réaliste (Valentin)
	db 61, VENUSAUR,   RAZOR_LEAF, SLEEP_POWDER, LEECH_SEED, GROWTH ; Réaliste (Valentin)
	db 62, JUMPLUFF,   LEECH_SEED, SLEEP_POWDER, MEGA_DRAIN, COTTON_SPORE ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (8)
	db "JOE@", TRAINERTYPE_MOVES
	db 60, TANGELA,    MEGA_DRAIN, SLEEP_POWDER, BIND, STUN_SPORE ; Réaliste (Valentin)
	db 60, VAPOREON,   SURF, ICE_BEAM, ACID_ARMOR, BITE ; Réaliste (Valentin)
	db 61, JOLTEON,    THUNDERBOLT, PIN_MISSILE, DOUBLE_KICK, AGILITY ; Réaliste (Valentin)
	db 62, FLAREON,    FIRE_SPIN, BITE, QUICK_ATTACK, TAKE_DOWN ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (9)
	db "BILLY@", TRAINERTYPE_MOVES
	db 60, PARASECT,   SPORE, SLASH, LEECH_LIFE, STUN_SPORE ; Réaliste (Valentin)
	db 60, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db 61, DITTO,      TRANSFORM, NO_MOVE, NO_MOVE, NO_MOVE ; Réaliste (Valentin)
	db 62, POLITOED,   SURF, ICE_BEAM, HYPNOSIS, BODY_SLAM ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (10)
	db "CHAD@", TRAINERTYPE_MOVES
	db 37, MR__MIME,   PSYBEAM, LIGHT_SCREEN, REFLECT, SHADOW_BALL ; Réaliste (Valentin)
	db 37, MAGNETON,   THUNDER, THUNDER_WAVE, TRI_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 37, PORYGON,    TRI_ATTACK, RECOVER, CONVERSION2, BLIZZARD ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (11)
	db "NATE@", TRAINERTYPE_NORMAL
	db 36, LEDIAN
	db 36, EXEGGUTOR
	db -1 ; end

	; SCHOOLBOY (12)
	db "RICKY@", TRAINERTYPE_NORMAL
	db 36, AIPOM
	db 36, DITTO
	db -1 ; end

	; SCHOOLBOY (13)
	db "JACK@", TRAINERTYPE_MOVES
	db 38, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 38, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db 38, VICTREEBEL, RAZOR_LEAF, SLEEP_POWDER, ACID, WRAP ; Réaliste (Valentin)
	db 39, ELECTRODE,  ROLLOUT, SCREECH, SONICBOOM, SELFDESTRUCT ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (14)
	db "JACK@", TRAINERTYPE_MOVES
	db 50, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 50, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db 50, VICTREEBEL, RAZOR_LEAF, SLEEP_POWDER, ACID, WRAP ; Réaliste (Valentin)
	db 51, ELECTRODE,  ROLLOUT, SCREECH, SONICBOOM, SELFDESTRUCT ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (15)
	db "ALAN@", TRAINERTYPE_MOVES
	db 38, XATU,       NIGHT_SHADE, FUTURE_SIGHT, DRILL_PECK, QUICK_ATTACK ; Réaliste (Valentin)
	db 38, TANGELA,    MEGA_DRAIN, SLEEP_POWDER, BIND, STUN_SPORE ; Réaliste (Valentin)
	db 38, QUAGSIRE,   SURF, AMNESIA, SLAM, MUD_SLAP ; Réaliste (Valentin)
	db 39, YANMA,      WING_ATTACK, SONICBOOM, SUPERSONIC, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (16)
	db "ALAN@", TRAINERTYPE_MOVES
	db 50, XATU,       NIGHT_SHADE, FUTURE_SIGHT, DRILL_PECK, QUICK_ATTACK ; Réaliste (Valentin)
	db 50, TANGELA,    MEGA_DRAIN, SLEEP_POWDER, BIND, STUN_SPORE ; Réaliste (Valentin)
	db 50, QUAGSIRE,   SURF, AMNESIA, SLAM, MUD_SLAP ; Réaliste (Valentin)
	db 51, YANMA,      WING_ATTACK, SONICBOOM, SUPERSONIC, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (17)
	db "CHAD@", TRAINERTYPE_MOVES
	db 38, MR__MIME,   PSYBEAM, BARRIER, LIGHT_SCREEN, REFLECT ; Réaliste (Valentin)
	db 38, ALAKAZAM,   PSYBEAM, RECOVER, FIRE_PUNCH, ICE_PUNCH ; Réaliste (Valentin)
	db 38, HYPNO,      HYPNOSIS, CONFUSION, HEADBUTT, DISABLE ; Réaliste (Valentin)
	db 39, MAGNETON,   TRI_ATTACK, THUNDER_WAVE, SONICBOOM, THUNDER ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (18)
	db "CHAD@", TRAINERTYPE_MOVES
	db 50, MR__MIME,   PSYBEAM, BARRIER, LIGHT_SCREEN, REFLECT ; Réaliste (Valentin)
	db 50, ALAKAZAM,   PSYBEAM, RECOVER, FIRE_PUNCH, ICE_PUNCH ; Réaliste (Valentin)
	db 50, HYPNO,      HYPNOSIS, CONFUSION, HEADBUTT, DISABLE ; Réaliste (Valentin)
	db 51, MAGNETON,   TRI_ATTACK, THUNDER_WAVE, SONICBOOM, THUNDER ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (19)
	db "JACK@", TRAINERTYPE_MOVES
	db 60, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 60, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db 60, VICTREEBEL, RAZOR_LEAF, SLEEP_POWDER, ACID, WRAP ; Réaliste (Valentin)
	db 60, ELECTRODE,  ROLLOUT, SCREECH, SONICBOOM, SELFDESTRUCT ; Réaliste (Valentin)
	db 61, MAGNETON,   TRI_ATTACK, THUNDER_WAVE, SONICBOOM, THUNDER ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (20)
	db "JACK@", TRAINERTYPE_MOVES
	db 66, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 66, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db 66, VICTREEBEL, RAZOR_LEAF, SLEEP_POWDER, ACID, WRAP ; Réaliste (Valentin)
	db 66, ELECTRODE,  ROLLOUT, SCREECH, SONICBOOM, SELFDESTRUCT ; Réaliste (Valentin)
	db 67, MAGNETON,   TRI_ATTACK, THUNDER_WAVE, SONICBOOM, THUNDER ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (21)
	db "ALAN@", TRAINERTYPE_MOVES
	db 60, XATU,       NIGHT_SHADE, FUTURE_SIGHT, DRILL_PECK, QUICK_ATTACK ; Réaliste (Valentin)
	db 60, TANGELA,    MEGA_DRAIN, SLEEP_POWDER, BIND, STUN_SPORE ; Réaliste (Valentin)
	db 60, QUAGSIRE,   SURF, AMNESIA, SLAM, MUD_SLAP ; Réaliste (Valentin)
	db 60, YANMA,      WING_ATTACK, SONICBOOM, SUPERSONIC, QUICK_ATTACK ; Réaliste (Valentin)
	db 61, GIRAFARIG,  PSYBEAM, STOMP, AGILITY, BATON_PASS ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (22)
	db "ALAN@", TRAINERTYPE_MOVES
	db 66, XATU,       NIGHT_SHADE, FUTURE_SIGHT, DRILL_PECK, QUICK_ATTACK ; Réaliste (Valentin)
	db 66, TANGELA,    MEGA_DRAIN, SLEEP_POWDER, BIND, STUN_SPORE ; Réaliste (Valentin)
	db 66, QUAGSIRE,   SURF, AMNESIA, SLAM, MUD_SLAP ; Réaliste (Valentin)
	db 66, YANMA,      WING_ATTACK, SONICBOOM, SUPERSONIC, QUICK_ATTACK ; Réaliste (Valentin)
	db 67, GIRAFARIG,  PSYBEAM, STOMP, AGILITY, BATON_PASS ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (23)
	db "CHAD@", TRAINERTYPE_MOVES
	db 60, MR__MIME,   PSYBEAM, BARRIER, LIGHT_SCREEN, REFLECT ; Réaliste (Valentin)
	db 60, ALAKAZAM,   PSYBEAM, RECOVER, FIRE_PUNCH, ICE_PUNCH ; Réaliste (Valentin)
	db 60, HYPNO,      HYPNOSIS, CONFUSION, HEADBUTT, DISABLE ; Réaliste (Valentin)
	db 60, MAGNETON,   TRI_ATTACK, THUNDER_WAVE, SONICBOOM, THUNDER ; Réaliste (Valentin)
	db 61, PORYGON2,   TRI_ATTACK, RECOVER, PSYBEAM, AGILITY ; Réaliste (Valentin)
	db -1 ; end

	; SCHOOLBOY (24)
	db "CHAD@", TRAINERTYPE_MOVES
	db 66, MR__MIME,   PSYBEAM, BARRIER, LIGHT_SCREEN, REFLECT ; Réaliste (Valentin)
	db 66, ALAKAZAM,   PSYBEAM, RECOVER, FIRE_PUNCH, ICE_PUNCH ; Réaliste (Valentin)
	db 66, HYPNO,      HYPNOSIS, CONFUSION, HEADBUTT, DISABLE ; Réaliste (Valentin)
	db 66, MAGNETON,   TRI_ATTACK, THUNDER_WAVE, SONICBOOM, THUNDER ; Réaliste (Valentin)
	db 67, PORYGON2,   TRI_ATTACK, RECOVER, PSYBEAM, AGILITY ; Réaliste (Valentin)
	db -1 ; end

BirdKeeperGroup:
	; BIRD_KEEPER (1)
	db "ROD@", TRAINERTYPE_MOVES
	db 11, PIDGEY,     GUST, SAND_ATTACK, FAINT_ATTACK, MUD_SLAP ; Réaliste (Valentin)
	db 11, PIDGEY,     GUST, PURSUIT, TACKLE, SAND_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (2)
	db "ABE@", TRAINERTYPE_MOVES
	db 11, SPEAROW,    PECK, LEER, QUICK_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db 11, ZUBAT,      LEECH_LIFE, SUPERSONIC, QUICK_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (3)
	db "BRYAN@", TRAINERTYPE_MOVES
	db 25, PIDGEOTTO,  WHIRLWIND, QUICK_ATTACK, GUST, SAND_ATTACK ; Réaliste (Valentin)
	db 25, NOCTOWL,    HYPNOSIS, PECK, WING_ATTACK, FORESIGHT ; Réaliste (Valentin)
	db 26, PIDGEOTTO,  GUST, QUICK_ATTACK, FAINT_ATTACK, SAND_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (4)
	db "THEO@", TRAINERTYPE_MOVES
	db 37, MURKROW,    DRILL_PECK, FAINT_ATTACK, PURSUIT, NIGHT_SHADE ; Réaliste (Valentin)
	db 37, FEAROW,     DRILL_PECK, TRI_ATTACK, QUICK_ATTACK, MUD_SLAP ; Réaliste (Valentin)
	db 38, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, RETURN ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (5)
	db "TOBY@", TRAINERTYPE_MOVES
	db 37, DODRIO,     DRILL_PECK, TRI_ATTACK, AGILITY, QUICK_ATTACK ; Réaliste (Valentin)
	db 37, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, RETURN ; Réaliste (Valentin)
	db 37, NOCTOWL,    HYPNOSIS, NIGHTMARE, CONFUSION, WING_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (6)
	db "DENIS@", TRAINERTYPE_MOVES
	db 37, DODRIO,     DRILL_PECK, TRI_ATTACK, AGILITY, FLAIL ; Réaliste (Valentin)
	db 37, MURKROW,    FAINT_ATTACK, PURSUIT, NIGHT_SHADE, DRILL_PECK ; Réaliste (Valentin)
	db 38, FEAROW,     DRILL_PECK, TRI_ATTACK, QUICK_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (7)
	db "VANCE@", TRAINERTYPE_MOVES
	db 39, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, RETURN ; Réaliste (Valentin)
	db 39, MURKROW,    DRILL_PECK, NIGHT_SHADE, FAINT_ATTACK, PURSUIT ; Réaliste (Valentin)
	db 40, XATU,       FUTURE_SIGHT, CONFUSE_RAY, NIGHT_SHADE, DRILL_PECK ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (8)
	db "HANK@", TRAINERTYPE_MOVES
	db 60, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 60, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 61, FEAROW,     DRILL_PECK, FURY_ATTACK, AGILITY, PURSUIT ; Réaliste (Valentin)
	db 62, NOCTOWL,    HYPNOSIS, CONFUSION, TAKE_DOWN, REFLECT ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (9)
	db "ROY@", TRAINERTYPE_MOVES
	db 60, FEAROW,     DRILL_PECK, FURY_ATTACK, AGILITY, PURSUIT ; Réaliste (Valentin)
	db 60, DODRIO,     TRI_ATTACK, DRILL_PECK, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db 61, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 62, AERODACTYL, ANCIENTPOWER, WING_ATTACK, EARTHQUAKE, BITE ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (10)
	db "BORIS@", TRAINERTYPE_MOVES
	db 60, DODRIO,     TRI_ATTACK, DRILL_PECK, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db 60, DODRIO,     TRI_ATTACK, DRILL_PECK, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db 61, FEAROW,     DRILL_PECK, FURY_ATTACK, AGILITY, PURSUIT ; Réaliste (Valentin)
	db 62, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (11)
	db "BOB@", TRAINERTYPE_MOVES
	db 60, NOCTOWL,    HYPNOSIS, CONFUSION, TAKE_DOWN, REFLECT ; Réaliste (Valentin)
	db 60, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, MEAN_LOOK ; Réaliste (Valentin)
	db 61, SKARMORY,   STEEL_WING, DRILL_PECK, AGILITY, SWIFT ; Réaliste (Valentin)
	db 62, XATU,       NIGHT_SHADE, FUTURE_SIGHT, DRILL_PECK, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (12)
	db "JOSE@", TRAINERTYPE_MOVES
	db 60, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 60, NOCTOWL,    HYPNOSIS, CONFUSION, TAKE_DOWN, REFLECT ; Réaliste (Valentin)
	db 60, DODRIO,     TRI_ATTACK, DRILL_PECK, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db 60, FARFETCH_D, SLASH, SWORDS_DANCE, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db 61, FEAROW,     DRILL_PECK, FURY_ATTACK, AGILITY, PURSUIT ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (13)
	db "PETER@", TRAINERTYPE_MOVES
	db 16, PIDGEY,     GUST, QUICK_ATTACK, SAND_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db 16, ZUBAT,      BITE, SUPERSONIC, LEECH_LIFE, QUICK_ATTACK ; Réaliste (Valentin)
	db 16, SPEAROW,    FURY_ATTACK, QUICK_ATTACK, FAINT_ATTACK, LEER ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (14)
	db "JOSE@", TRAINERTYPE_MOVES
	db 44, FARFETCH_D, SLASH, SWORDS_DANCE, FLY, AGILITY ; Réaliste (Valentin)
	db 44, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 44, NOCTOWL,    HYPNOSIS, CONFUSION, TAKE_DOWN, WING_ATTACK ; Réaliste (Valentin)
	db 45, DODRIO,     TRI_ATTACK, DRILL_PECK, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (15)
	db "PERRY@", TRAINERTYPE_MOVES
	db 60, FARFETCH_D, SLASH, SWORDS_DANCE, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db 60, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 61, DODRIO,     TRI_ATTACK, DRILL_PECK, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db 62, SKARMORY,   STEEL_WING, DRILL_PECK, AGILITY, SWIFT ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (16)
	db "BRET@", TRAINERTYPE_MOVES
	db 60, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 60, FEAROW,     DRILL_PECK, FURY_ATTACK, AGILITY, PURSUIT ; Réaliste (Valentin)
	db 61, NOCTOWL,    HYPNOSIS, CONFUSION, TAKE_DOWN, REFLECT ; Réaliste (Valentin)
	db 62, XATU,       NIGHT_SHADE, FUTURE_SIGHT, DRILL_PECK, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (17)
	db "JOSE@", TRAINERTYPE_MOVES
	db 66, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 66, NOCTOWL,    HYPNOSIS, CONFUSION, TAKE_DOWN, REFLECT ; Réaliste (Valentin)
	db 66, DODRIO,     TRI_ATTACK, DRILL_PECK, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db 66, FARFETCH_D, SLASH, SWORDS_DANCE, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db 67, FEAROW,     DRILL_PECK, FURY_ATTACK, AGILITY, PURSUIT ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (18)
	db "VANCE@", TRAINERTYPE_MOVES
	db 60, FEAROW,     DRILL_PECK, FURY_ATTACK, AGILITY, PURSUIT ; Réaliste (Valentin)
	db 60, NOCTOWL,    HYPNOSIS, CONFUSION, TAKE_DOWN, REFLECT ; Réaliste (Valentin)
	db 60, DODRIO,     TRI_ATTACK, DRILL_PECK, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db 60, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 61, FARFETCH_D, SLASH, SWORDS_DANCE, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; BIRD_KEEPER (19)
	db "VANCE@", TRAINERTYPE_MOVES
	db 66, FEAROW,     DRILL_PECK, FURY_ATTACK, AGILITY, PURSUIT ; Réaliste (Valentin)
	db 66, NOCTOWL,    HYPNOSIS, CONFUSION, TAKE_DOWN, REFLECT ; Réaliste (Valentin)
	db 66, DODRIO,     TRI_ATTACK, DRILL_PECK, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db 66, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 67, FARFETCH_D, SLASH, SWORDS_DANCE, AGILITY, FURY_ATTACK ; Réaliste (Valentin)
	db -1 ; end

LassGroup:
	; LASS (1)
	db "CARRIE@", TRAINERTYPE_MOVES
	db 25, GRANBULL,   BITE, CHARM, LICK, FAINT_ATTACK ; Réaliste (Valentin)
	db 26, GRANBULL,   BITE, SCARY_FACE, ROAR, LICK ; Réaliste (Valentin)
	db -1 ; end

	; LASS (2)
	db "BRIDGET@", TRAINERTYPE_MOVES
	db 25, JIGGLYPUFF, SING, POUND, ROLLOUT, DEFENSE_CURL ; Réaliste (Valentin)
	db 25, JIGGLYPUFF, SING, DOUBLESLAP, DISABLE, CHARM ; Réaliste (Valentin)
	db 26, JIGGLYPUFF, SWEET_KISS, DOUBLESLAP, ROLLOUT, DEFENSE_CURL ; Réaliste (Valentin)
	db -1 ; end

	; LASS (3)
	db "ALICE@", TRAINERTYPE_MOVES
	db 60, ARBOK,      SLUDGE_BOMB, EARTHQUAKE, GLARE, BITE ; Réaliste (Valentin)
	db 60, NIDOQUEEN,  BODY_SLAM, DOUBLE_KICK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 61, VENOMOTH,   PSYBEAM, SLEEP_POWDER, GUST, SLUDGE_BOMB ; Réaliste (Valentin)
	db 62, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db -1 ; end

	; LASS (4)
	db "KRISE@", TRAINERTYPE_MOVES
	db 25, GLOOM,      ACID, SLEEP_POWDER, ABSORB, POISONPOWDER ; Réaliste (Valentin)
	db 26, CUBONE,     BONEMERANG, HEADBUTT, LEER, FOCUS_ENERGY ; Réaliste (Valentin)
	db -1 ; end

	; LASS (5)
	db "CONNIE@", TRAINERTYPE_MOVES
	db 37, AZUMARILL,  DEFENSE_CURL, ROLLOUT, SURF, DOUBLE_EDGE ; Réaliste (Valentin)
	db 37, RAPIDASH,   FIRE_SPIN, STOMP, TAKE_DOWN, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; LASS (6)
	db "LINDA@", TRAINERTYPE_MOVES
	db 60, VENUSAUR,   RAZOR_LEAF, SLEEP_POWDER, LEECH_SEED, GROWTH ; Réaliste (Valentin)
	db 60, MUK,        SLUDGE_BOMB, FIRE_PUNCH, MINIMIZE, ACID_ARMOR ; Réaliste (Valentin)
	db 61, ARIADOS,    NIGHT_SHADE, LEECH_LIFE, SLUDGE_BOMB, SPIDER_WEB ; Réaliste (Valentin)
	db 62, TENTACRUEL, SURF, WRAP, SUPERSONIC, SLUDGE_BOMB ; Réaliste (Valentin)
	db -1 ; end

	; LASS (7)
	db "LAURA@", TRAINERTYPE_MOVES
	db 60, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 60, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 61, BELLOSSOM,  PETAL_DANCE, SOLARBEAM, SUNNY_DAY, STUN_SPORE ; Réaliste (Valentin)
	db 62, TOGETIC,    METRONOME, ENCORE, SWEET_KISS, SAFEGUARD ; Réaliste (Valentin)
	db -1 ; end

	; LASS (8)
	db "SHANNON@", TRAINERTYPE_MOVES
	db 60, PARASECT,   SPORE, SLASH, LEECH_LIFE, STUN_SPORE ; Réaliste (Valentin)
	db 60, PARASECT,   SPORE, SLASH, LEECH_LIFE, STUN_SPORE ; Réaliste (Valentin)
	db 61, BUTTERFREE, SLEEP_POWDER, PSYBEAM, GUST, STUN_SPORE ; Réaliste (Valentin)
	db 62, VENOMOTH,   PSYBEAM, SLEEP_POWDER, GUST, SLUDGE_BOMB ; Réaliste (Valentin)
	db -1 ; end

	; LASS (9)
	db "MICHELLE@", TRAINERTYPE_MOVES
	db 60, JUMPLUFF,   LEECH_SEED, SLEEP_POWDER, MEGA_DRAIN, COTTON_SPORE ; Réaliste (Valentin)
	db 60, BELLOSSOM,  PETAL_DANCE, SOLARBEAM, SUNNY_DAY, STUN_SPORE ; Réaliste (Valentin)
	db 61, SUNFLORA,   RAZOR_LEAF, GROWTH, MEGA_DRAIN, PETAL_DANCE ; Réaliste (Valentin)
	db 62, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db -1 ; end

	; LASS (10)
	db "DANA@", TRAINERTYPE_MOVES
	db 37, AMPHAROS,   THUNDERBOLT, THUNDER_WAVE, FIRE_PUNCH, LIGHT_SCREEN ; Réaliste (Valentin)
	db 37, GOLDUCK,    SURF, PSYCHIC_M, ICE_BEAM, DISABLE ; Réaliste (Valentin)
	db -1 ; end

	; LASS (11)
	db "ELLEN@", TRAINERTYPE_MOVES
	db 60, WIGGLYTUFF, BODY_SLAM, SING, DOUBLESLAP, DEFENSE_CURL ; Réaliste (Valentin)
	db 60, GRANBULL,   BITE, LICK, SCARY_FACE, RAGE ; Réaliste (Valentin)
	db 61, CLEFABLE,   DOUBLESLAP, MOONLIGHT, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 62, MILTANK,    BODY_SLAM, MILK_DRINK, EARTHQUAKE, ROLLOUT ; Réaliste (Valentin)
	db -1 ; end

	; LASS (12)
	db "CONNIE@", TRAINERTYPE_NORMAL
	db 24, MARILL
	db -1 ; end

	; LASS (13)
	db "CONNIE@", TRAINERTYPE_NORMAL
	db 24, MARILL
	db -1 ; end

	; LASS (14)
	db "DANA@", TRAINERTYPE_MOVES
	db 38, GOLDUCK,    SURF, CONFUSION, DISABLE, ICE_PUNCH ; Réaliste (Valentin)
	db 38, AZUMARILL,  SURF, DOUBLE_EDGE, RAIN_DANCE, ICE_PUNCH ; Réaliste (Valentin)
	db 38, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db 39, AMPHAROS,   THUNDERPUNCH, FIRE_PUNCH, THUNDER_WAVE, COTTON_SPORE ; Réaliste (Valentin)
	db -1 ; end

	; LASS (15)
	db "DANA@", TRAINERTYPE_MOVES
	db 50, GOLDUCK,    SURF, CONFUSION, DISABLE, ICE_PUNCH ; Réaliste (Valentin)
	db 50, AZUMARILL,  SURF, DOUBLE_EDGE, RAIN_DANCE, ICE_PUNCH ; Réaliste (Valentin)
	db 50, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db 51, AMPHAROS,   THUNDERPUNCH, FIRE_PUNCH, THUNDER_WAVE, COTTON_SPORE ; Réaliste (Valentin)
	db -1 ; end

	; LASS (16)
	db "DANA@", TRAINERTYPE_MOVES
	db 60, GOLDUCK,    SURF, CONFUSION, DISABLE, ICE_PUNCH ; Réaliste (Valentin)
	db 60, AZUMARILL,  SURF, DOUBLE_EDGE, RAIN_DANCE, ICE_PUNCH ; Réaliste (Valentin)
	db 60, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db 60, AMPHAROS,   THUNDERPUNCH, FIRE_PUNCH, THUNDER_WAVE, COTTON_SPORE ; Réaliste (Valentin)
	db 61, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db -1 ; end

	; LASS (17)
	db "DANA@", TRAINERTYPE_MOVES
	db 66, GOLDUCK,    SURF, CONFUSION, DISABLE, ICE_PUNCH ; Réaliste (Valentin)
	db 66, AZUMARILL,  SURF, DOUBLE_EDGE, RAIN_DANCE, ICE_PUNCH ; Réaliste (Valentin)
	db 66, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db 66, AMPHAROS,   THUNDERPUNCH, FIRE_PUNCH, THUNDER_WAVE, COTTON_SPORE ; Réaliste (Valentin)
	db 67, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db -1 ; end

JanineGroup:
	; JANINE (1)
	db "JANINE@", TRAINERTYPE_MOVES
	db 66, ARIADOS,    SLUDGE_BOMB, SPIDER_WEB, PSYCHIC_M, TOXIC ; Réaliste (Valentin)
	db 67, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 67, TENTACRUEL, SURF, SLUDGE_BOMB, ICE_BEAM, BARRIER ; Réaliste (Valentin)
	db 68, MUK,        SLUDGE_BOMB, FIRE_PUNCH, MINIMIZE, TOXIC ; Réaliste (Valentin)
	db 69, CROBAT,     WING_ATTACK, CONFUSE_RAY, MEAN_LOOK, TOXIC ; Réaliste (Valentin)
	db 70, VENOMOTH,   PSYCHIC_M, SLUDGE_BOMB, SLEEP_POWDER, DOUBLE_TEAM ; Réaliste (Valentin)
	db -1 ; end

	; JANINE (2) ; Réaliste : revanche après Red
	db "JANINE@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

CooltrainerMGroup:
	; COOLTRAINERM (1)
	db "NICK@", TRAINERTYPE_MOVES
	db 38, CHARIZARD,  FLAMETHROWER, WING_ATTACK, SLASH, SCARY_FACE ; Réaliste (Valentin)
	db 38, BLASTOISE,  SURF, BITE, RAIN_DANCE, PROTECT ; Réaliste (Valentin)
	db 38, VENUSAUR,   RAZOR_LEAF, SLEEP_POWDER, LEECH_SEED, GROWTH ; Réaliste (Valentin)
	db 39, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (2)
	db "AARON@", TRAINERTYPE_MOVES
	db 38, VENUSAUR,   LEECH_SEED, SLEEP_POWDER, RAZOR_LEAF, POISONPOWDER ; Réaliste (Valentin)
	db 38, CHARIZARD,  FLAMETHROWER, WING_ATTACK, SLASH, ROCK_SLIDE ; Réaliste (Valentin)
	db 38, BLASTOISE,  RAIN_DANCE, SURF, BITE, ICE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (3)
	db "PAUL@", TRAINERTYPE_MOVES
	db 50, DRAGONAIR,  THUNDER_WAVE, SURF, SLAM, TWISTER ; Réaliste (Valentin)
	db 50, GYARADOS,   WATERFALL, BITE, TWISTER, THUNDER ; Réaliste (Valentin)
	db 50, KINGDRA,    SURF, TWISTER, SMOKESCREEN, AGILITY ; Réaliste (Valentin)
	db 51, DRAGONAIR,  THUNDER, BLIZZARD, SLAM, SAFEGUARD ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (4)
	db "CODY@", TRAINERTYPE_MOVES
	db 51, KINGDRA,    SURF, TWISTER, SMOKESCREEN, AGILITY ; Réaliste (Valentin)
	db 51, KINGDRA,    HYDRO_PUMP, TWISTER, BLIZZARD, AGILITY ; Réaliste (Valentin)
	db 51, LAPRAS,     ICE_BEAM, SURF, CONFUSE_RAY, BODY_SLAM ; Réaliste (Valentin)
	db 52, GYARADOS,   HYDRO_PUMP, RAIN_DANCE, BITE, BLIZZARD ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (5)
	db "MIKE@", TRAINERTYPE_MOVES
	db 51, DRAGONAIR,  FIRE_BLAST, SURF, AGILITY, TWISTER ; Réaliste (Valentin)
	db 51, CHARIZARD,  FLAMETHROWER, WING_ATTACK, SLASH, DRAGON_RAGE ; Réaliste (Valentin)
	db 51, AERODACTYL, WING_ATTACK, ANCIENTPOWER, BITE, FIRE_BLAST ; Réaliste (Valentin)
	db 52, DRAGONAIR,  THUNDER_WAVE, SURF, SLAM, TWISTER ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (6)
	db "GAVEN@", TRAINERTYPE_MOVES
	db 60, VICTREEBEL, RAZOR_LEAF, SLEEP_POWDER, ACID, WRAP ; Réaliste (Valentin)
	db 60, KINGLER,    CRABHAMMER, STOMP, GUILLOTINE, SURF ; Réaliste (Valentin)
	db 60, FLAREON,    FIRE_SPIN, BITE, QUICK_ATTACK, TAKE_DOWN ; Réaliste (Valentin)
	db 60, SCIZOR,     METAL_CLAW, SLASH, SWORDS_DANCE, AGILITY ; Réaliste (Valentin)
	db 61, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (7)
	db "GAVEN@", TRAINERTYPE_MOVES
	db 66, VICTREEBEL, RAZOR_LEAF, SLEEP_POWDER, ACID, WRAP ; Réaliste (Valentin)
	db 66, KINGLER,    CRABHAMMER, STOMP, GUILLOTINE, SURF ; Réaliste (Valentin)
	db 66, FLAREON,    FIRE_SPIN, BITE, QUICK_ATTACK, TAKE_DOWN ; Réaliste (Valentin)
	db 66, SCIZOR,     METAL_CLAW, SLASH, SWORDS_DANCE, AGILITY ; Réaliste (Valentin)
	db 67, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (8)
	db "RYAN@", TRAINERTYPE_MOVES
	db 50, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, SAND_ATTACK, AGILITY ; Réaliste (Valentin)
	db 51, ELECTABUZZ, THUNDER, CROSS_CHOP, ICE_PUNCH, FIRE_PUNCH ; Réaliste (Valentin)
	db 51, MAGMAR,     FLAMETHROWER, THUNDERPUNCH, CROSS_CHOP, CONFUSE_RAY ; Réaliste (Valentin)
	db 52, HERACROSS,  HORN_ATTACK, REVERSAL, COUNTER, ENDURE ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (9)
	db "JAKE@", TRAINERTYPE_MOVES
	db 54, PARASECT,   SPORE, SLASH, SOLARBEAM, SUNNY_DAY ; Réaliste (Valentin)
	db 55, GOLDUCK,    HYDRO_PUMP, CONFUSION, BLIZZARD, DISABLE ; Réaliste (Valentin)
	db 55, PRIMEAPE,   CROSS_CHOP, THRASH, ROCK_SLIDE, ICE_PUNCH ; Réaliste (Valentin)
	db 56, SKARMORY,   DRILL_PECK, AGILITY, SAND_ATTACK, FLY ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (10)
	db "GAVEN@", TRAINERTYPE_MOVES
	db 54, VICTREEBEL, RAZOR_LEAF, SLUDGE_BOMB, SOLARBEAM, SLEEP_POWDER ; Réaliste (Valentin)
	db 55, KINGLER,    CRABHAMMER, SURF, GUILLOTINE, BLIZZARD ; Réaliste (Valentin)
	db 55, FLAREON,    FIRE_BLAST, QUICK_ATTACK, BITE, SHADOW_BALL ; Réaliste (Valentin)
	db 56, SCIZOR,     METAL_CLAW, SLASH, SWORDS_DANCE, AGILITY ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (11)
	db "BLAKE@", TRAINERTYPE_MOVES
	db 44, MAGNETON,   THUNDER, LOCK_ON, TRI_ATTACK, THUNDER_WAVE ; Réaliste (Valentin)
	db 44, QUAGSIRE,   EARTHQUAKE, SURF, AMNESIA, SLUDGE_BOMB ; Réaliste (Valentin)
	db 44, EXEGGUTOR,  SOLARBEAM, SUNNY_DAY, SLEEP_POWDER, STOMP ; Réaliste (Valentin)
	db 45, LANTURN,    SURF, THUNDER, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (12)
	db "BRIAN@", TRAINERTYPE_MOVES
	db 44, SANDSLASH,  SLASH, EARTHQUAKE, SWIFT, POISON_STING ; Réaliste (Valentin)
	db 44, DUGTRIO,    EARTHQUAKE, SLASH, TRI_ATTACK, SAND_ATTACK ; Réaliste (Valentin)
	db 44, GOLEM,      EARTHQUAKE, ROCK_SLIDE, EXPLOSION, DEFENSE_CURL ; Réaliste (Valentin)
	db 45, STEELIX,    SLAM, IRON_TAIL, EARTHQUAKE, SANDSTORM ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (13)
	db "ERICK@", TRAINERTYPE_NORMAL
	db 11, BULBASAUR
	db 11, CHARMANDER
	db 11, SQUIRTLE
	db -1 ; end

	; COOLTRAINERM (14)
	db "ANDY@", TRAINERTYPE_NORMAL
	db 11, BULBASAUR
	db 11, CHARMANDER
	db 11, SQUIRTLE
	db -1 ; end

	; COOLTRAINERM (15)
	db "TYLER@", TRAINERTYPE_NORMAL
	db 11, BULBASAUR
	db 11, CHARMANDER
	db 11, SQUIRTLE
	db -1 ; end

	; COOLTRAINERM (16)
	db "SEAN@", TRAINERTYPE_NORMAL
	db 39, FLAREON
	db 39, TANGELA
	db 39, TAUROS
	db -1 ; end

	; COOLTRAINERM (17)
	db "KEVIN@", TRAINERTYPE_MOVES
	db 60, RHYDON,     STOMP, FURY_ATTACK, HORN_DRILL, ROCK_SLIDE ; Réaliste (Valentin)
	db 60, CHARIZARD,  FLAMETHROWER, WING_ATTACK, EARTHQUAKE, SLASH ; Réaliste (Valentin)
	db 61, BLASTOISE,  SURF, ICE_BEAM, EARTHQUAKE, RAPID_SPIN ; Réaliste (Valentin)
	db 62, VENUSAUR,   RAZOR_LEAF, SLEEP_POWDER, LEECH_SEED, GROWTH ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (18)
	db "STEVE@", TRAINERTYPE_NORMAL
	db 16, BULBASAUR
	db 16, CHARMANDER
	db 16, SQUIRTLE
	db -1 ; end

	; COOLTRAINERM (19)
	db "ALLEN@", TRAINERTYPE_MOVES
	db 40, CHARIZARD,  FLAMETHROWER, WING_ATTACK, SLASH, ROCK_SLIDE ; Réaliste (Valentin)
	db 40, ELECTABUZZ, THUNDERPUNCH, CROSS_CHOP, FIRE_PUNCH, ICE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERM (20)
	db "DARIN@", TRAINERTYPE_MOVES
	db 51, DRAGONAIR,  WRAP, SURF, DRAGON_RAGE, SLAM ; Réaliste (Valentin)
	db 51, AERODACTYL, WING_ATTACK, ANCIENTPOWER, BITE, FIRE_BLAST ; Réaliste (Valentin)
	db 52, KINGDRA,    SURF, TWISTER, SMOKESCREEN, AGILITY ; Réaliste (Valentin)
	db 52, GYARADOS,   WATERFALL, BITE, TWISTER, THUNDER ; Réaliste (Valentin)
	db -1 ; end

CooltrainerFGroup:
	; COOLTRAINERF (1)
	db "GWEN@", TRAINERTYPE_MOVES
	db 38, FLAREON,    FIRE_SPIN, BITE, QUICK_ATTACK, SAND_ATTACK ; Réaliste (Valentin)
	db 38, VAPOREON,   SURF, AURORA_BEAM, BITE, QUICK_ATTACK ; Réaliste (Valentin)
	db 38, JOLTEON,    THUNDERSHOCK, PIN_MISSILE, DOUBLE_KICK, QUICK_ATTACK ; Réaliste (Valentin)
	db 39, UMBREON,    FAINT_ATTACK, CONFUSE_RAY, PURSUIT, SAND_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (2)
	db "LOIS@", TRAINERTYPE_MOVES
	db 38, JUMPLUFF,   LEECH_SEED, SLEEP_POWDER, MEGA_DRAIN, REFLECT ; Réaliste (Valentin)
	db 38, NINETALES,  FLAMETHROWER, CONFUSE_RAY, SAFEGUARD, HYPNOSIS ; Réaliste (Valentin)
	db 38, ESPEON,     PSYBEAM, SHADOW_BALL, QUICK_ATTACK, BITE ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (3)
	db "FRAN@", TRAINERTYPE_MOVES
	db 51, KINGDRA,    HYDRO_PUMP, TWISTER, BLIZZARD, AGILITY ; Réaliste (Valentin)
	db 51, CHARIZARD,  FLAMETHROWER, WING_ATTACK, SLASH, DRAGON_RAGE ; Réaliste (Valentin)
	db 52, DRAGONAIR,  FIRE_BLAST, SURF, AGILITY, TWISTER ; Réaliste (Valentin)
	db 53, GYARADOS,   WATERFALL, BITE, TWISTER, THUNDER ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (4)
	db "LOLA@", TRAINERTYPE_MOVES
	db 50, KINGDRA,    HYDRO_PUMP, TWISTER, BLIZZARD, AGILITY ; Réaliste (Valentin)
	db 50, AMPHAROS,   THUNDER, FIRE_PUNCH, THUNDER_WAVE, LIGHT_SCREEN ; Réaliste (Valentin)
	db 51, DRAGONAIR,  THUNDER, BLIZZARD, SLAM, SAFEGUARD ; Réaliste (Valentin)
	db 52, AERODACTYL, WING_ATTACK, ANCIENTPOWER, BITE, FIRE_BLAST ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (5)
	db "KATE@", TRAINERTYPE_MOVES
	db 38, CLOYSTER,   SURF, AURORA_BEAM, PROTECT, SPIKES ; Réaliste (Valentin)
	db 38, DEWGONG,    AURORA_BEAM, SURF, REST, TAKE_DOWN ; Réaliste (Valentin)
	db 38, JYNX,       LOVELY_KISS, ICE_PUNCH, PSYCHIC_M, DOUBLESLAP ; Réaliste (Valentin)
	db 39, CLOYSTER,   SURF, AURORA_BEAM, SUPERSONIC, RAPID_SPIN ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (6)
	db "IRENE@", TRAINERTYPE_MOVES
	db 38, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 38, QUAGSIRE,   SURF, AMNESIA, SLAM, MUD_SLAP ; Réaliste (Valentin)
	db 38, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db 39, SEAKING,    SURF, HORN_ATTACK, SUPERSONIC, FLAIL ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (7)
	db "KELLY@", TRAINERTYPE_MOVES
	db 50, AZUMARILL,  SURF, DOUBLE_EDGE, ICE_PUNCH, RAIN_DANCE ; Réaliste (Valentin)
	db 51, BLASTOISE,  SURF, BITE, ICE_PUNCH, PROTECT ; Réaliste (Valentin)
	db 51, LAPRAS,     ICE_BEAM, SURF, THUNDER, SING ; Réaliste (Valentin)
	db 52, STARMIE,    SURF, THUNDER, BLIZZARD, RECOVER ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (8)
	db "JOYCE@", TRAINERTYPE_MOVES
	db 54, RAICHU,     THUNDER, IRON_TAIL, AGILITY, THUNDER_WAVE ; Réaliste (Valentin)
	db 54, VAPOREON,   SURF, AURORA_BEAM, ACID_ARMOR, REST ; Réaliste (Valentin)
	db 55, JOLTEON,    THUNDER, PIN_MISSILE, DOUBLE_KICK, AGILITY ; Réaliste (Valentin)
	db 56, BLASTOISE,  HYDRO_PUMP, BITE, ICE_PUNCH, PROTECT ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (9)
	db "BETH@", TRAINERTYPE_MOVES
	db 54, RAPIDASH,   FIRE_BLAST, STOMP, AGILITY, TAKE_DOWN ; Réaliste (Valentin)
	db 54, NINETALES,  FLAMETHROWER, CONFUSE_RAY, HYPNOSIS, REST ; Réaliste (Valentin)
	db 55, ARCANINE,   EXTREMESPEED, FIRE_BLAST, BITE, TAKE_DOWN ; Réaliste (Valentin)
	db 56, FLAREON,    FLAMETHROWER, QUICK_ATTACK, BITE, TAKE_DOWN ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (10)
	db "REENA@", TRAINERTYPE_MOVES
	db 44, STARMIE,    SURF, THUNDER, BLIZZARD, RECOVER ; Réaliste (Valentin)
	db 44, NIDOQUEEN,  EARTHQUAKE, BODY_SLAM, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 44, NIDOKING,   EARTHQUAKE, THRASH, BLIZZARD, HORN_DRILL ; Réaliste (Valentin)
	db 45, STARMIE,    SURF, BLIZZARD, THUNDER, RAPID_SPIN ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (11)
	db "MEGAN@", TRAINERTYPE_MOVES
	db 44, VENUSAUR,   SOLARBEAM, SUNNY_DAY, RAZOR_LEAF, SLEEP_POWDER ; Réaliste (Valentin)
	db 44, BELLOSSOM,  PETAL_DANCE, SOLARBEAM, SUNNY_DAY, STUN_SPORE ; Réaliste (Valentin)
	db 44, JUMPLUFF,   LEECH_SEED, SLEEP_POWDER, STUN_SPORE, MEGA_DRAIN ; Réaliste (Valentin)
	db 45, VENUSAUR,   SOLARBEAM, SYNTHESIS, LEECH_SEED, GROWTH ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (12)
	db "BETH@", TRAINERTYPE_MOVES
	db 60, NINETALES,  FLAMETHROWER, CONFUSE_RAY, QUICK_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db 60, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db 60, FLAREON,    FIRE_SPIN, BITE, QUICK_ATTACK, TAKE_DOWN ; Réaliste (Valentin)
	db 60, RAPIDASH,   STOMP, FIRE_SPIN, TAKE_DOWN, AGILITY ; Réaliste (Valentin)
	db 61, MAGMAR,     FIRE_PUNCH, CONFUSE_RAY, SMOKESCREEN, FLAMETHROWER ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (13)
	db "CAROL@", TRAINERTYPE_NORMAL
	db 39, ELECTRODE
	db 39, STARMIE
	db 39, NINETALES
	db -1 ; end

	; COOLTRAINERF (14)
	db "QUINN@", TRAINERTYPE_MOVES
	db 60, VENUSAUR,   RAZOR_LEAF, SLEEP_POWDER, LEECH_SEED, GROWTH ; Réaliste (Valentin)
	db 60, STARMIE,    SURF, RECOVER, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 61, NIDOQUEEN,  BODY_SLAM, DOUBLE_KICK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 62, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (15)
	db "EMMA@", TRAINERTYPE_MOVES
	db 38, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db 38, POLITOED,   SURF, BODY_SLAM, HYPNOSIS, BLIZZARD ; Réaliste (Valentin)
	db 38, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db 39, AZUMARILL,  SURF, DOUBLE_EDGE, RAIN_DANCE, ICE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (16)
	db "CYBIL@", TRAINERTYPE_MOVES
	db 40, BUTTERFREE, SLEEP_POWDER, PSYBEAM, GUST, POISONPOWDER ; Réaliste (Valentin)
	db 40, BELLOSSOM,  PETAL_DANCE, SLEEP_POWDER, MOONLIGHT, ACID ; Réaliste (Valentin)
	db 40, QUAGSIRE,   EARTHQUAKE, SURF, AMNESIA, ICE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (17)
	db "JENN@", TRAINERTYPE_MOVES
	db 38, STARMIE,    SURF, RECOVER, SWIFT, RAPID_SPIN ; Réaliste (Valentin)
	db 38, DEWGONG,    AURORA_BEAM, SURF, REST, TAKE_DOWN ; Réaliste (Valentin)
	db 38, KINGDRA,     SURF, TWISTER, SMOKESCREEN, AGILITY ; Réaliste (Valentin)
	db 39, STARMIE,    BUBBLEBEAM, RECOVER, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (18)
	db "BETH@", TRAINERTYPE_MOVES
	db 66, NINETALES,  FLAMETHROWER, CONFUSE_RAY, QUICK_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db 66, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db 66, FLAREON,    FIRE_SPIN, BITE, QUICK_ATTACK, TAKE_DOWN ; Réaliste (Valentin)
	db 66, RAPIDASH,   STOMP, FIRE_SPIN, TAKE_DOWN, AGILITY ; Réaliste (Valentin)
	db 67, MAGMAR,     FIRE_PUNCH, CONFUSE_RAY, SMOKESCREEN, FLAMETHROWER ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (19)
	db "REENA@", TRAINERTYPE_MOVES
	db 60, NIDOQUEEN,  BODY_SLAM, DOUBLE_KICK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 60, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db 60, STARMIE,    SURF, RECOVER, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 60, STARMIE,    SURF, RECOVER, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 61, LAPRAS,     SURF, ICE_BEAM, CONFUSE_RAY, BODY_SLAM ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (20)
	db "REENA@", TRAINERTYPE_MOVES
	db 66, NIDOQUEEN,  BODY_SLAM, DOUBLE_KICK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 66, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db 66, STARMIE,    SURF, RECOVER, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 66, STARMIE,    SURF, RECOVER, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 67, LAPRAS,     SURF, ICE_BEAM, CONFUSE_RAY, BODY_SLAM ; Réaliste (Valentin)
	db -1 ; end

	; COOLTRAINERF (21)
	db "CARA@", TRAINERTYPE_MOVES
	db 50, KINGDRA,    SURF, TWISTER, SMOKESCREEN, AGILITY ; Réaliste (Valentin)
	db 50, LANTURN,    SURF, THUNDER, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db 50, STARMIE,    SURF, THUNDER, BLIZZARD, RECOVER ; Réaliste (Valentin)
	db 51, KINGDRA,    HYDRO_PUMP, TWISTER, BLIZZARD, AGILITY ; Réaliste (Valentin)
	db -1 ; end

BeautyGroup:
	; BEAUTY (1)
	db "VICTORIA@", TRAINERTYPE_MOVES
	db 25, FURRET,     QUICK_ATTACK, DEFENSE_CURL, SLASH, PURSUIT ; Réaliste (Valentin)
	db 25, FURRET,     FURY_SWIPES, QUICK_ATTACK, DEFENSE_CURL, SLAM ; Réaliste (Valentin)
	db 26, FURRET,     SLASH, QUICK_ATTACK, SLAM, PURSUIT ; Réaliste (Valentin)
	db -1 ; end

	; BEAUTY (2)
	db "SAMANTHA@", TRAINERTYPE_MOVES
	db 25, MEOWTH,     BITE, PAY_DAY, HYPNOSIS, SCRATCH ; Réaliste (Valentin)
	db 26, MEOWTH,     BITE, PAY_DAY, CHARM, GROWL ; Réaliste (Valentin)
	db -1 ; end

	; BEAUTY (3)
	db "JULIE@", TRAINERTYPE_NORMAL
	db 17, SENTRET
	db -1 ; end

	; BEAUTY (4)
	db "JACLYN@", TRAINERTYPE_NORMAL
	db 17, SENTRET
	db -1 ; end

	; BEAUTY (5)
	db "BRENDA@", TRAINERTYPE_NORMAL
	db 18, FURRET
	db -1 ; end

	; BEAUTY (6)
	db "CASSIE@", TRAINERTYPE_NORMAL
	db 31, VILEPLUME
	db 38, BUTTERFREE
	db -1 ; end

	; BEAUTY (7)
	db "CAROLINE@", TRAINERTYPE_NORMAL
	db 33, MARILL
	db 36, SEEL
	db 33, MARILL
	db -1 ; end

	; BEAUTY (8)
	db "CARLENE@", TRAINERTYPE_NORMAL
	db 17, SENTRET
	db -1 ; end

	; BEAUTY (9)
	db "JESSICA@", TRAINERTYPE_NORMAL
	db 17, SENTRET
	db -1 ; end

	; BEAUTY (10)
	db "RACHAEL@", TRAINERTYPE_NORMAL
	db 17, SENTRET
	db -1 ; end

	; BEAUTY (11)
	db "ANGELICA@", TRAINERTYPE_NORMAL
	db 17, SENTRET
	db -1 ; end

	; BEAUTY (12)
	db "KENDRA@", TRAINERTYPE_NORMAL
	db 17, SENTRET
	db -1 ; end

	; BEAUTY (13)
	db "VERONICA@", TRAINERTYPE_NORMAL
	db 17, SENTRET
	db -1 ; end

	; BEAUTY (14)
	db "JULIA@", TRAINERTYPE_MOVES
	db 60, PARASECT,   SPORE, SLASH, LEECH_LIFE, STUN_SPORE ; Réaliste (Valentin)
	db 60, EXEGGUTOR,  PSYCHIC_M, EGG_BOMB, SLEEP_POWDER, LEECH_SEED ; Réaliste (Valentin)
	db 61, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 62, BELLOSSOM,  PETAL_DANCE, SOLARBEAM, SUNNY_DAY, STUN_SPORE ; Réaliste (Valentin)
	db -1 ; end

	; BEAUTY (15)
	db "THERESA@", TRAINERTYPE_NORMAL
	db 17, SENTRET
	db -1 ; end

	; BEAUTY (16)
	db "VALERIE@", TRAINERTYPE_MOVES
	db 37, JUMPLUFF,   LEECH_SEED, SLEEP_POWDER, MEGA_DRAIN, REFLECT ; Réaliste (Valentin)
	db 37, BELLOSSOM,  PETAL_DANCE, SLEEP_POWDER, MOONLIGHT, ACID ; Réaliste (Valentin)
	db -1 ; end

	; BEAUTY (17)
	db "OLIVIA@", TRAINERTYPE_MOVES
	db 37, CORSOLA,    SURF, RECOVER, MIRROR_COAT, SPIKE_CANNON ; Réaliste (Valentin)
	db 37, JYNX,       LOVELY_KISS, PSYCHIC_M, ICE_PUNCH, NIGHTMARE ; Réaliste (Valentin)
	db -1 ; end

PokemaniacGroup:
	; POKEMANIAC (1)
	db "LARRY@", TRAINERTYPE_MOVES
	db 17, SLOWPOKE,   CURSE, WATER_GUN, HEADBUTT, SAFEGUARD ; Réaliste (Valentin)
	db 17, KOFFING,    SMOG, POISON_GAS, SELFDESTRUCT, TACKLE ; Réaliste (Valentin)
	db -1 ; end

	; POKEMANIAC (2)
	db "ANDREW@", TRAINERTYPE_MOVES
	db 29, MAROWAK,    BONEMERANG, HEADBUTT, FOCUS_ENERGY, LEER ; Réaliste (Valentin)
	db 29, RHYHORN,    STOMP, FURY_ATTACK, HORN_ATTACK, ROCK_SLIDE ; Réaliste (Valentin)
	db 29, LICKITUNG,  STOMP, WRAP, SUPERSONIC, DEFENSE_CURL ; Réaliste (Valentin)
	db 30, MAROWAK,    BONEMERANG, RAGE, DIG, FOCUS_ENERGY ; Réaliste (Valentin)
	db -1 ; end

	; POKEMANIAC (3)
	db "CALVIN@", TRAINERTYPE_MOVES
	db 29, KANGASKHAN, MEGA_PUNCH, BITE, TAIL_WHIP, COMET_PUNCH ; Réaliste (Valentin)
	db 29, PORYGON,    PSYBEAM, RECOVER, AGILITY, CONVERSION ; Réaliste (Valentin)
	db 29, LICKITUNG,  STOMP, SUPERSONIC, BODY_SLAM, ROLLOUT ; Réaliste (Valentin)
	db 30, KANGASKHAN, MEGA_PUNCH, BITE, LEER, ROCK_SMASH ; Réaliste (Valentin)
	db -1 ; end

	; POKEMANIAC (4)
	db "SHANE@", TRAINERTYPE_MOVES
	db 37, NIDOQUEEN,  BODY_SLAM, THUNDER, ICE_PUNCH, MUD_SLAP ; Réaliste (Valentin)
	db 38, KANGASKHAN, MEGA_PUNCH, ICE_PUNCH, THUNDERPUNCH, BITE ; Réaliste (Valentin)
	db -1 ; end

	; POKEMANIAC (5)
	db "BEN@", TRAINERTYPE_MOVES
	db 37, SLOWBRO,    WITHDRAW, SURF, CONFUSION, CURSE ; Réaliste (Valentin)
	db 38, RHYDON,     CRUNCH, ROCK_SLIDE, DIG, THUNDER ; Réaliste (Valentin)
	db -1 ; end

	; POKEMANIAC (6)
	db "BRENT@", TRAINERTYPE_MOVES
	db 37, LICKITUNG,  BELLY_DRUM, BODY_SLAM, SUPERSONIC, WRAP ; Réaliste (Valentin)
	db 38, KANGASKHAN, MEGA_PUNCH, BITE, FIRE_PUNCH, STOMP ; Réaliste (Valentin)
	db -1 ; end

	; POKEMANIAC (7)
	db "RON@", TRAINERTYPE_MOVES
	db 37, NIDOKING,   THRASH, SHADOW_BALL, THUNDER, FIRE_PUNCH ; Réaliste (Valentin)
	db 37, NIDOQUEEN,  BODY_SLAM, SURF, ICE_PUNCH, BITE ; Réaliste (Valentin)
	db -1 ; end

	; POKEMANIAC (8)
	db "ETHAN@", TRAINERTYPE_NORMAL
	db 35, RHYHORN
	db 35, RHYDON
	db -1 ; end

	; POKEMANIAC (9)
	db "BRENT@", TRAINERTYPE_MOVES
	db 41, LICKITUNG,  STOMP, SUPERSONIC, BODY_SLAM, ROLLOUT ; Réaliste (Valentin)
	db 41, PORYGON2,   TRI_ATTACK, RECOVER, PSYBEAM, AGILITY ; Réaliste (Valentin)
	db 41, SLOWBRO,    CONFUSION, SURF, DISABLE, HEADBUTT ; Réaliste (Valentin)
	db 42, KANGASKHAN, MEGA_PUNCH, BITE, COMET_PUNCH, ROCK_SMASH ; Réaliste (Valentin)
	db -1 ; end

	; POKEMANIAC (10)
	db "BRENT@", TRAINERTYPE_MOVES
	db 60, LICKITUNG,  STOMP, SUPERSONIC, BODY_SLAM, ROLLOUT ; Réaliste (Valentin)
	db 60, PORYGON2,   TRI_ATTACK, RECOVER, PSYBEAM, AGILITY ; Réaliste (Valentin)
	db 60, SLOWBRO,    CONFUSION, SURF, DISABLE, HEADBUTT ; Réaliste (Valentin)
	db 60, KANGASKHAN, MEGA_PUNCH, BITE, COMET_PUNCH, ROCK_SMASH ; Réaliste (Valentin)
	db 61, BLISSEY,    SOFTBOILED, DOUBLESLAP, MINIMIZE, SING ; Réaliste (Valentin)
	db -1 ; end

	; POKEMANIAC (11)
	db "ISSAC@", TRAINERTYPE_MOVES
	db 25, RHYHORN,    STOMP, HORN_ATTACK, FURY_ATTACK, TAIL_WHIP ; Réaliste (Valentin)
	db 26, LICKITUNG,  STOMP, WRAP, SUPERSONIC, DEFENSE_CURL ; Réaliste (Valentin)
	db -1 ; end

	; POKEMANIAC (12)
	db "DONALD@", TRAINERTYPE_MOVES
	db 25, SLOWPOKE,   CONFUSION, WATER_GUN, CURSE, SAFEGUARD ; Réaliste (Valentin)
	db 25, SLOWPOKE,   CONFUSION, CURSE, STOMP, GROWL ; Réaliste (Valentin)
	db 25, CUBONE,     BONEMERANG, HEADBUTT, LEER, FOCUS_ENERGY ; Réaliste (Valentin)
	db -1 ; end

	; POKEMANIAC (13)
	db "ZACH@", TRAINERTYPE_MOVES
	db 39, RHYDON,     HORN_DRILL, ROCK_SLIDE, DIG, FIRE_PUNCH ; Réaliste (Valentin)
	db 40, HERACROSS,  ENDURE, TAKE_DOWN, FURY_ATTACK, ROCK_SMASH ; Réaliste (Valentin)
	db -1 ; end

	; POKEMANIAC (14)
	db "BRENT@", TRAINERTYPE_MOVES
	db 66, LICKITUNG,  STOMP, SUPERSONIC, BODY_SLAM, ROLLOUT ; Réaliste (Valentin)
	db 66, PORYGON2,   TRI_ATTACK, RECOVER, PSYBEAM, AGILITY ; Réaliste (Valentin)
	db 66, SLOWBRO,    CONFUSION, SURF, DISABLE, HEADBUTT ; Réaliste (Valentin)
	db 66, KANGASKHAN, MEGA_PUNCH, BITE, COMET_PUNCH, ROCK_SMASH ; Réaliste (Valentin)
	db 67, BLISSEY,    SOFTBOILED, DOUBLESLAP, MINIMIZE, SING ; Réaliste (Valentin)
	db -1 ; end

	; POKEMANIAC (15)
	db "MILLER@", TRAINERTYPE_MOVES
	db 37, NIDOKING,   THRASH, MUD_SLAP, THUNDER, ICE_PUNCH ; Réaliste (Valentin)
	db 37, LICKITUNG,  DEFENSE_CURL, ROLLOUT, SUPERSONIC, STOMP ; Réaliste (Valentin)
	db 37, RHYDON,     ROCK_SLIDE, DIG, STOMP, SCARY_FACE ; Réaliste (Valentin)
	db -1 ; end

GruntMGroup:
	; GRUNTM (1)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 20, KOFFING,    SMOG, POISON_GAS, SELFDESTRUCT, TACKLE ; Réaliste (Valentin)
	db 20, EKANS,      BITE, POISON_STING, WRAP, CRUNCH ; Réaliste (Valentin)
	db 20, RATICATE,   HYPER_FANG, QUICK_ATTACK, SCARY_FACE, BITE ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (2)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 18, RATTATA,    HYPER_FANG, QUICK_ATTACK, FLAME_WHEEL, TAIL_WHIP ; Réaliste (Valentin)
	db 18, ZUBAT,      BITE, SUPERSONIC, LEECH_LIFE, QUICK_ATTACK ; Réaliste (Valentin)
	db 18, ZUBAT,      BITE, SUPERSONIC, FAINT_ATTACK, LEECH_LIFE ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (3)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, RATICATE,   SUPER_FANG, HYPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 47, ARBOK,      GLARE, SLUDGE_BOMB, CRUNCH, DIG ; Réaliste (Valentin)
	db 47, HOUNDOOM,   FLAMETHROWER, CRUNCH, FAINT_ATTACK, SHADOW_BALL ; Réaliste (Valentin)
	db 48, RATICATE,   SUPER_FANG, QUICK_ATTACK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (4)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, MUK,        SLUDGE, MINIMIZE, FIRE_PUNCH, THUNDERPUNCH ; Réaliste (Valentin)
	db 47, WEEZING,    SLUDGE, HAZE, FIRE_BLAST, SELFDESTRUCT ; Réaliste (Valentin)
	db 47, MUK,        SLUDGE_BOMB, MEAN_LOOK, ICE_PUNCH, DYNAMICPUNCH ; Réaliste (Valentin)
	db 48, WEEZING,    SLUDGE, SMOKESCREEN, FIRE_BLAST, EXPLOSION ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (5)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 46, RATICATE,   SUPER_FANG, HYPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 46, RATICATE,   SUPER_FANG, FOCUS_ENERGY, HYPER_FANG, SHADOW_BALL ; Réaliste (Valentin)
	db 47, RATICATE,   SUPER_FANG, QUICK_ATTACK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 47, RATICATE,   SUPER_FANG, SCARY_FACE, HYPER_FANG, DIG ; Réaliste (Valentin)
	db 48, RATICATE,   SUPER_FANG, HYPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (6)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db 47, MURKROW,    DRILL_PECK, NIGHT_SHADE, FAINT_ATTACK, FLY ; Réaliste (Valentin)
	db 48, CROBAT,     WING_ATTACK, SUPERSONIC, BITE, MEAN_LOOK ; Réaliste (Valentin)
	db 48, CROBAT,     FLY, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (7)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, WEEZING,    SLUDGE, HAZE, FIRE_BLAST, SELFDESTRUCT ; Réaliste (Valentin)
	db 47, MUK,        SLUDGE, MINIMIZE, FIRE_PUNCH, THUNDERPUNCH ; Réaliste (Valentin)
	db 47, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db 47, RATICATE,   SUPER_FANG, HYPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (8)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, MUK,        SLUDGE_BOMB, MEAN_LOOK, ICE_PUNCH, DYNAMICPUNCH ; Réaliste (Valentin)
	db 47, RATICATE,   SUPER_FANG, HYPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 48, HOUNDOOM,   FLAMETHROWER, CRUNCH, FAINT_ATTACK, SHADOW_BALL ; Réaliste (Valentin)
	db 49, WEEZING,    SLUDGE, SMOKESCREEN, FIRE_BLAST, EXPLOSION ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (9)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db 47, MUK,        SLUDGE, MINIMIZE, FIRE_PUNCH, THUNDERPUNCH ; Réaliste (Valentin)
	db 48, RATICATE,   SUPER_FANG, FOCUS_ENERGY, HYPER_FANG, SHADOW_BALL ; Réaliste (Valentin)
	db 49, WEEZING,    SLUDGE_BOMB, THUNDER, DESTINY_BOND, EXPLOSION ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (10)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db 47, MUK,        SLUDGE, MINIMIZE, FIRE_PUNCH, THUNDERPUNCH ; Réaliste (Valentin)
	db 47, RATICATE,   SUPER_FANG, FOCUS_ENERGY, HYPER_FANG, SHADOW_BALL ; Réaliste (Valentin)
	db 48, CROBAT,     FLY, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (11)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, MUK,        SLUDGE, MINIMIZE, FIRE_PUNCH, THUNDERPUNCH ; Réaliste (Valentin)
	db 47, WEEZING,    SLUDGE, HAZE, FIRE_BLAST, SELFDESTRUCT ; Réaliste (Valentin)
	db 47, HOUNDOOM,   FLAMETHROWER, CRUNCH, FAINT_ATTACK, SHADOW_BALL ; Réaliste (Valentin)
	db 48, RATICATE,   SUPER_FANG, HYPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (12)
	db "EXECUTIVE@", TRAINERTYPE_NORMAL
	db 37, HOUNDOUR
	db -1 ; end

	; GRUNTM (13)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, RATICATE,   SUPER_FANG, SCARY_FACE, HYPER_FANG, DIG ; Réaliste (Valentin)
	db 48, RATICATE,   SUPER_FANG, HYPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 49, RATICATE,   SUPER_FANG, FOCUS_ENERGY, HYPER_FANG, SHADOW_BALL ; Réaliste (Valentin)
	db 50, RATICATE,   SUPER_FANG, QUICK_ATTACK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (14)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, SCIZOR,     SLASH, WING_ATTACK, SWORDS_DANCE, QUICK_ATTACK ; Réaliste (Valentin)
	db 47, ARBOK,      GLARE, SLUDGE_BOMB, CRUNCH, DIG ; Réaliste (Valentin)
	db 48, RATICATE,   SUPER_FANG, HYPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 48, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (15)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, HYPNO,      HYPNOSIS, NIGHTMARE, PSYCHIC_M, THUNDERPUNCH ; Réaliste (Valentin)
	db 47, GENGAR,     HYPNOSIS, DREAM_EATER, SHADOW_BALL, DESTINY_BOND ; Réaliste (Valentin)
	db 48, MUK,        SLUDGE, MINIMIZE, FIRE_PUNCH, THUNDERPUNCH ; Réaliste (Valentin)
	db 49, WEEZING,    SLUDGE, HAZE, FIRE_BLAST, SELFDESTRUCT ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (16)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 39, RATICATE,   SUPER_FANG, HYPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 39, RATICATE,   SUPER_FANG, FOCUS_ENERGY, HYPER_FANG, SHADOW_BALL ; Réaliste (Valentin)
	db 39, RATICATE,   SUPER_FANG, QUICK_ATTACK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 39, RATICATE,   SUPER_FANG, SCARY_FACE, HYPER_FANG, MUD_SLAP ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (17)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 40, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (18)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 39, RATICATE,   SUPER_FANG, HYPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 39, MUK,        SLUDGE, MINIMIZE, FIRE_PUNCH, THUNDERPUNCH ; Réaliste (Valentin)
	db 39, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (19)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 39, WEEZING,    SLUDGE, SMOKESCREEN, FIRE_BLAST, SELFDESTRUCT ; Réaliste (Valentin)
	db 40, BEEDRILL,   TWINEEDLE, PIN_MISSILE, FOCUS_ENERGY, PURSUIT ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (20)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 39, HYPNO,      HYPNOSIS, NIGHTMARE, CONFUSION, THUNDERPUNCH ; Réaliste (Valentin)
	db 40, GLIGAR,     SLASH, ROCK_SMASH, FAINT_ATTACK, SAND_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (21)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 39, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db 39, MUK,        SLUDGE, MINIMIZE, FIRE_PUNCH, THUNDERPUNCH ; Réaliste (Valentin)
	db 40, RATICATE,   SUPER_FANG, HYPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (22)
	db "EXECUTIVE@", TRAINERTYPE_NORMAL
	db 40, GOLBAT
	db -1 ; end

	; GRUNTM (23)
	db "EXECUTIVE@", TRAINERTYPE_NORMAL
	db 33, KOFFING
	db -1 ; end

	; GRUNTM (24)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, WEEZING,    SLUDGE, SMOKESCREEN, FIRE_BLAST, EXPLOSION ; Réaliste (Valentin)
	db 47, MUK,        SLUDGE_BOMB, MEAN_LOOK, ICE_PUNCH, DYNAMICPUNCH ; Réaliste (Valentin)
	db 48, WEEZING,    SLUDGE_BOMB, THUNDER, DESTINY_BOND, EXPLOSION ; Réaliste (Valentin)
	db 48, SNEASEL,    FAINT_ATTACK, ICE_PUNCH, FURY_SWIPES, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (25)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, WEEZING,    SLUDGE, SMOKESCREEN, FIRE_BLAST, EXPLOSION ; Réaliste (Valentin)
	db 47, RATICATE,   SUPER_FANG, QUICK_ATTACK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 48, MUK,        SLUDGE_BOMB, MEAN_LOOK, ICE_PUNCH, DYNAMICPUNCH ; Réaliste (Valentin)
	db 48, RHYDON,     STOMP, ROCK_SLIDE, DIG, SCARY_FACE ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (26)
	db "GRUNT@", TRAINERTYPE_NORMAL
	db 17, RATTATA
	db 17, RATTATA
	db -1 ; end

	; GRUNTM (27)
	db "EXECUTIVE@", TRAINERTYPE_NORMAL
	db 25, ZUBAT
	db -1 ; end

	; GRUNTM (28)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 39, JYNX,       LOVELY_KISS, PSYCHIC_M, ICE_PUNCH, NIGHTMARE ; Réaliste (Valentin)
	db 39, MAGMAR,     FLAMETHROWER, CROSS_CHOP, THUNDERPUNCH, SMOKESCREEN ; Réaliste (Valentin)
	db 39, ELECTABUZZ, THUNDERPUNCH, CROSS_CHOP, FIRE_PUNCH, ICE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (29)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 18, RATTATA,    HYPER_FANG, QUICK_ATTACK, BITE, TAIL_WHIP ; Réaliste (Valentin)
	db 18, KOFFING,    SMOG, POISON_GAS, SELFDESTRUCT, TACKLE ; Réaliste (Valentin)
	db 18, EKANS,      BITE, POISON_STING, WRAP, LEER ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTM (30)
	db "GRUNT@", TRAINERTYPE_NORMAL
	db 28, GOLBAT
	db 28, GOLBAT
	db 33, ARBOK
	db -1 ; end

	; GRUNTM (31)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 60, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, MEAN_LOOK ; Réaliste (Valentin)
	db 60, ARBOK,      SLUDGE_BOMB, EARTHQUAKE, GLARE, BITE ; Réaliste (Valentin)
	db 61, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 62, HOUNDOOM,   FLAMETHROWER, CRUNCH, ROAR, PURSUIT ; Réaliste (Valentin)
	db -1 ; end

GentlemanGroup:
	; GENTLEMAN (1)
	db "PRESTON@", TRAINERTYPE_MOVES
	db 37, NINETALES,  FLAMETHROWER, CONFUSE_RAY, SAFEGUARD, HYPNOSIS ; Réaliste (Valentin)
	db 38, ARCANINE,   FLAME_WHEEL, CRUNCH, BODY_SLAM, LEER ; Réaliste (Valentin)
	db -1 ; end

	; GENTLEMAN (2)
	db "EDWARD@", TRAINERTYPE_NORMAL
	db 37, PERSIAN
	db -1 ; end

	; GENTLEMAN (3)
	db "GREGORY@", TRAINERTYPE_MOVES
	db 60, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db 60, AMPHAROS,   THUNDERPUNCH, FIRE_PUNCH, THUNDER_WAVE, COTTON_SPORE ; Réaliste (Valentin)
	db 61, PERSIAN,    SLASH, SHADOW_BALL, BITE, SCREECH ; Réaliste (Valentin)
	db 62, ELECTABUZZ, THUNDERBOLT, ICE_PUNCH, CROSS_CHOP, SWIFT ; Réaliste (Valentin)
	db -1 ; end

	; GENTLEMAN (4)
	db "VIRGIL@", TRAINERTYPE_NORMAL
	db 22, PONYTA
	db -1 ; end

	; GENTLEMAN (5)
	db "ALFRED@", TRAINERTYPE_MOVES
	db 37, NOCTOWL,    HYPNOSIS, NIGHTMARE, CONFUSION, REFLECT ; Réaliste (Valentin)
	db 37, RAPIDASH,   FIRE_BLAST, STOMP, HYPNOSIS, DOUBLE_KICK ; Réaliste (Valentin)
	db -1 ; end

SkierGroup:
	; SKIER (1)
	db "ROXANNE@", TRAINERTYPE_MOVES
	db 39, JYNX,       LOVELY_KISS, PSYCHIC_M, ICE_PUNCH, NIGHTMARE ; Réaliste (Valentin)
	db 40, SNEASEL,    FAINT_ATTACK, ICE_PUNCH, QUICK_ATTACK, SHADOW_BALL ; Réaliste (Valentin)
	db -1 ; end

	; SKIER (2)
	db "CLARISSA@", TRAINERTYPE_MOVES
	db 39, DEWGONG,    ICE_BEAM, SURF, REST, SNORE ; Réaliste (Valentin)
	db 40, DELIBIRD,   PRESENT, BLIZZARD, QUICK_ATTACK, SWIFT ; Réaliste (Valentin)
	db -1 ; end

TeacherGroup:
	; TEACHER (1)
	db "COLETTE@", TRAINERTYPE_MOVES
	db 60, CLEFABLE,   DOUBLESLAP, MOONLIGHT, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 60, WIGGLYTUFF, BODY_SLAM, SING, DOUBLESLAP, DEFENSE_CURL ; Réaliste (Valentin)
	db 61, BLISSEY,    SOFTBOILED, DOUBLESLAP, MINIMIZE, SING ; Réaliste (Valentin)
	db 62, TOGETIC,    METRONOME, ENCORE, SWEET_KISS, SAFEGUARD ; Réaliste (Valentin)
	db -1 ; end

	; TEACHER (2)
	db "HILLARY@", TRAINERTYPE_MOVES
	db 60, MAROWAK,    BONEMERANG, HEADBUTT, THRASH, FOCUS_ENERGY ; Réaliste (Valentin)
	db 60, AIPOM,      RETURN, SHADOW_BALL, AGILITY, THUNDERPUNCH ; Réaliste (Valentin)
	db 61, KANGASKHAN, MEGA_PUNCH, BITE, COMET_PUNCH, ROCK_SMASH ; Réaliste (Valentin)
	db 62, MILTANK,    BODY_SLAM, MILK_DRINK, EARTHQUAKE, ROLLOUT ; Réaliste (Valentin)
	db -1 ; end

	; TEACHER (3)
	db "SHIRLEY@", TRAINERTYPE_NORMAL
	db 39, JIGGLYPUFF
	db -1 ; end

SabrinaGroup:
	; SABRINA (1)
	db "SABRINA@", TRAINERTYPE_MOVES
	db 66, JYNX,       LOVELY_KISS, ICE_BEAM, PSYCHIC_M, DREAM_EATER ; Réaliste (Valentin)
	db 67, GIRAFARIG,  PSYCHIC_M, CRUNCH, AGILITY, BATON_PASS ; Réaliste (Valentin)
	db 67, MR__MIME,   PSYCHIC_M, REFLECT, LIGHT_SCREEN, THUNDERBOLT ; Réaliste (Valentin)
	db 68, SLOWKING,   SURF, PSYCHIC_M, AMNESIA, FLAMETHROWER ; Réaliste (Valentin)
	db 69, ESPEON,     PSYCHIC_M, SHADOW_BALL, MORNING_SUN, BITE ; Réaliste (Valentin)
	db 70, ALAKAZAM,   PSYCHIC_M, FIRE_PUNCH, RECOVER, THUNDERPUNCH ; Réaliste (Valentin)
	db -1 ; end

	; SABRINA (2) ; Réaliste : revanche après Red
	db "SABRINA@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

BugCatcherGroup:
	; BUG_CATCHER (1)
	db "DON@", TRAINERTYPE_MOVES
	db  6, CATERPIE,   TACKLE, STRING_SHOT, NO_MOVE, NO_MOVE ; Réaliste (Valentin)
	db  6, WEEDLE,     POISON_STING, STRING_SHOT, NO_MOVE, NO_MOVE ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (2)
	db "ROB@", TRAINERTYPE_MOVES
	db 60, BEEDRILL,   TWINEEDLE, PIN_MISSILE, FURY_ATTACK, FOCUS_ENERGY ; Réaliste (Valentin)
	db 60, BUTTERFREE, SLEEP_POWDER, PSYBEAM, GUST, STUN_SPORE ; Réaliste (Valentin)
	db 61, SCIZOR,     METAL_CLAW, SLASH, SWORDS_DANCE, AGILITY ; Réaliste (Valentin)
	db 62, PINSIR,     SUBMISSION, SWORDS_DANCE, RETURN, SEISMIC_TOSS ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (3)
	db "ED@", TRAINERTYPE_MOVES
	db 60, BEEDRILL,   TWINEEDLE, PIN_MISSILE, FURY_ATTACK, FOCUS_ENERGY ; Réaliste (Valentin)
	db 60, BEEDRILL,   TWINEEDLE, PIN_MISSILE, FURY_ATTACK, FOCUS_ENERGY ; Réaliste (Valentin)
	db 61, BEEDRILL,   TWINEEDLE, PIN_MISSILE, FURY_ATTACK, FOCUS_ENERGY ; Réaliste (Valentin)
	db 62, HERACROSS,  MEGAHORN, EARTHQUAKE, REVERSAL, ENDURE ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (4)
	db "WADE@", TRAINERTYPE_MOVES
	db  6, CATERPIE,   TACKLE, STRING_SHOT, NO_MOVE, NO_MOVE ; Réaliste (Valentin)
	db  6, WEEDLE,     POISON_STING, STRING_SHOT, NO_MOVE, NO_MOVE ; Réaliste (Valentin)
	db  7, METAPOD,    HARDEN, TACKLE, STRING_SHOT, NO_MOVE ; Réaliste (Valentin)
	db  7, KAKUNA,     HARDEN, POISON_STING, STRING_SHOT, NO_MOVE ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (5)
	db "BENNY@", TRAINERTYPE_MOVES
	db 19, BEEDRILL,     POISON_STING, STRING_SHOT, NO_MOVE, NO_MOVE ; Réaliste (Valentin)
	db 19, BEEDRILL,     HARDEN, POISON_STING, STRING_SHOT, NO_MOVE ; Réaliste (Valentin)
	db 20, BEEDRILL,   TWINEEDLE, FURY_ATTACK, FOCUS_ENERGY, POISON_STING ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (6)
	db "AL@", TRAINERTYPE_MOVES
	db 19, BUTTERFREE,   TACKLE, STRING_SHOT, NO_MOVE, NO_MOVE ; Réaliste (Valentin)
	db 19, BUTTERFREE,    HARDEN, TACKLE, STRING_SHOT, NO_MOVE ; Réaliste (Valentin)
	db 19, BUTTERFREE, CONFUSION, SLEEP_POWDER, STUN_SPORE, POISONPOWDER ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (7)
	db "JOSH@", TRAINERTYPE_MOVES
	db 19, PARAS,      STUN_SPORE, LEECH_LIFE, SCRATCH, POISONPOWDER ; Réaliste (Valentin)
	db 19, PARAS,      LEECH_LIFE, SCRATCH, POISONPOWDER, LIGHT_SCREEN ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (8)
	db "ARNIE@", TRAINERTYPE_MOVES
	db 25, ARIADOS,    NIGHT_SHADE, LEECH_LIFE, CONSTRICT, SCARY_FACE ; Réaliste (Valentin)
	db 26, VENONAT,    CONFUSION, POISONPOWDER, SUPERSONIC, LEECH_LIFE ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (9)
	db "KEN@", TRAINERTYPE_NORMAL
	db 33, ARIADOS
	db 36, PINSIR
	db -1 ; end

	; BUG_CATCHER (10)
	db "WADE@", TRAINERTYPE_MOVES
	db 22, BUTTERFREE, CONFUSION, SLEEP_POWDER, SUPERSONIC, STUN_SPORE ; Réaliste (Valentin)
	db 22, BEEDRILL,   TWINEEDLE, FURY_ATTACK, FOCUS_ENERGY, POISON_STING ; Réaliste (Valentin)
	db 22, LEDIAN,     COMET_PUNCH, SUPERSONIC, REFLECT, LIGHT_SCREEN ; Réaliste (Valentin)
	db 23, ARIADOS,    NIGHT_SHADE, LEECH_LIFE, SCARY_FACE, CONSTRICT ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (11)
	db "WADE@", TRAINERTYPE_MOVES
	db 38, BUTTERFREE, SLEEP_POWDER, PSYBEAM, GUST, STUN_SPORE ; Réaliste (Valentin)
	db 38, BEEDRILL,   TWINEEDLE, PIN_MISSILE, FURY_ATTACK, FOCUS_ENERGY ; Réaliste (Valentin)
	db 38, LEDIAN,     COMET_PUNCH, ICE_PUNCH, THUNDERPUNCH, REFLECT ; Réaliste (Valentin)
	db 39, ARIADOS,    NIGHT_SHADE, LEECH_LIFE, SLUDGE_BOMB, SPIDER_WEB ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (12)
	db "DOUG@", TRAINERTYPE_MOVES
	db 60, ARIADOS,    NIGHT_SHADE, LEECH_LIFE, SLUDGE_BOMB, SPIDER_WEB ; Réaliste (Valentin)
	db 60, LEDIAN,     COMET_PUNCH, ICE_PUNCH, THUNDERPUNCH, REFLECT ; Réaliste (Valentin)
	db 61, VENOMOTH,   PSYBEAM, SLEEP_POWDER, GUST, SLUDGE_BOMB ; Réaliste (Valentin)
	db 62, FORRETRESS, EXPLOSION, SPIKES, RAPID_SPIN, TAKE_DOWN ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (13)
	db "ARNIE@", TRAINERTYPE_MOVES
	db 38, VENOMOTH,   PSYBEAM, SLEEP_POWDER, GUST, SLUDGE_BOMB ; Réaliste (Valentin)
	db 38, ARIADOS,    NIGHT_SHADE, LEECH_LIFE, SLUDGE_BOMB, SPIDER_WEB ; Réaliste (Valentin)
	db 38, PARASECT,   SPORE, SLASH, LEECH_LIFE, STUN_SPORE ; Réaliste (Valentin)
	db 39, YANMA,      WING_ATTACK, SONICBOOM, SUPERSONIC, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (14)
	db "ARNIE@", TRAINERTYPE_MOVES
	db 50, VENOMOTH,   PSYBEAM, SLEEP_POWDER, GUST, SLUDGE_BOMB ; Réaliste (Valentin)
	db 50, ARIADOS,    NIGHT_SHADE, LEECH_LIFE, SLUDGE_BOMB, SPIDER_WEB ; Réaliste (Valentin)
	db 50, PARASECT,   SPORE, SLASH, LEECH_LIFE, STUN_SPORE ; Réaliste (Valentin)
	db 51, YANMA,      WING_ATTACK, SONICBOOM, SUPERSONIC, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (15)
	db "WADE@", TRAINERTYPE_MOVES
	db 50, BUTTERFREE, SLEEP_POWDER, PSYBEAM, GUST, STUN_SPORE ; Réaliste (Valentin)
	db 50, BEEDRILL,   TWINEEDLE, PIN_MISSILE, FURY_ATTACK, FOCUS_ENERGY ; Réaliste (Valentin)
	db 50, LEDIAN,     COMET_PUNCH, ICE_PUNCH, THUNDERPUNCH, REFLECT ; Réaliste (Valentin)
	db 51, ARIADOS,    NIGHT_SHADE, LEECH_LIFE, SLUDGE_BOMB, SPIDER_WEB ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (16)
	db "WADE@", TRAINERTYPE_MOVES
	db 60, BUTTERFREE, SLEEP_POWDER, PSYBEAM, GUST, STUN_SPORE ; Réaliste (Valentin)
	db 60, BEEDRILL,   TWINEEDLE, PIN_MISSILE, FURY_ATTACK, FOCUS_ENERGY ; Réaliste (Valentin)
	db 60, LEDIAN,     COMET_PUNCH, ICE_PUNCH, THUNDERPUNCH, REFLECT ; Réaliste (Valentin)
	db 60, ARIADOS,    NIGHT_SHADE, LEECH_LIFE, SLUDGE_BOMB, SPIDER_WEB ; Réaliste (Valentin)
	db 61, SCIZOR,     METAL_CLAW, SLASH, SWORDS_DANCE, AGILITY ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (17)
	db "ARNIE@", TRAINERTYPE_MOVES
	db 60, VENOMOTH,   PSYBEAM, SLEEP_POWDER, GUST, SLUDGE_BOMB ; Réaliste (Valentin)
	db 60, ARIADOS,    NIGHT_SHADE, LEECH_LIFE, SLUDGE_BOMB, SPIDER_WEB ; Réaliste (Valentin)
	db 60, PARASECT,   SPORE, SLASH, LEECH_LIFE, STUN_SPORE ; Réaliste (Valentin)
	db 60, YANMA,      WING_ATTACK, SONICBOOM, SUPERSONIC, QUICK_ATTACK ; Réaliste (Valentin)
	db 61, SCIZOR,     METAL_CLAW, SLASH, SWORDS_DANCE, AGILITY ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (18)
	db "ARNIE@", TRAINERTYPE_MOVES
	db 66, VENOMOTH,   PSYBEAM, SLEEP_POWDER, GUST, SLUDGE_BOMB ; Réaliste (Valentin)
	db 66, ARIADOS,    NIGHT_SHADE, LEECH_LIFE, SLUDGE_BOMB, SPIDER_WEB ; Réaliste (Valentin)
	db 66, PARASECT,   SPORE, SLASH, LEECH_LIFE, STUN_SPORE ; Réaliste (Valentin)
	db 66, YANMA,      WING_ATTACK, SONICBOOM, SUPERSONIC, QUICK_ATTACK ; Réaliste (Valentin)
	db 67, SCIZOR,     METAL_CLAW, SLASH, SWORDS_DANCE, AGILITY ; Réaliste (Valentin)
	db -1 ; end

	; BUG_CATCHER (19)
	db "WAYNE@", TRAINERTYPE_MOVES
	db 24, PARASECT,      STUN_SPORE, LEECH_LIFE, POISONPOWDER, SCRATCH ; Réaliste (Valentin)
	db 24, LEDIAN,     COMET_PUNCH, PSYBEAM, LIGHT_SCREEN, SAFEGUARD ; Réaliste (Valentin)
	db 25, BEEDRILL,   TWINEEDLE, FURY_ATTACK, FOCUS_ENERGY, RAGE ; Réaliste (Valentin)
	db -1 ; end

FisherGroup:
	; FISHER (1)
	db "JUSTIN@", TRAINERTYPE_MOVES
	db 15, MAGIKARP,   TACKLE, SPLASH, NO_MOVE, NO_MOVE ; Réaliste (Valentin)
	db 15, MAGIKARP,   TACKLE, SPLASH, NO_MOVE, NO_MOVE ; Réaliste (Valentin)
	db 15, MAGIKARP,   TACKLE, SPLASH, NO_MOVE, NO_MOVE ; Réaliste (Valentin)
	db 17, MAGIKARP,   TACKLE, SPLASH, NO_MOVE, NO_MOVE ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (2)
	db "RALPH@", TRAINERTYPE_MOVES
	db 16, GOLDEEN,    HORN_ATTACK, SUPERSONIC, PSYBEAM, TAIL_WHIP ; Réaliste (Valentin)
	db 16, TENTACOOL,  POISON_STING, CONSTRICT, SUPERSONIC, AURORA_BEAM ; Réaliste (Valentin)
	db 16, QWILFISH,   SPIKES, POISON_STING, BUBBLEBEAM, HARDEN ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (3)
	db "ARNOLD@", TRAINERTYPE_MOVES
	db 60, TENTACRUEL, SURF, WRAP, SUPERSONIC, SLUDGE_BOMB ; Réaliste (Valentin)
	db 60, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db 61, KINGLER,    CRABHAMMER, STOMP, GUILLOTINE, SURF ; Réaliste (Valentin)
	db 62, OCTILLERY,  OCTAZOOKA, PSYBEAM, AURORA_BEAM, SUPERSONIC ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (4)
	db "KYLE@", TRAINERTYPE_MOVES
	db 60, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 60, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db 61, POLITOED,   SURF, ICE_BEAM, HYPNOSIS, BODY_SLAM ; Réaliste (Valentin)
	db 62, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (5)
	db "HENRY@", TRAINERTYPE_MOVES
	db 16, POLIWAG,    HYPNOSIS, WATER_GUN, BUBBLEBEAM, MIND_READER ; Réaliste (Valentin)
	db 16, POLIWAG,    WATER_GUN, HYPNOSIS, MIST, MUD_SLAP ; Réaliste (Valentin)
	db 16, SLOWPOKE,   CURSE, WATER_GUN, HEADBUTT, GROWL ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (6)
	db "MARVIN@", TRAINERTYPE_MOVES
	db 37, GYARADOS,   THRASH, SURF, TWISTER, LEER ; Réaliste (Valentin)
	db 38, GYARADOS,   BITE, SURF, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (7)
	db "TULLY@", TRAINERTYPE_MOVES
	db 37, SEAKING,    SURF, HORN_ATTACK, SUPERSONIC, FLAIL ; Réaliste (Valentin)
	db 37, QWILFISH,   SPIKES, SLUDGE_BOMB, SURF, SUPERSONIC ; Réaliste (Valentin)
	db 38, LANTURN,    SURF, SPARK, CONFUSE_RAY, THUNDER_WAVE ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (8)
	db "ANDRE@", TRAINERTYPE_MOVES
	db 37, SEADRA,     SURF, OCTAZOOKA, TWISTER, SMOKESCREEN ; Réaliste (Valentin)
	db 38, GYARADOS,   THRASH, SURF, TWISTER, LEER ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (9)
	db "RAYMOND@", TRAINERTYPE_MOVES
	db 37, SEAKING,    SURF, HORN_ATTACK, SUPERSONIC, FLAIL ; Réaliste (Valentin)
	db 38, VAPOREON,   SURF, AURORA_BEAM, BITE, SAND_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (10)
	db "WILTON@", TRAINERTYPE_MOVES
	db 39, QWILFISH,   SPIKES, SLUDGE_BOMB, SURF, SUPERSONIC ; Réaliste (Valentin)
	db 39, OCTILLERY,  LOCK_ON, OCTAZOOKA, PSYBEAM, AURORA_BEAM ; Réaliste (Valentin)
	db 40, SEAKING,    SURF, HORN_ATTACK, SUPERSONIC, FLAIL ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (11)
	db "EDGAR@", TRAINERTYPE_MOVES
	db 39, OCTILLERY,  LOCK_ON, OCTAZOOKA, PSYBEAM, AURORA_BEAM ; Réaliste (Valentin)
	db 40, GYARADOS,   THRASH, SURF, TWISTER, LEER ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (12)
	db "JONAH@", TRAINERTYPE_NORMAL
	db 28, SHELLDER
	db 32, OCTILLERY
	db 28, REMORAID
	db 32, CLOYSTER
	db -1 ; end

	; FISHER (13)
	db "MARTIN@", TRAINERTYPE_MOVES
	db 60, OCTILLERY,  OCTAZOOKA, PSYBEAM, AURORA_BEAM, SUPERSONIC ; Réaliste (Valentin)
	db 60, KINGLER,    CRABHAMMER, STOMP, GUILLOTINE, SURF ; Réaliste (Valentin)
	db 61, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db 62, QWILFISH,   PIN_MISSILE, SPIKES, SURF, MINIMIZE ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (14)
	db "STEPHEN@", TRAINERTYPE_MOVES
	db 60, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db 60, QWILFISH,   PIN_MISSILE, SPIKES, SURF, MINIMIZE ; Réaliste (Valentin)
	db 61, TENTACRUEL, SURF, WRAP, SUPERSONIC, SLUDGE_BOMB ; Réaliste (Valentin)
	db 62, CLOYSTER,   SURF, AURORA_BEAM, PROTECT, SPIKES ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (15)
	db "BARNEY@", TRAINERTYPE_MOVES
	db 60, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db 60, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db 61, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db 62, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (16)
	db "RALPH@", TRAINERTYPE_MOVES
	db 30, GOLDEEN,    HORN_ATTACK, FURY_ATTACK, SUPERSONIC, FLAIL ; Réaliste (Valentin)
	db 30, QWILFISH,   PIN_MISSILE, MINIMIZE, WATER_GUN, HARDEN ; Réaliste (Valentin)
	db 30, POLIWRATH,  BUBBLEBEAM, WATER_GUN, HYPNOSIS, DOUBLESLAP ; Réaliste (Valentin)
	db 31, GYARADOS,   BITE, DRAGON_RAGE, THRASH, LEER ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (17)
	db "RALPH@", TRAINERTYPE_MOVES
	db 38, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 38, QWILFISH,   PIN_MISSILE, SPIKES, SURF, MINIMIZE ; Réaliste (Valentin)
	db 38, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db 39, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (18)
	db "TULLY@", TRAINERTYPE_MOVES
	db 41, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 41, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db 41, CLOYSTER,   SURF, AURORA_BEAM, PROTECT, SPIKES ; Réaliste (Valentin)
	db 42, QWILFISH,   PIN_MISSILE, SPIKES, SURF, MINIMIZE ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (19)
	db "TULLY@", TRAINERTYPE_MOVES
	db 60, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 60, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db 60, CLOYSTER,   SURF, AURORA_BEAM, PROTECT, SPIKES ; Réaliste (Valentin)
	db 60, QWILFISH,   PIN_MISSILE, SPIKES, SURF, MINIMIZE ; Réaliste (Valentin)
	db 61, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (20)
	db "WILTON@", TRAINERTYPE_MOVES
	db 60, OCTILLERY,  OCTAZOOKA, PSYBEAM, AURORA_BEAM, SUPERSONIC ; Réaliste (Valentin)
	db 60, KINGLER,    CRABHAMMER, STOMP, GUILLOTINE, SURF ; Réaliste (Valentin)
	db 60, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db 60, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 61, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (21)
	db "SCOTT@", TRAINERTYPE_MOVES
	db 54, QWILFISH,   HYDRO_PUMP, PIN_MISSILE, SPIKES, MINIMIZE ; Réaliste (Valentin)
	db 54, SEAKING,    WATERFALL, HORN_ATTACK, AGILITY, HORN_DRILL ; Réaliste (Valentin)
	db 55, OCTILLERY,  OCTAZOOKA, PSYBEAM, ICE_BEAM, SUPERSONIC ; Réaliste (Valentin)
	db 56, GYARADOS,   WATERFALL, BITE, TWISTER, THUNDER ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (22)
	db "WILTON@", TRAINERTYPE_MOVES
	db 66, OCTILLERY,  OCTAZOOKA, PSYBEAM, AURORA_BEAM, SUPERSONIC ; Réaliste (Valentin)
	db 66, KINGLER,    CRABHAMMER, STOMP, GUILLOTINE, SURF ; Réaliste (Valentin)
	db 66, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db 66, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 67, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (23)
	db "RALPH@", TRAINERTYPE_MOVES
	db 60, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 60, QWILFISH,   PIN_MISSILE, SPIKES, SURF, MINIMIZE ; Réaliste (Valentin)
	db 60, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db 60, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db 61, OCTILLERY,  OCTAZOOKA, PSYBEAM, AURORA_BEAM, SUPERSONIC ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (24)
	db "RALPH@", TRAINERTYPE_MOVES
	db 66, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 66, QWILFISH,   PIN_MISSILE, SPIKES, SURF, MINIMIZE ; Réaliste (Valentin)
	db 66, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db 66, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db 67, OCTILLERY,  OCTAZOOKA, PSYBEAM, AURORA_BEAM, SUPERSONIC ; Réaliste (Valentin)
	db -1 ; end

	; FISHER (25)
	db "TULLY@", TRAINERTYPE_MOVES
	db 66, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 66, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db 66, CLOYSTER,   SURF, AURORA_BEAM, PROTECT, SPIKES ; Réaliste (Valentin)
	db 66, QWILFISH,   PIN_MISSILE, SPIKES, SURF, MINIMIZE ; Réaliste (Valentin)
	db 67, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

SwimmerMGroup:
	; SWIMMERM (1)
	db "HAROLD@", TRAINERTYPE_MOVES
	db 60, OCTILLERY,  OCTAZOOKA, PSYBEAM, AURORA_BEAM, SUPERSONIC ; Réaliste (Valentin)
	db 60, KINGDRA,    SURF, TWISTER, SMOKESCREEN, AGILITY ; Réaliste (Valentin)
	db 61, MANTINE,    SURF, WING_ATTACK, CONFUSE_RAY, ICE_BEAM ; Réaliste (Valentin)
	db 62, QUAGSIRE,   SURF, AMNESIA, SLAM, MUD_SLAP ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERM (2)
	db "SIMON@", TRAINERTYPE_MOVES
	db 37, TENTACRUEL, SURF, SLUDGE_BOMB, BARRIER, WRAP ; Réaliste (Valentin)
	db 37, QWILFISH,   SPIKES, SLUDGE_BOMB, SURF, SUPERSONIC ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERM (3)
	db "RANDALL@", TRAINERTYPE_MOVES
	db 37, CLOYSTER,   SPIKES, AURORA_BEAM, PROTECT, SURF ; Réaliste (Valentin)
	db 38, BLASTOISE,  RAIN_DANCE, SURF, BITE, ICE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERM (4)
	db "CHARLIE@", TRAINERTYPE_MOVES
	db 37, CLOYSTER,   SPIKES, AURORA_BEAM, PROTECT, SURF ; Réaliste (Valentin)
	db 37, TENTACRUEL, SURF, SLUDGE_BOMB, BARRIER, WRAP ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERM (5)
	db "GEORGE@", TRAINERTYPE_MOVES
	db 36, TENTACRUEL, SURF, SLUDGE_BOMB, BARRIER, WRAP ; Réaliste (Valentin)
	db 36, TENTACRUEL, SURF, SLUDGE_BOMB, BLIZZARD, SUPERSONIC ; Réaliste (Valentin)
	db 37, STARMIE,    SURF, THUNDER, RECOVER, CONFUSE_RAY ; Réaliste (Valentin)
	db 37, OCTILLERY,  LOCK_ON, OCTAZOOKA, PSYBEAM, AURORA_BEAM ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERM (6)
	db "BERKE@", TRAINERTYPE_MOVES
	db 37, LANTURN,    SURF, SPARK, CONFUSE_RAY, THUNDER_WAVE ; Réaliste (Valentin)
	db 38, QWILFISH,   SPIKES, SLUDGE_BOMB, SURF, SUPERSONIC ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERM (7)
	db "KIRK@", TRAINERTYPE_MOVES
	db 37, GYARADOS,   THRASH, SURF, TWISTER, LEER ; Réaliste (Valentin)
	db 37, GYARADOS,   BITE, SURF, THUNDER, THRASH ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERM (8)
	db "MATHEW@", TRAINERTYPE_MOVES
	db 37, QWILFISH,   SPIKES, SLUDGE_BOMB, SURF, SUPERSONIC ; Réaliste (Valentin)
	db 37, KINGLER,    STOMP, GUILLOTINE, PROTECT, SURF ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERM (9)
	db "HAL@", TRAINERTYPE_NORMAL
	db 27, SEEL
	db 28, DEWGONG
	db 27, SEEL
	db -1 ; end

	; SWIMMERM (10)
	db "PATON@", TRAINERTYPE_NORMAL
	db 29, PILOSWINE
	db 29, PILOSWINE
	db -1 ; end

	; SWIMMERM (11)
	db "DARYL@", TRAINERTYPE_NORMAL
	db 27, SHELLDER
	db 28, CLOYSTER
	db 27, SHELLDER
	db -1 ; end

	; SWIMMERM (12)
	db "WALTER@", TRAINERTYPE_NORMAL
	db 17, HORSEA
	db 17, HORSEA
	db 22, SEADRA
	db -1 ; end

	; SWIMMERM (13)
	db "TONY@", TRAINERTYPE_NORMAL
	db 15, STARYU
	db 20, STARMIE
	db 18, HORSEA
	db -1 ; end

	; SWIMMERM (14)
	db "JEROME@", TRAINERTYPE_MOVES
	db 60, KINGDRA,    SURF, TWISTER, SMOKESCREEN, AGILITY ; Réaliste (Valentin)
	db 60, TENTACRUEL, SURF, WRAP, SUPERSONIC, SLUDGE_BOMB ; Réaliste (Valentin)
	db 61, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 62, CLOYSTER,   SURF, AURORA_BEAM, PROTECT, SPIKES ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERM (15)
	db "TUCKER@", TRAINERTYPE_MOVES
	db 60, CLOYSTER,   SURF, AURORA_BEAM, PROTECT, SPIKES ; Réaliste (Valentin)
	db 60, DEWGONG,    SURF, ICE_BEAM, REST, HEADBUTT ; Réaliste (Valentin)
	db 61, LAPRAS,     SURF, ICE_BEAM, CONFUSE_RAY, BODY_SLAM ; Réaliste (Valentin)
	db 62, KINGLER,    CRABHAMMER, STOMP, GUILLOTINE, SURF ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERM (16)
	db "RICK@", TRAINERTYPE_NORMAL
	db 15, STARYU
	db 20, STARMIE
	db 18, HORSEA
	db -1 ; end

	; SWIMMERM (17)
	db "CAMERON@", TRAINERTYPE_MOVES
	db 60, AZUMARILL,  SURF, DOUBLE_EDGE, RAIN_DANCE, ICE_PUNCH ; Réaliste (Valentin)
	db 60, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db 61, KINGLER,    CRABHAMMER, STOMP, GUILLOTINE, SURF ; Réaliste (Valentin)
	db 62, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERM (18)
	db "SETH@", TRAINERTYPE_MOVES
	db 60, QUAGSIRE,   SURF, AMNESIA, SLAM, MUD_SLAP ; Réaliste (Valentin)
	db 60, OCTILLERY,  OCTAZOOKA, PSYBEAM, AURORA_BEAM, SUPERSONIC ; Réaliste (Valentin)
	db 61, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db 62, SLOWBRO,    CONFUSION, SURF, DISABLE, HEADBUTT ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERM (19)
	db "JAMES@", TRAINERTYPE_NORMAL
	db 15, STARYU
	db 20, STARMIE
	db 18, HORSEA
	db -1 ; end

	; SWIMMERM (20)
	db "LEWIS@", TRAINERTYPE_NORMAL
	db 15, STARYU
	db 20, STARMIE
	db 18, HORSEA
	db -1 ; end

	; SWIMMERM (21)
	db "PARKER@", TRAINERTYPE_MOVES
	db 60, KINGDRA,    SURF, TWISTER, SMOKESCREEN, AGILITY ; Réaliste (Valentin)
	db 60, TENTACRUEL, SURF, WRAP, SUPERSONIC, SLUDGE_BOMB ; Réaliste (Valentin)
	db 61, KINGLER,    CRABHAMMER, STOMP, GUILLOTINE, SURF ; Réaliste (Valentin)
	db 62, GYARADOS,   SURF, BITE, THUNDER, DRAGON_RAGE ; Réaliste (Valentin)
	db -1 ; end

SwimmerFGroup:
	; SWIMMERF (1)
	db "ELAINE@", TRAINERTYPE_MOVES
	db 38, STARMIE,    SURF, THUNDER, RECOVER, CONFUSE_RAY ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERF (2)
	db "PAULA@", TRAINERTYPE_MOVES
	db 37, STARMIE,    SURF, THUNDER, RECOVER, CONFUSE_RAY ; Réaliste (Valentin)
	db 37, CLOYSTER,   SPIKES, AURORA_BEAM, PROTECT, SURF ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERF (3)
	db "KAYLEE@", TRAINERTYPE_MOVES
	db 37, SEAKING,    SURF, HORN_ATTACK, SUPERSONIC, FLAIL ; Réaliste (Valentin)
	db 37, LANTURN,    SURF, SPARK, CONFUSE_RAY, THUNDER_WAVE ; Réaliste (Valentin)
	db 37, QUAGSIRE,   EARTHQUAKE, SURF, AMNESIA, ICE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERF (4)
	db "SUSIE@", TRAINERTYPE_MOVES
	db 37, GOLDUCK,    SURF, PSYCHIC_M, ICE_BEAM, DISABLE ; Réaliste (Valentin)
	db 37, SEAKING,    SURF, HORN_ATTACK, SUPERSONIC, FLAIL ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERF (5)
	db "DENISE@", TRAINERTYPE_MOVES
	db 38, DEWGONG,    ICE_BEAM, SURF, REST, SNORE ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERF (6)
	db "KARA@", TRAINERTYPE_MOVES
	db 37, SEADRA,     SURF, OCTAZOOKA, TWISTER, SMOKESCREEN ; Réaliste (Valentin)
	db 37, STARMIE,    SURF, THUNDER, RECOVER, CONFUSE_RAY ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERF (7)
	db "WENDY@", TRAINERTYPE_MOVES
	db 37, SEADRA,     SURF, OCTAZOOKA, TWISTER, SMOKESCREEN ; Réaliste (Valentin)
	db 37, SEADRA,     SURF, BLIZZARD, TWISTER, SMOKESCREEN ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERF (8)
	db "LISA@", TRAINERTYPE_NORMAL
	db 31, JYNX
	db -1 ; end

	; SWIMMERF (9)
	db "JILL@", TRAINERTYPE_NORMAL
	db 31, DEWGONG
	db -1 ; end

	; SWIMMERF (10)
	db "MARY@", TRAINERTYPE_NORMAL
	db 22, SEAKING
	db -1 ; end

	; SWIMMERF (11)
	db "KATIE@", TRAINERTYPE_NORMAL
	db 37, DEWGONG
	db -1 ; end

	; SWIMMERF (12)
	db "DAWN@", TRAINERTYPE_MOVES
	db 60, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 60, STARMIE,    SURF, RECOVER, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 61, LAPRAS,     SURF, ICE_BEAM, CONFUSE_RAY, BODY_SLAM ; Réaliste (Valentin)
	db 62, VAPOREON,   SURF, ICE_BEAM, ACID_ARMOR, BITE ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERF (13)
	db "TARA@", TRAINERTYPE_NORMAL
	db 22, SEAKING
	db -1 ; end

	; SWIMMERF (14)
	db "NICOLE@", TRAINERTYPE_MOVES
	db 60, AZUMARILL,  SURF, DOUBLE_EDGE, RAIN_DANCE, ICE_PUNCH ; Réaliste (Valentin)
	db 60, AZUMARILL,  SURF, DOUBLE_EDGE, RAIN_DANCE, ICE_PUNCH ; Réaliste (Valentin)
	db 61, LAPRAS,     SURF, ICE_BEAM, CONFUSE_RAY, BODY_SLAM ; Réaliste (Valentin)
	db 62, STARMIE,    SURF, RECOVER, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERF (15)
	db "LORI@", TRAINERTYPE_MOVES
	db 60, STARMIE,    SURF, RECOVER, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 60, STARMIE,    SURF, RECOVER, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 61, CLOYSTER,   SURF, AURORA_BEAM, PROTECT, SPIKES ; Réaliste (Valentin)
	db 62, GOLDUCK,    SURF, CONFUSION, DISABLE, ICE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERF (16)
	db "JODY@", TRAINERTYPE_NORMAL
	db 22, SEAKING
	db -1 ; end

	; SWIMMERF (17)
	db "NIKKI@", TRAINERTYPE_MOVES
	db 60, DEWGONG,    SURF, ICE_BEAM, REST, HEADBUTT ; Réaliste (Valentin)
	db 60, DEWGONG,    SURF, ICE_BEAM, REST, HEADBUTT ; Réaliste (Valentin)
	db 61, DEWGONG,    SURF, ICE_BEAM, REST, HEADBUTT ; Réaliste (Valentin)
	db 62, LAPRAS,     SURF, ICE_BEAM, CONFUSE_RAY, BODY_SLAM ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERF (18)
	db "DIANA@", TRAINERTYPE_MOVES
	db 60, GOLDUCK,    SURF, CONFUSION, DISABLE, ICE_PUNCH ; Réaliste (Valentin)
	db 60, STARMIE,    SURF, RECOVER, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 61, LAPRAS,     SURF, ICE_BEAM, CONFUSE_RAY, BODY_SLAM ; Réaliste (Valentin)
	db 62, AZUMARILL,  SURF, DOUBLE_EDGE, RAIN_DANCE, ICE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; SWIMMERF (19)
	db "BRIANA@", TRAINERTYPE_MOVES
	db 60, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 60, DEWGONG,    SURF, ICE_BEAM, REST, HEADBUTT ; Réaliste (Valentin)
	db 61, VAPOREON,   SURF, ICE_BEAM, ACID_ARMOR, BITE ; Réaliste (Valentin)
	db 62, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db -1 ; end

SailorGroup:
	; SAILOR (1)
	db "EUGENE@", TRAINERTYPE_MOVES
	db 37, POLIWRATH,  HYPNOSIS, SURF, BODY_SLAM, ICE_PUNCH ; Réaliste (Valentin)
	db 37, RATICATE,   SUPER_FANG, HYPER_FANG, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 37, KINGLER,    STOMP, SURF, GUILLOTINE, HARDEN ; Réaliste (Valentin)
	db -1 ; end

	; SAILOR (2)
	db "HUEY@", TRAINERTYPE_MOVES
	db 37, POLIWRATH,  RAIN_DANCE, SURF, HYPNOSIS, BODY_SLAM ; Réaliste (Valentin)
	db 37, TENTACRUEL, SURF, SLUDGE_BOMB, WRAP, AURORA_BEAM ; Réaliste (Valentin)
	db -1 ; end

	; SAILOR (3)
	db "TERRELL@", TRAINERTYPE_MOVES
	db 37, LAPRAS,     ICE_BEAM, SURF, BODY_SLAM, CONFUSE_RAY ; Réaliste (Valentin)
	db 38, POLIWRATH,  HYPNOSIS, SURF, BELLY_DRUM, BODY_SLAM ; Réaliste (Valentin)
	db -1 ; end

	; SAILOR (4)
	db "KENT@", TRAINERTYPE_MOVES
	db 37, KINGLER,    STOMP, GUILLOTINE, PROTECT, SURF ; Réaliste (Valentin)
	db 37, LANTURN,    SURF, SPARK, CONFUSE_RAY, THUNDER_WAVE ; Réaliste (Valentin)
	db -1 ; end

	; SAILOR (5)
	db "ERNEST@", TRAINERTYPE_MOVES
	db 37, MACHAMP,    CROSS_CHOP, SEISMIC_TOSS, FIRE_PUNCH, FOCUS_ENERGY ; Réaliste (Valentin)
	db 37, POLIWRATH,  HYPNOSIS, SURF, BODY_SLAM, ICE_PUNCH ; Réaliste (Valentin)
	db 37, QUAGSIRE,   EARTHQUAKE, SURF, AMNESIA, BODY_SLAM ; Réaliste (Valentin)
	db -1 ; end

	; SAILOR (6)
	db "JEFF@", TRAINERTYPE_NORMAL
	db 36, RATICATE
	db 36, RATICATE
	db -1 ; end

	; SAILOR (7)
	db "GARRETT@", TRAINERTYPE_NORMAL
	db 38, KINGLER
	db -1 ; end

	; SAILOR (8)
	db "KENNETH@", TRAINERTYPE_NORMAL
	db 31, MACHOP
	db 31, MACHOP
	db 31, POLIWRATH
	db 31, MACHOP
	db -1 ; end

	; SAILOR (9)
	db "STANLY@", TRAINERTYPE_NORMAL
	db 35, MACHOP
	db 37, MACHOKE
	db 29, PSYDUCK
	db -1 ; end

	; SAILOR (10)
	db "HARRY@", TRAINERTYPE_MOVES
	db 37, QUAGSIRE,   EARTHQUAKE, SURF, AMNESIA, ICE_PUNCH ; Réaliste (Valentin)
	db 37, TENTACRUEL, SURF, SLUDGE_BOMB, BARRIER, WRAP ; Réaliste (Valentin)
	db -1 ; end

	; SAILOR (11)
	db "HUEY@", TRAINERTYPE_MOVES
	db 50, TENTACRUEL, SURF, WRAP, SUPERSONIC, SLUDGE_BOMB ; Réaliste (Valentin)
	db 50, KINGLER,    CRABHAMMER, STOMP, GUILLOTINE, SURF ; Réaliste (Valentin)
	db 50, MACHAMP,    KARATE_CHOP, SEISMIC_TOSS, VITAL_THROW, FIRE_PUNCH ; Réaliste (Valentin)
	db 51, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; SAILOR (12)
	db "HUEY@", TRAINERTYPE_MOVES
	db 60, TENTACRUEL, SURF, WRAP, SUPERSONIC, SLUDGE_BOMB ; Réaliste (Valentin)
	db 60, KINGLER,    CRABHAMMER, STOMP, GUILLOTINE, SURF ; Réaliste (Valentin)
	db 60, MACHAMP,    KARATE_CHOP, SEISMIC_TOSS, VITAL_THROW, FIRE_PUNCH ; Réaliste (Valentin)
	db 60, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db 61, KINGDRA,    SURF, TWISTER, SMOKESCREEN, AGILITY ; Réaliste (Valentin)
	db -1 ; end

	; SAILOR (13)
	db "HUEY@", TRAINERTYPE_MOVES
	db 66, TENTACRUEL, SURF, WRAP, SUPERSONIC, SLUDGE_BOMB ; Réaliste (Valentin)
	db 66, KINGLER,    CRABHAMMER, STOMP, GUILLOTINE, SURF ; Réaliste (Valentin)
	db 66, MACHAMP,    KARATE_CHOP, SEISMIC_TOSS, VITAL_THROW, FIRE_PUNCH ; Réaliste (Valentin)
	db 66, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db 67, KINGDRA,    SURF, TWISTER, SMOKESCREEN, AGILITY ; Réaliste (Valentin)
	db -1 ; end

SuperNerdGroup:
	; SUPER_NERD (1)
	db "STAN@", TRAINERTYPE_MOVES
	db 29, GRIMER,     SLUDGE, MINIMIZE, DISABLE, HAZE ; Réaliste (Valentin)
	db 29, KOFFING,    SLUDGE, SMOKESCREEN, SELFDESTRUCT, PSYBEAM ; Réaliste (Valentin)
	db 29, MAGNEMITE,  THUNDERSHOCK, THUNDER_WAVE, SONICBOOM, SUPERSONIC ; Réaliste (Valentin)
	db 30, ELECTRODE,  ROLLOUT, SCREECH, SONICBOOM, SELFDESTRUCT ; Réaliste (Valentin)
	db -1 ; end

	; SUPER_NERD (2)
	db "ERIC@", TRAINERTYPE_MOVES
	db 25, GRIMER,     SLUDGE, DISABLE, HARDEN, POISON_GAS ; Réaliste (Valentin)
	db 25, GRIMER,     SLUDGE, MINIMIZE, MEAN_LOOK, POUND ; Réaliste (Valentin)
	db 25, KOFFING,    SLUDGE, SMOKESCREEN, SELFDESTRUCT, DESTINY_BOND ; Réaliste (Valentin)
	db -1 ; end

	; SUPER_NERD (3)
	db "GREGG@", TRAINERTYPE_NORMAL
	db 22, MAGNEMITE
	db 22, MAGNEMITE
	db 22, MAGNEMITE
	db -1 ; end

	; SUPER_NERD (4)
	db "JAY@", TRAINERTYPE_NORMAL
	db 25, KOFFING
	db 25, KOFFING
	db -1 ; end

	; SUPER_NERD (5)
	db "DAVE@", TRAINERTYPE_NORMAL
	db 27, DITTO
	db -1 ; end

	; SUPER_NERD (6)
	db "SAM@", TRAINERTYPE_MOVES
	db 60, MUK,        SLUDGE_BOMB, FIRE_PUNCH, MINIMIZE, ACID_ARMOR ; Réaliste (Valentin)
	db 60, MUK,        SLUDGE_BOMB, FIRE_PUNCH, MINIMIZE, ACID_ARMOR ; Réaliste (Valentin)
	db 61, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 62, PORYGON2,   TRI_ATTACK, RECOVER, PSYBEAM, AGILITY ; Réaliste (Valentin)
	db -1 ; end

	; SUPER_NERD (7)
	db "TOM@", TRAINERTYPE_MOVES
	db 60, MAGNETON,   TRI_ATTACK, THUNDER_WAVE, SONICBOOM, THUNDER ; Réaliste (Valentin)
	db 60, MAGNETON,   TRI_ATTACK, THUNDER_WAVE, SONICBOOM, THUNDER ; Réaliste (Valentin)
	db 61, MAGNETON,   TRI_ATTACK, THUNDER_WAVE, SONICBOOM, THUNDER ; Réaliste (Valentin)
	db 62, ELECTRODE,  ROLLOUT, SCREECH, SONICBOOM, SELFDESTRUCT ; Réaliste (Valentin)
	db -1 ; end

	; SUPER_NERD (8)
	db "PAT@", TRAINERTYPE_MOVES
	db 60, PORYGON2,   TRI_ATTACK, RECOVER, PSYBEAM, AGILITY ; Réaliste (Valentin)
	db 60, MAGNETON,   TRI_ATTACK, THUNDER_WAVE, SONICBOOM, THUNDER ; Réaliste (Valentin)
	db 61, ELECTRODE,  ROLLOUT, SCREECH, SONICBOOM, SELFDESTRUCT ; Réaliste (Valentin)
	db 62, MR__MIME,   PSYBEAM, BARRIER, LIGHT_SCREEN, REFLECT ; Réaliste (Valentin)
	db -1 ; end

	; SUPER_NERD (9)
	db "SHAWN@", TRAINERTYPE_NORMAL
	db 35, MAGNEMITE
	db 37, MUK
	db 35, MAGNEMITE
	db -1 ; end

	; SUPER_NERD (10)
	db "TERU@", TRAINERTYPE_MOVES
	db 24, MAGNEMITE,  THUNDERSHOCK, SONICBOOM, THUNDER_WAVE, SUPERSONIC ; Réaliste (Valentin)
	db 24, MAGNEMITE,  THUNDERSHOCK, SONICBOOM, THUNDER_WAVE, SUPERSONIC ; Réaliste (Valentin)
	db 25, VOLTORB,    SONICBOOM, SCREECH, SELFDESTRUCT, TACKLE ; Réaliste (Valentin)
	db 25, MAGNEMITE,  THUNDERSHOCK, SONICBOOM, THUNDER_WAVE, SUPERSONIC ; Réaliste (Valentin)
	db -1 ; end

	; SUPER_NERD (11)
	db "RUSS@", TRAINERTYPE_NORMAL
	db 30, MAGNEMITE
	db 30, MAGNEMITE
	db 30, MAGNEMITE
	db -1 ; end

	; SUPER_NERD (12)
	db "NORTON@", TRAINERTYPE_MOVES
	db 33, PORYGON,    CONVERSION, CONVERSION2, RECOVER, TRI_ATTACK
	db -1 ; end

	; SUPER_NERD (13)
	db "HUGH@", TRAINERTYPE_MOVES
	db 51, LANTURN,    SURF, THUNDER, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db 51, CLOYSTER,   SPIKE_CANNON, ICE_BEAM, PROTECT, SPIKES ; Réaliste (Valentin)
	db 51, OCTILLERY,  OCTAZOOKA, PSYBEAM, ICE_BEAM, SUPERSONIC ; Réaliste (Valentin)
	db 52, KINGDRA,    SURF, WATERFALL, TWISTER, SMOKESCREEN ; Réaliste (Valentin)
	db -1 ; end

	; SUPER_NERD (14)
	db "MARKUS@", TRAINERTYPE_MOVES
	db 37, SLOWBRO,    WITHDRAW, SURF, CONFUSION, SAFEGUARD ; Réaliste (Valentin)
	db 37, MUK,        SLUDGE, MINIMIZE, FIRE_PUNCH, THUNDERPUNCH ; Réaliste (Valentin)
	db 38, WEEZING,    SLUDGE, SMOKESCREEN, FIRE_BLAST, SELFDESTRUCT ; Réaliste (Valentin)
	db -1 ; end

Rival2Group:
	; RIVAL2 (1)
	db "?@", TRAINERTYPE_MOVES
	db 46, SNEASEL,    QUICK_ATTACK, SCREECH, FAINT_ATTACK, FURY_CUTTER
	db 47, GOLBAT,     LEECH_LIFE, BITE, CONFUSE_RAY, WING_ATTACK
	db 46, MAGNETON,   THUNDERSHOCK, SONICBOOM, THUNDER_WAVE, SWIFT
	db 48, GENGAR,     MEAN_LOOK, CURSE, SHADOW_BALL, CONFUSE_RAY
	db 48, ALAKAZAM,   DISABLE, RECOVER, FUTURE_SIGHT, PSYCHIC_M
	db 50, MEGANIUM,   RAZOR_LEAF, POISONPOWDER, BODY_SLAM, LIGHT_SCREEN
	db -1 ; end

	; RIVAL2 (2)
	db "?@", TRAINERTYPE_MOVES
	db 46, SNEASEL,    QUICK_ATTACK, SCREECH, FAINT_ATTACK, FURY_CUTTER
	db 47, GOLBAT,     LEECH_LIFE, BITE, CONFUSE_RAY, WING_ATTACK
	db 46, MAGNETON,   THUNDERSHOCK, SONICBOOM, THUNDER_WAVE, SWIFT
	db 48, GENGAR,     MEAN_LOOK, CURSE, SHADOW_BALL, CONFUSE_RAY
	db 48, ALAKAZAM,   DISABLE, RECOVER, FUTURE_SIGHT, PSYCHIC_M
	db 50, TYPHLOSION, SMOKESCREEN, QUICK_ATTACK, FLAME_WHEEL, SWIFT
	db -1 ; end

	; RIVAL2 (3)
	db "?@", TRAINERTYPE_MOVES
	db 46, SNEASEL,    QUICK_ATTACK, SCREECH, FAINT_ATTACK, FURY_CUTTER
	db 47, GOLBAT,     LEECH_LIFE, BITE, CONFUSE_RAY, WING_ATTACK
	db 46, MAGNETON,   THUNDERSHOCK, SONICBOOM, THUNDER_WAVE, SWIFT
	db 48, GENGAR,     MEAN_LOOK, CURSE, SHADOW_BALL, CONFUSE_RAY
	db 48, ALAKAZAM,   DISABLE, RECOVER, FUTURE_SIGHT, PSYCHIC_M
	db 50, FERALIGATR, RAGE, WATER_GUN, SCARY_FACE, SLASH
	db -1 ; end

	; RIVAL2 (4)
	db "?@", TRAINERTYPE_MOVES
	db 50, SNEASEL,    QUICK_ATTACK, SCREECH, FAINT_ATTACK, FURY_CUTTER
	db 53, CROBAT,     TOXIC, BITE, CONFUSE_RAY, WING_ATTACK
	db 50, MAGNETON,   THUNDER, SONICBOOM, THUNDER_WAVE, SWIFT
	db 51, GENGAR,     MEAN_LOOK, CURSE, SHADOW_BALL, CONFUSE_RAY
	db 51, ALAKAZAM,   RECOVER, FUTURE_SIGHT, PSYCHIC_M, REFLECT
	db 56, MEGANIUM,   GIGA_DRAIN, BODY_SLAM, LIGHT_SCREEN, SAFEGUARD
	db -1 ; end

	; RIVAL2 (5)
	db "?@", TRAINERTYPE_MOVES
	db 50, SNEASEL,    QUICK_ATTACK, SCREECH, FAINT_ATTACK, FURY_CUTTER
	db 53, CROBAT,     TOXIC, BITE, CONFUSE_RAY, WING_ATTACK
	db 50, MAGNETON,   THUNDER, SONICBOOM, THUNDER_WAVE, SWIFT
	db 51, GENGAR,     MEAN_LOOK, CURSE, SHADOW_BALL, CONFUSE_RAY
	db 51, ALAKAZAM,   RECOVER, FUTURE_SIGHT, PSYCHIC_M, REFLECT
	db 56, TYPHLOSION, SMOKESCREEN, QUICK_ATTACK, FIRE_BLAST, SWIFT
	db -1 ; end

	; RIVAL2 (6)
	db "?@", TRAINERTYPE_MOVES
	db 50, SNEASEL,    QUICK_ATTACK, SCREECH, FAINT_ATTACK, FURY_CUTTER
	db 53, CROBAT,     TOXIC, BITE, CONFUSE_RAY, WING_ATTACK
	db 50, MAGNETON,   THUNDER, SONICBOOM, THUNDER_WAVE, SWIFT
	db 51, GENGAR,     MEAN_LOOK, CURSE, SHADOW_BALL, CONFUSE_RAY
	db 51, ALAKAZAM,   RECOVER, FUTURE_SIGHT, PSYCHIC_M, REFLECT
	db 56, FERALIGATR, SURF, RAIN_DANCE, SLASH, SCREECH
	db -1 ; end

GuitaristGroup:
	; GUITARIST (1)
	db "CLYDE@", TRAINERTYPE_NORMAL
	db 38, ELECTABUZZ
	db -1 ; end

	; GUITARIST (2)
	db "VINCENT@", TRAINERTYPE_MOVES
	db 60, MAGNETON,   TRI_ATTACK, THUNDER_WAVE, SONICBOOM, THUNDER ; Réaliste (Valentin)
	db 60, ELECTRODE,  ROLLOUT, SCREECH, SONICBOOM, SELFDESTRUCT ; Réaliste (Valentin)
	db 61, MAGNETON,   TRI_ATTACK, THUNDER_WAVE, SONICBOOM, THUNDER ; Réaliste (Valentin)
	db 62, LANTURN,    SURF, SPARK, CONFUSE_RAY, SUPERSONIC ; Réaliste (Valentin)
	db -1 ; end

HikerGroup:
	; HIKER (1)
	db "ANTHONY@", TRAINERTYPE_MOVES
	db 38, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 38, MACHAMP,    KARATE_CHOP, SEISMIC_TOSS, VITAL_THROW, FIRE_PUNCH ; Réaliste (Valentin)
	db 38, MAROWAK,    BONEMERANG, HEADBUTT, THRASH, FOCUS_ENERGY ; Réaliste (Valentin)
	db 39, STEELIX,    BIND, ROCK_THROW, DIG, SCREECH ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (2)
	db "RUSSELL@", TRAINERTYPE_MOVES
	db 17, GEODUDE,    ROCK_THROW, MAGNITUDE, DEFENSE_CURL, TACKLE ; Réaliste (Valentin)
	db 17, GEODUDE,    ROCK_SLIDE, MAGNITUDE, DEFENSE_CURL, TACKLE ; Réaliste (Valentin)
	db 17, CUBONE,     BONE_CLUB, HEADBUTT, LEER, TAIL_WHIP ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (3)
	db "PHILLIP@", TRAINERTYPE_MOVES
	db 29, GRAVELER,   ROCK_THROW, MAGNITUDE, DEFENSE_CURL, SELFDESTRUCT ; Réaliste (Valentin)
	db 29, ONIX,       ROCK_THROW, BIND, SCREECH, RAGE ; Réaliste (Valentin)
	db 29, MACHOKE,    KARATE_CHOP, SEISMIC_TOSS, FOCUS_ENERGY, LOW_KICK ; Réaliste (Valentin)
	db 30, GRAVELER,   ROLLOUT, MAGNITUDE, DEFENSE_CURL, ROCK_THROW ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (4)
	db "LEONARD@", TRAINERTYPE_MOVES
	db 29, MACHOKE,    KARATE_CHOP, SEISMIC_TOSS, ROLLING_KICK, LEER ; Réaliste (Valentin)
	db 29, GRAVELER,   ROCK_THROW, MAGNITUDE, SELFDESTRUCT, HARDEN ; Réaliste (Valentin)
	db 29, SANDSLASH,  SLASH, SWIFT, POISON_STING, SAND_ATTACK ; Réaliste (Valentin)
	db 30, MACHOKE,    KARATE_CHOP, ROLLING_KICK, ROCK_SMASH, FOCUS_ENERGY ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (5)
	db "ANTHONY@", TRAINERTYPE_MOVES
	db 18, GEODUDE,    MAGNITUDE, ROCK_THROW, DEFENSE_CURL, TACKLE ; Réaliste (Valentin)
	db 18, MACHOP,     KARATE_CHOP, LOW_KICK, ROLLING_KICK, LEER ; Réaliste (Valentin)
	db 18, CUBONE,     BONE_CLUB, HEADBUTT, LEER, TAIL_WHIP ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (6)
	db "BENJAMIN@", TRAINERTYPE_MOVES
	db 37, GOLEM,      EARTHQUAKE, ROCK_SLIDE, DEFENSE_CURL, ROLLOUT ; Réaliste (Valentin)
	db 37, DUGTRIO,    DIG, SLASH, TRI_ATTACK, SAND_ATTACK ; Réaliste (Valentin)
	db 38, RHYDON,     HORN_DRILL, ROCK_SLIDE, DIG, FIRE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (7)
	db "ERIK@", TRAINERTYPE_MOVES
	db 50, MACHAMP,    CROSS_CHOP, SEISMIC_TOSS, ICE_PUNCH, DIG ; Réaliste (Valentin)
	db 50, DONPHAN,    EARTHQUAKE, RAPID_SPIN, DOUBLE_EDGE, ROLLOUT ; Réaliste (Valentin)
	db 51, GOLEM,      EARTHQUAKE, ROCK_SLIDE, EXPLOSION, DEFENSE_CURL ; Réaliste (Valentin)
	db 51, STEELIX,    CRUNCH, IRON_TAIL, DIG, SANDSTORM ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (8)
	db "MICHAEL@", TRAINERTYPE_MOVES
	db 50, SANDSLASH,  SLASH, DIG, METAL_CLAW, POISON_STING ; Réaliste (Valentin)
	db 51, RHYDON,     STOMP, ROCK_SLIDE, DIG, SCARY_FACE ; Réaliste (Valentin)
	db 51, MAROWAK,    BONEMERANG, ROCK_SLIDE, SWORDS_DANCE, THRASH ; Réaliste (Valentin)
	db 52, GOLEM,      EARTHQUAKE, ROCK_SLIDE, EXPLOSION, FIRE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (9)
	db "PARRY@", TRAINERTYPE_MOVES
	db 60, DUGTRIO,    SLASH, DIG, MAGNITUDE, TRI_ATTACK ; Réaliste (Valentin)
	db 60, STEELIX,    BIND, ROCK_THROW, DIG, SCREECH ; Réaliste (Valentin)
	db 60, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 60, PILOSWINE,  TAKE_DOWN, BLIZZARD, MIST, POWDER_SNOW ; Réaliste (Valentin)
	db 61, DONPHAN,    EARTHQUAKE, RAPID_SPIN, ROLLOUT, DEFENSE_CURL ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (10)
	db "TIMOTHY@", TRAINERTYPE_MOVES
	db 50, DUGTRIO,    EARTHQUAKE, SLASH, TRI_ATTACK, SAND_ATTACK ; Réaliste (Valentin)
	db 50, DONPHAN,    EARTHQUAKE, RAPID_SPIN, DOUBLE_EDGE, ROLLOUT ; Réaliste (Valentin)
	db 50, SANDSLASH,  SLASH, DIG, METAL_CLAW, POISON_STING ; Réaliste (Valentin)
	db 51, DUGTRIO,    MAGNITUDE, SLASH, FAINT_ATTACK, SLUDGE_BOMB ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (11)
	db "BAILEY@", TRAINERTYPE_MOVES
	db 22, GEODUDE,    ROCK_THROW, MAGNITUDE, DEFENSE_CURL, SELFDESTRUCT ; Réaliste (Valentin)
	db 22, ONIX,       BIND, ROCK_THROW, SCREECH, MUD_SLAP ; Réaliste (Valentin)
	db 22, PHANPY,     ANCIENTPOWER, FLAIL, DEFENSE_CURL, MUD_SLAP ; Réaliste (Valentin)
	db 23, GEODUDE,    ROCK_THROW, MAGNITUDE, MEGA_PUNCH, DEFENSE_CURL ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (12)
	db "ANTHONY@", TRAINERTYPE_MOVES
	db 50, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 50, MACHAMP,    KARATE_CHOP, SEISMIC_TOSS, VITAL_THROW, FIRE_PUNCH ; Réaliste (Valentin)
	db 50, MAROWAK,    BONEMERANG, HEADBUTT, THRASH, FOCUS_ENERGY ; Réaliste (Valentin)
	db 51, STEELIX,    BIND, ROCK_THROW, DIG, SCREECH ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (13)
	db "TIM@", TRAINERTYPE_MOVES
	db 60, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 60, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 61, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 62, STEELIX,    BIND, ROCK_THROW, DIG, SCREECH ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (14)
	db "NOLAND@", TRAINERTYPE_NORMAL
	db 35, SANDSLASH
	db 37, GOLEM
	db -1 ; end

	; HIKER (15)
	db "SIDNEY@", TRAINERTYPE_MOVES
	db 60, DUGTRIO,    SLASH, DIG, MAGNITUDE, TRI_ATTACK ; Réaliste (Valentin)
	db 60, STEELIX,    BIND, ROCK_THROW, DIG, SCREECH ; Réaliste (Valentin)
	db 61, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 62, RHYDON,     STOMP, FURY_ATTACK, HORN_DRILL, ROCK_SLIDE ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (16)
	db "KENNY@", TRAINERTYPE_MOVES
	db 60, SANDSLASH,  SLASH, SWIFT, POISON_STING, DIG ; Réaliste (Valentin)
	db 60, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 61, STEELIX,    BIND, ROCK_THROW, DIG, SCREECH ; Réaliste (Valentin)
	db 62, DONPHAN,    EARTHQUAKE, RAPID_SPIN, ROLLOUT, DEFENSE_CURL ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (17)
	db "JIM@", TRAINERTYPE_MOVES
	db 60, MACHAMP,    KARATE_CHOP, SEISMIC_TOSS, VITAL_THROW, FIRE_PUNCH ; Réaliste (Valentin)
	db 60, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 61, STEELIX,    BIND, ROCK_THROW, DIG, SCREECH ; Réaliste (Valentin)
	db 62, HITMONLEE,  HI_JUMP_KICK, MEGA_KICK, FORESIGHT, ENDURE ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (18)
	db "DANIEL@", TRAINERTYPE_MOVES
	db 18, ONIX,       ROCK_THROW, BIND, SCREECH, TACKLE ; Réaliste (Valentin)
	db 18, GEODUDE,    MAGNITUDE, ROCK_THROW, DEFENSE_CURL, TACKLE ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (19)
	db "PARRY@", TRAINERTYPE_MOVES
	db 66, DUGTRIO,    SLASH, DIG, MAGNITUDE, TRI_ATTACK ; Réaliste (Valentin)
	db 66, STEELIX,    BIND, ROCK_THROW, DIG, SCREECH ; Réaliste (Valentin)
	db 66, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 66, PILOSWINE,  TAKE_DOWN, BLIZZARD, MIST, POWDER_SNOW ; Réaliste (Valentin)
	db 67, DONPHAN,    EARTHQUAKE, RAPID_SPIN, ROLLOUT, DEFENSE_CURL ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (20)
	db "PARRY@", TRAINERTYPE_MOVES
	db 51, PILOSWINE,  BLIZZARD, TAKE_DOWN, ROCK_SLIDE, MIST ; Réaliste (Valentin)
	db 51, DONPHAN,    EARTHQUAKE, RAPID_SPIN, DOUBLE_EDGE, ROLLOUT ; Réaliste (Valentin)
	db 51, GOLEM,      EARTHQUAKE, ROCK_SLIDE, EXPLOSION, DEFENSE_CURL ; Réaliste (Valentin)
	db 52, STEELIX,    CRUNCH, IRON_TAIL, DIG, SANDSTORM ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (21)
	db "ANTHONY@", TRAINERTYPE_MOVES
	db 60, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 60, MACHAMP,    KARATE_CHOP, SEISMIC_TOSS, VITAL_THROW, FIRE_PUNCH ; Réaliste (Valentin)
	db 60, MAROWAK,    BONEMERANG, HEADBUTT, THRASH, FOCUS_ENERGY ; Réaliste (Valentin)
	db 60, STEELIX,    BIND, ROCK_THROW, DIG, SCREECH ; Réaliste (Valentin)
	db 61, RHYDON,     STOMP, FURY_ATTACK, HORN_DRILL, ROCK_SLIDE ; Réaliste (Valentin)
	db -1 ; end

	; HIKER (22)
	db "ANTHONY@", TRAINERTYPE_MOVES
	db 66, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 66, MACHAMP,    KARATE_CHOP, SEISMIC_TOSS, VITAL_THROW, FIRE_PUNCH ; Réaliste (Valentin)
	db 66, MAROWAK,    BONEMERANG, HEADBUTT, THRASH, FOCUS_ENERGY ; Réaliste (Valentin)
	db 66, STEELIX,    BIND, ROCK_THROW, DIG, SCREECH ; Réaliste (Valentin)
	db 67, RHYDON,     STOMP, FURY_ATTACK, HORN_DRILL, ROCK_SLIDE ; Réaliste (Valentin)
	db -1 ; end

BikerGroup:
	; BIKER (1)
	db "BENNY@", TRAINERTYPE_NORMAL
	db 22, KOFFING
	db 22, KOFFING
	db 22, KOFFING
	db -1 ; end

	; BIKER (2)
	db "KAZU@", TRAINERTYPE_NORMAL
	db 22, KOFFING
	db 22, KOFFING
	db 22, KOFFING
	db -1 ; end

	; BIKER (3)
	db "DWAYNE@", TRAINERTYPE_MOVES
	db 60, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 60, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 61, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 62, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db -1 ; end

	; BIKER (4)
	db "HARRIS@", TRAINERTYPE_MOVES
	db 60, FLAREON,    FIRE_SPIN, BITE, QUICK_ATTACK, TAKE_DOWN ; Réaliste (Valentin)
	db 60, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db 61, HOUNDOOM,   FLAMETHROWER, CRUNCH, ROAR, PURSUIT ; Réaliste (Valentin)
	db 62, RAPIDASH,   STOMP, FIRE_SPIN, TAKE_DOWN, AGILITY ; Réaliste (Valentin)
	db -1 ; end

	; BIKER (5)
	db "ZEKE@", TRAINERTYPE_MOVES
	db 60, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 60, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 61, MUK,        SLUDGE_BOMB, FIRE_PUNCH, MINIMIZE, ACID_ARMOR ; Réaliste (Valentin)
	db 62, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, MEAN_LOOK ; Réaliste (Valentin)
	db -1 ; end

	; BIKER (6)
	db "CHARLES@", TRAINERTYPE_MOVES
	db 60, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 60, CHARIZARD,  FLAMETHROWER, WING_ATTACK, EARTHQUAKE, SLASH ; Réaliste (Valentin)
	db 61, MUK,        SLUDGE_BOMB, FIRE_PUNCH, MINIMIZE, ACID_ARMOR ; Réaliste (Valentin)
	db 62, HOUNDOOM,   FLAMETHROWER, CRUNCH, ROAR, PURSUIT ; Réaliste (Valentin)
	db -1 ; end

	; BIKER (7)
	db "RILEY@", TRAINERTYPE_MOVES
	db 60, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 60, MUK,        SLUDGE_BOMB, FIRE_PUNCH, MINIMIZE, ACID_ARMOR ; Réaliste (Valentin)
	db 61, ARBOK,      SLUDGE_BOMB, EARTHQUAKE, GLARE, BITE ; Réaliste (Valentin)
	db 62, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, MEAN_LOOK ; Réaliste (Valentin)
	db -1 ; end

	; BIKER (8)
	db "JOEL@", TRAINERTYPE_MOVES
	db 60, MAGMAR,     FIRE_PUNCH, CONFUSE_RAY, SMOKESCREEN, FLAMETHROWER ; Réaliste (Valentin)
	db 60, MAGMAR,     FIRE_PUNCH, CONFUSE_RAY, SMOKESCREEN, FLAMETHROWER ; Réaliste (Valentin)
	db 61, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db 62, RAPIDASH,   STOMP, FIRE_SPIN, TAKE_DOWN, AGILITY ; Réaliste (Valentin)
	db -1 ; end

	; BIKER (9)
	db "GLENN@", TRAINERTYPE_MOVES
	db 60, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 60, MAGMAR,     FIRE_PUNCH, CONFUSE_RAY, SMOKESCREEN, FLAMETHROWER ; Réaliste (Valentin)
	db 61, HOUNDOOM,   FLAMETHROWER, CRUNCH, ROAR, PURSUIT ; Réaliste (Valentin)
	db 62, MUK,        SLUDGE_BOMB, FIRE_PUNCH, MINIMIZE, ACID_ARMOR ; Réaliste (Valentin)
	db -1 ; end

BlaineGroup:
	; BLAINE (1)
	db "BLAINE@", TRAINERTYPE_MOVES
	db 66, MAGCARGO,   FLAMETHROWER, ROCK_SLIDE, EARTHQUAKE, AMNESIA ; Réaliste (Valentin)
	db 67, MAGMAR,     FIRE_BLAST, THUNDERPUNCH, CROSS_CHOP, CONFUSE_RAY ; Réaliste (Valentin)
	db 67, NINETALES,  FLAMETHROWER, CONFUSE_RAY, HYPNOSIS, QUICK_ATTACK ; Réaliste (Valentin)
	db 68, HOUNDOOM,   FLAMETHROWER, CRUNCH, SOLARBEAM, SUNNY_DAY ; Réaliste (Valentin)
	db 69, ARCANINE,   FLAMETHROWER, EXTREMESPEED, CRUNCH, AGILITY ; Réaliste (Valentin)
	db 70, RAPIDASH,   FIRE_BLAST, STOMP, AGILITY, DOUBLE_KICK ; Réaliste (Valentin)
	db -1 ; end

	; BLAINE (2) ; Réaliste : revanche après Red
	db "BLAINE@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

BurglarGroup:
	; BURGLAR (1)
	db "DUNCAN@", TRAINERTYPE_MOVES
	db 47, WEEZING,    SLUDGE, HAZE, FIRE_BLAST, SELFDESTRUCT ; Réaliste (Valentin)
	db 47, WEEZING,    SLUDGE_BOMB, THUNDER, DESTINY_BOND, EXPLOSION ; Réaliste (Valentin)
	db 47, HOUNDOOM,   FLAMETHROWER, CRUNCH, FAINT_ATTACK, SHADOW_BALL ; Réaliste (Valentin)
	db 49, MAGMAR,     FLAMETHROWER, THUNDERPUNCH, CROSS_CHOP, CONFUSE_RAY ; Réaliste (Valentin)
	db -1 ; end

	; BURGLAR (2)
	db "EDDIE@", TRAINERTYPE_MOVES
	db 47, WEEZING,    SLUDGE, SMOKESCREEN, FIRE_BLAST, EXPLOSION ; Réaliste (Valentin)
	db 47, NINETALES,  FLAMETHROWER, CONFUSE_RAY, QUICK_ATTACK, HYPNOSIS ; Réaliste (Valentin)
	db 47, MAGMAR,     FLAMETHROWER, THUNDERPUNCH, CROSS_CHOP, CONFUSE_RAY ; Réaliste (Valentin)
	db 49, ARCANINE,   FIRE_BLAST, CRUNCH, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db -1 ; end

	; BURGLAR (3)
	db "COREY@", TRAINERTYPE_NORMAL
	db 28, KOFFING
	db 31, MAGMAR
	db 28, KOFFING
	db 33, KOFFING
	db -1 ; end

FirebreatherGroup:
	; FIREBREATHER (1)
	db "OTIS@", TRAINERTYPE_MOVES
	db 60, MAGMAR,     FIRE_PUNCH, CONFUSE_RAY, SMOKESCREEN, FLAMETHROWER ; Réaliste (Valentin)
	db 60, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 61, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db 62, NINETALES,  FLAMETHROWER, CONFUSE_RAY, QUICK_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; FIREBREATHER (2)
	db "DICK@", TRAINERTYPE_NORMAL
	db 19, CHARMELEON
	db -1 ; end

	; FIREBREATHER (3)
	db "NED@", TRAINERTYPE_NORMAL
	db 17, KOFFING
	db 18, GROWLITHE
	db 17, KOFFING
	db -1 ; end

	; FIREBREATHER (4)
	db "BURT@", TRAINERTYPE_MOVES
	db 60, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 60, MAGCARGO,   FLAMETHROWER, ROCK_THROW, AMNESIA, ACID_ARMOR ; Réaliste (Valentin)
	db 61, MAGMAR,     FIRE_PUNCH, CONFUSE_RAY, SMOKESCREEN, FLAMETHROWER ; Réaliste (Valentin)
	db 62, HOUNDOOM,   FLAMETHROWER, CRUNCH, ROAR, PURSUIT ; Réaliste (Valentin)
	db -1 ; end

	; FIREBREATHER (5)
	db "BILL@", TRAINERTYPE_MOVES
	db 17, KOFFING,    SMOG, POISON_GAS, SELFDESTRUCT, TACKLE ; Réaliste (Valentin)
	db 18, EKANS,      BITE, POISON_STING, WRAP, LEER ; Réaliste (Valentin)
	db -1 ; end

	; FIREBREATHER (6)
	db "WALT@", TRAINERTYPE_MOVES
	db 25, KOFFING,    SMOG, SMOKESCREEN, SELFDESTRUCT, SLUDGE ; Réaliste (Valentin)
	db 26, MAGMAR,     FIRE_PUNCH, SMOG, SMOKESCREEN, CROSS_CHOP ; Réaliste (Valentin)
	db -1 ; end

	; FIREBREATHER (7)
	db "RAY@", TRAINERTYPE_MOVES
	db 18, VULPIX,     EMBER, QUICK_ATTACK, HYPNOSIS, TAIL_WHIP ; Réaliste (Valentin)
	db 18, GROWLITHE,  EMBER, BITE, BODY_SLAM, LEER ; Réaliste (Valentin)
	db -1 ; end

	; FIREBREATHER (8)
	db "LYLE@", TRAINERTYPE_NORMAL
	db 31, KOFFING
	db 35, FLAREON
	db 31, KOFFING
	db -1 ; end

JugglerGroup:
	; JUGGLER (1)
	db "IRWIN@", TRAINERTYPE_MOVES
	db 24, VOLTORB,    SONICBOOM, SCREECH, SELFDESTRUCT, TACKLE ; Réaliste (Valentin)
	db 24, VOLTORB,    SONICBOOM, SCREECH, SELFDESTRUCT, TACKLE ; Réaliste (Valentin)
	db 24, VOLTORB,    SONICBOOM, SCREECH, SELFDESTRUCT, TACKLE ; Réaliste (Valentin)
	db 26, VOLTORB,    SONICBOOM, SCREECH, SELFDESTRUCT, TACKLE ; Réaliste (Valentin)
	db -1 ; end

	; JUGGLER (2)
	db "FRITZ@", TRAINERTYPE_NORMAL
	db 32, MR__MIME
	db 32, MAGMAR
	db 32, MACHOKE
	db -1 ; end

	; JUGGLER (3)
	db "HORTON@", TRAINERTYPE_MOVES
	db 60, ELECTRODE,  ROLLOUT, SCREECH, SONICBOOM, SELFDESTRUCT ; Réaliste (Valentin)
	db 60, ELECTRODE,  ROLLOUT, SCREECH, SONICBOOM, SELFDESTRUCT ; Réaliste (Valentin)
	db 61, ELECTRODE,  ROLLOUT, SCREECH, SONICBOOM, SELFDESTRUCT ; Réaliste (Valentin)
	db 62, ELECTRODE,  ROLLOUT, SCREECH, SONICBOOM, SELFDESTRUCT ; Réaliste (Valentin)
	db -1 ; end

	; JUGGLER (4)
	db "IRWIN@", TRAINERTYPE_NORMAL
	db  7, VOLTORB
	db 11, VOLTORB
	db 16, VOLTORB
	db 20, VOLTORB
	db -1 ; end

	; JUGGLER (5)
	db "IRWIN@", TRAINERTYPE_NORMAL
	db 20, VOLTORB
	db 25, VOLTORB
	db 29, VOLTORB
	db 33, ELECTRODE
	db -1 ; end

	; JUGGLER (6)
	db "IRWIN@", TRAINERTYPE_NORMAL
	db 20, VOLTORB
	db 25, VOLTORB
	db 29, VOLTORB
	db 33, ELECTRODE
	db -1 ; end

BlackbeltGroup:
	; BLACKBELT_T (1)
	db "KENJI@", TRAINERTYPE_NORMAL
	db 30, ONIX
	db 33, HITMONLEE
	db 30, ONIX
	db 36, MACHOKE
	db -1 ; end

	; BLACKBELT_T (2)
	db "YOSHI@", TRAINERTYPE_MOVES
	db 37, HITMONTOP,  ROLLING_KICK, RAPID_SPIN, COUNTER, AGILITY ; Réaliste (Valentin)
	db 38, HITMONLEE,  MIND_READER, HI_JUMP_KICK, ROLLING_KICK, MUD_SLAP ; Réaliste (Valentin)
	db -1 ; end

	; BLACKBELT_T (3)
	db "KENJI@", TRAINERTYPE_MOVES
	db 37, ONIX,       BIND, ROCK_THROW, TOXIC, DIG
	db 42, MACHAMP,    HEADBUTT, SWAGGER, THUNDERPUNCH, VITAL_THROW
	db 37, STEELIX,    EARTHQUAKE, ROCK_THROW, IRON_TAIL, SANDSTORM
	db 40, HITMONLEE,  DOUBLE_TEAM, HI_JUMP_KICK, MUD_SLAP, SWIFT
	db -1 ; end

	; BLACKBELT_T (4)
	db "LAO@", TRAINERTYPE_MOVES
	db 37, MACHAMP,    CROSS_CHOP, SEISMIC_TOSS, FIRE_PUNCH, FOCUS_ENERGY ; Réaliste (Valentin)
	db 38, HITMONCHAN, MACH_PUNCH, FIRE_PUNCH, ICE_PUNCH, THUNDERPUNCH ; Réaliste (Valentin)
	db -1 ; end

	; BLACKBELT_T (5)
	db "NOB@", TRAINERTYPE_MOVES
	db 37, MACHAMP,    CROSS_CHOP, SEISMIC_TOSS, FIRE_PUNCH, FOCUS_ENERGY ; Réaliste (Valentin)
	db 38, MACHAMP,    CROSS_CHOP, DIG, FIRE_PUNCH, FOCUS_ENERGY ; Réaliste (Valentin)
	db -1 ; end

	; BLACKBELT_T (6)
	db "KIYO@", TRAINERTYPE_MOVES
	db 37, PRIMEAPE,   KARATE_CHOP, SEISMIC_TOSS, DIG, THUNDERPUNCH ; Réaliste (Valentin)
	db 38, HITMONLEE,  MIND_READER, HI_JUMP_KICK, ROLLING_KICK, MUD_SLAP ; Réaliste (Valentin)
	db 38, HITMONCHAN, MACH_PUNCH, FIRE_PUNCH, ICE_PUNCH, THUNDERPUNCH ; Réaliste (Valentin)
	db -1 ; end

	; BLACKBELT_T (7)
	db "LUNG@", TRAINERTYPE_MOVES
	db 37, POLIWRATH,  HYPNOSIS, SUBMISSION, SURF, BELLY_DRUM ; Réaliste (Valentin)
	db 38, PRIMEAPE,   KARATE_CHOP, SEISMIC_TOSS, DIG, THUNDERPUNCH ; Réaliste (Valentin)
	db -1 ; end

	; BLACKBELT_T (8)
	db "KENJI@", TRAINERTYPE_MOVES
	db 51, HITMONTOP,  TRIPLE_KICK, MACH_PUNCH, DETECT, QUICK_ATTACK ; Réaliste (Valentin)
	db 51, PRIMEAPE,   CROSS_CHOP, THRASH, ROCK_SLIDE, ICE_PUNCH ; Réaliste (Valentin)
	db 51, HITMONLEE,  HI_JUMP_KICK, MEGA_KICK, MACH_PUNCH, MIND_READER ; Réaliste (Valentin)
	db 52, MACHAMP,    CROSS_CHOP, FIRE_PUNCH, THUNDERPUNCH, DIG ; Réaliste (Valentin)
	db -1 ; end

	; BLACKBELT_T (9)
	db "WAI@", TRAINERTYPE_NORMAL
	db 33, MACHOKE
	db 36, MACHOKE
	db 38, MACHOKE
	db -1 ; end

ExecutiveMGroup:
	; EXECUTIVEM (1)
	db "EXECUTIVE@", TRAINERTYPE_MOVES
	db 50, WEEZING,    SLUDGE, SMOKESCREEN, FIRE_BLAST, EXPLOSION ; Réaliste (Valentin)
	db 50, MACHAMP,    CROSS_CHOP, FIRE_PUNCH, ICE_PUNCH, DIG ; Réaliste (Valentin)
	db 50, SNEASEL,    FAINT_ATTACK, ICE_PUNCH, SLASH, QUICK_ATTACK ; Réaliste (Valentin)
	db 51, CROBAT,     FLY, CONFUSE_RAY, FAINT_ATTACK, LEECH_LIFE ; Réaliste (Valentin)
	db 51, GENGAR,     HYPNOSIS, DREAM_EATER, SHADOW_BALL, DESTINY_BOND ; Réaliste (Valentin)
	db 52, HOUNDOOM,   FLAMETHROWER, CRUNCH, SLUDGE_BOMB, SHADOW_BALL ; Réaliste (Valentin)
	db -1 ; end

	; EXECUTIVEM (2)
	db "EXECUTIVE@", TRAINERTYPE_MOVES
	db 50, MAGNETON,   ZAP_CANNON, LOCK_ON, TRI_ATTACK, SWIFT ; Réaliste (Valentin)
	db 50, HYPNO,      PSYCHIC_M, ICE_PUNCH, FIRE_PUNCH, HYPNOSIS ; Réaliste (Valentin)
	db 51, RATICATE,   SUPER_FANG, QUICK_ATTACK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 52, CROBAT,     FLY, CONFUSE_RAY, FAINT_ATTACK, LEECH_LIFE ; Réaliste (Valentin)
	db -1 ; end

	; EXECUTIVEM (3)
	db "EXECUTIVE@", TRAINERTYPE_MOVES
	db 50, WEEZING,    SLUDGE, SMOKESCREEN, FIRE_BLAST, EXPLOSION ; Réaliste (Valentin)
	db 50, WEEZING,    SLUDGE_BOMB, THUNDER, DESTINY_BOND, EXPLOSION ; Réaliste (Valentin)
	db 50, MUK,        SLUDGE_BOMB, MEAN_LOOK, ICE_PUNCH, DYNAMICPUNCH ; Réaliste (Valentin)
	db 51, WEEZING,    SLUDGE, HAZE, FIRE_BLAST, SELFDESTRUCT ; Réaliste (Valentin)
	db 52, WEEZING,    SLUDGE_BOMB, SMOKESCREEN, FIRE_BLAST, EXPLOSION ; Réaliste (Valentin)
	db -1 ; end

	; EXECUTIVEM (4)
	db "EXECUTIVE@", TRAINERTYPE_NORMAL
	db 42, CROBAT ; Réaliste (Valentin)
	db 42, RATICATE ; Réaliste (Valentin)
	db 43, WEEZING ; Réaliste (Valentin)
	db 44, HOUNDOOM ; Réaliste (Valentin)
	db -1 ; end

PsychicGroup:
	; PSYCHIC_T (1)
	db "NATHAN@", TRAINERTYPE_MOVES
	db 29, XATU,       NIGHT_SHADE, DRILL_PECK, QUICK_ATTACK, TELEPORT ; Réaliste (Valentin)
	db 29, HYPNO,      HYPNOSIS, CONFUSION, HEADBUTT, DISABLE ; Réaliste (Valentin)
	db 29, KADABRA,    PSYBEAM, RECOVER, LIGHT_SCREEN, DISABLE ; Réaliste (Valentin)
	db 30, GIRAFARIG,  CONFUSION, STOMP, AGILITY, BATON_PASS ; Réaliste (Valentin)
	db -1 ; end

	; PSYCHIC_T (2)
	db "FRANKLIN@", TRAINERTYPE_MOVES
	db 60, ALAKAZAM,   PSYBEAM, RECOVER, FIRE_PUNCH, ICE_PUNCH ; Réaliste (Valentin)
	db 60, ESPEON,     PSYCHIC_M, SHADOW_BALL, MORNING_SUN, BITE ; Réaliste (Valentin)
	db 61, XATU,       NIGHT_SHADE, FUTURE_SIGHT, DRILL_PECK, QUICK_ATTACK ; Réaliste (Valentin)
	db 62, MR__MIME,   PSYBEAM, BARRIER, LIGHT_SCREEN, REFLECT ; Réaliste (Valentin)
	db -1 ; end

	; PSYCHIC_T (3)
	db "HERMAN@", TRAINERTYPE_MOVES
	db 60, EXEGGUTOR,  PSYCHIC_M, EGG_BOMB, SLEEP_POWDER, LEECH_SEED ; Réaliste (Valentin)
	db 60, SLOWBRO,    CONFUSION, SURF, DISABLE, HEADBUTT ; Réaliste (Valentin)
	db 61, HYPNO,      HYPNOSIS, CONFUSION, HEADBUTT, DISABLE ; Réaliste (Valentin)
	db 62, XATU,       NIGHT_SHADE, FUTURE_SIGHT, DRILL_PECK, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; PSYCHIC_T (4)
	db "FIDEL@", TRAINERTYPE_MOVES
	db 60, XATU,       NIGHT_SHADE, FUTURE_SIGHT, DRILL_PECK, QUICK_ATTACK ; Réaliste (Valentin)
	db 60, ALAKAZAM,   PSYBEAM, RECOVER, FIRE_PUNCH, ICE_PUNCH ; Réaliste (Valentin)
	db 61, ESPEON,     PSYCHIC_M, SHADOW_BALL, MORNING_SUN, BITE ; Réaliste (Valentin)
	db 62, GIRAFARIG,  PSYBEAM, STOMP, AGILITY, BATON_PASS ; Réaliste (Valentin)
	db -1 ; end

	; PSYCHIC_T (5)
	db "GREG@", TRAINERTYPE_MOVES
	db 31, HYPNO,      HYPNOSIS, NIGHTMARE, CONFUSION, LIGHT_SCREEN ; Réaliste (Valentin)
	db 31, GIRAFARIG,  CONFUSION, STOMP, AGILITY, BATON_PASS ; Réaliste (Valentin)
	db 32, HYPNO,      HYPNOSIS, NIGHTMARE, CONFUSION, ICE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; PSYCHIC_T (6)
	db "NORMAN@", TRAINERTYPE_MOVES
	db 37, SLOWBRO,    CURSE, SURF, CONFUSION, HEADBUTT ; Réaliste (Valentin)
	db 38, SLOWBRO,    WITHDRAW, SURF, CONFUSION, CURSE ; Réaliste (Valentin)
	db -1 ; end

	; PSYCHIC_T (7)
	db "MARK@", TRAINERTYPE_MOVES
	db 29, KADABRA,       FIRE_PUNCH, ICE_PUNCH, THUNDERPUNCH, LIGHT_SCREEN ; Réaliste (Valentin)
	db 29, XATU,       NIGHT_SHADE, DRILL_PECK, QUICK_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db 30, HYPNO,      HYPNOSIS, NIGHTMARE, CONFUSION, HEADBUTT ; Réaliste (Valentin)
	db 30, KADABRA,    PSYBEAM, RECOVER, LIGHT_SCREEN, FIRE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; PSYCHIC_T (8)
	db "PHIL@", TRAINERTYPE_MOVES
	db 39, XATU,       FUTURE_SIGHT, NIGHTMARE, NIGHT_SHADE, DRILL_PECK ; Réaliste (Valentin)
	db 39, ALAKAZAM,    PSYCHIC_M, RECOVER, LIGHT_SCREEN, FIRE_PUNCH ; Réaliste (Valentin)
	db 40, GIRAFARIG,  STOMP, CONFUSION, SHADOW_BALL, AGILITY ; Réaliste (Valentin)
	db -1 ; end

	; PSYCHIC_T (9)
	db "RICHARD@", TRAINERTYPE_MOVES
	db 54, XATU,       PSYCHIC_M, CONFUSE_RAY, FUTURE_SIGHT, FLY ; Réaliste (Valentin)
	db 55, SLOWKING,   PSYCHIC_M, SURF, AMNESIA, BLIZZARD ; Réaliste (Valentin)
	db 55, ALAKAZAM,   PSYCHIC_M, RECOVER, FIRE_PUNCH, ICE_PUNCH ; Réaliste (Valentin)
	db 56, ESPEON,     PSYCHIC_M, MORNING_SUN, SHADOW_BALL, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; PSYCHIC_T (10)
	db "GILBERT@", TRAINERTYPE_MOVES
	db 44, STARMIE,    SURF, THUNDER, BLIZZARD, RECOVER ; Réaliste (Valentin)
	db 44, EXEGGUTOR,  CONFUSION, EGG_BOMB, HYPNOSIS, LEECH_SEED ; Réaliste (Valentin)
	db 44, ESPEON,     PSYBEAM, QUICK_ATTACK, SHADOW_BALL, SAND_ATTACK ; Réaliste (Valentin)
	db 45, GIRAFARIG,  PSYBEAM, FUTURE_SIGHT, AGILITY, STOMP ; Réaliste (Valentin)
	db -1 ; end

	; PSYCHIC_T (11)
	db "JARED@", TRAINERTYPE_MOVES
	db 60, MR__MIME,   PSYBEAM, BARRIER, LIGHT_SCREEN, REFLECT ; Réaliste (Valentin)
	db 60, EXEGGUTOR,  PSYCHIC_M, EGG_BOMB, SLEEP_POWDER, LEECH_SEED ; Réaliste (Valentin)
	db 61, EXEGGUTOR,  PSYCHIC_M, EGG_BOMB, SLEEP_POWDER, LEECH_SEED ; Réaliste (Valentin)
	db 62, GIRAFARIG,  PSYBEAM, STOMP, AGILITY, BATON_PASS ; Réaliste (Valentin)
	db -1 ; end

	; PSYCHIC_T (12)
	db "RODNEY@", TRAINERTYPE_NORMAL
	db 32, DROWZEE
	db 37, HYPNO
	db -1 ; end

PicnickerGroup:
	; PICNICKER (1)
	db "LIZ@", TRAINERTYPE_MOVES
	db 15, NIDORAN_F,  DOUBLE_KICK, SCRATCH, CHARM, SUPERSONIC ; Réaliste (Valentin)
	db 15, FURRET,     QUICK_ATTACK, SLASH, DEFENSE_CURL, PURSUIT ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (2)
	db "GINA@", TRAINERTYPE_MOVES
	db 24, SKIPLOOM,     LEECH_SEED, SLEEP_POWDER, SYNTHESIS, TACKLE ; Réaliste (Valentin)
	db 24, SKIPLOOM,   STUN_SPORE, LEECH_SEED, REFLECT, TACKLE ; Réaliste (Valentin)
	db 26, IVYSAUR,    RAZOR_LEAF, SLEEP_POWDER, LEECH_SEED, POISONPOWDER ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (3)
	db "BROOKE@", TRAINERTYPE_MOVES
	db 25, FLAAFFY,    THUNDERSHOCK, THUNDER_WAVE, COTTON_SPORE, TAKE_DOWN ; Réaliste (Valentin)
	db 26, PIKACHU,    THUNDERBOLT, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (4)
	db "KIM@", TRAINERTYPE_MOVES
	db 25, PONYTA,     EMBER, STOMP, DOUBLE_KICK, GROWL ; Réaliste (Valentin)
	db 26, VULPIX,     EMBER, CONFUSE_RAY, QUICK_ATTACK, HYPNOSIS ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (5)
	db "CINDY@", TRAINERTYPE_MOVES
	db 60, NIDOQUEEN,  BODY_SLAM, DOUBLE_KICK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 60, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db 61, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, MEAN_LOOK ; Réaliste (Valentin)
	db 62, QWILFISH,   PIN_MISSILE, SPIKES, SURF, MINIMIZE ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (6)
	db "HOPE@", TRAINERTYPE_MOVES
	db 60, AMPHAROS,   THUNDERPUNCH, FIRE_PUNCH, THUNDER_WAVE, COTTON_SPORE ; Réaliste (Valentin)
	db 60, AZUMARILL,  SURF, DOUBLE_EDGE, RAIN_DANCE, ICE_PUNCH ; Réaliste (Valentin)
	db 61, CLEFABLE,   DOUBLESLAP, MOONLIGHT, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 62, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (7)
	db "SHARON@", TRAINERTYPE_MOVES
	db 60, FURRET,     RETURN, SHADOW_BALL, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db 60, RAPIDASH,   STOMP, FIRE_SPIN, TAKE_DOWN, AGILITY ; Réaliste (Valentin)
	db 61, NINETALES,  FLAMETHROWER, CONFUSE_RAY, QUICK_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db 62, PERSIAN,    SLASH, SHADOW_BALL, BITE, SCREECH ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (8)
	db "DEBRA@", TRAINERTYPE_NORMAL
	db 37, SEAKING
	db -1 ; end

	; PICNICKER (9)
	db "GINA@", TRAINERTYPE_MOVES
	db 38, JUMPLUFF,   LEECH_SEED, SLEEP_POWDER, MEGA_DRAIN, COTTON_SPORE ; Réaliste (Valentin)
	db 38, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 38, SUNFLORA,   RAZOR_LEAF, GROWTH, MEGA_DRAIN, PETAL_DANCE ; Réaliste (Valentin)
	db 39, VENUSAUR,   RAZOR_LEAF, SLEEP_POWDER, LEECH_SEED, GROWTH ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (10)
	db "ERIN@", TRAINERTYPE_MOVES
	db 22, PONYTA,     STOMP, EMBER, DOUBLE_KICK, TAIL_WHIP ; Réaliste (Valentin)
	db 22, VULPIX,     EMBER, CONFUSE_RAY, QUICK_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db 22, GROWLITHE,  BITE, EMBER, BODY_SLAM, LEER ; Réaliste (Valentin)
	db 23, PONYTA,     STOMP, FLAME_WHEEL, QUICK_ATTACK, EMBER ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (11)
	db "LIZ@", TRAINERTYPE_MOVES
	db 30, NIDOQUEEN,  DOUBLE_KICK, BODY_SLAM, POISON_STING, TAIL_WHIP ; Réaliste (Valentin)
	db 30, VICTREEBEL, RAZOR_LEAF, ACID, SLEEP_POWDER, WRAP ; Réaliste (Valentin)
	db 30, VILEPLUME,  ACID, SLEEP_POWDER, STUN_SPORE, POISONPOWDER ; Réaliste (Valentin)
	db 31, NIDOKING,   THRASH, DOUBLE_KICK, HORN_ATTACK, POISON_STING ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (12)
	db "LIZ@", TRAINERTYPE_MOVES
	db 41, NIDOQUEEN,  BODY_SLAM, DOUBLE_KICK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 41, VICTREEBEL, RAZOR_LEAF, SLEEP_POWDER, ACID, WRAP ; Réaliste (Valentin)
	db 41, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 42, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (13)
	db "HEIDI@", TRAINERTYPE_MOVES
	db 60, JUMPLUFF,   LEECH_SEED, SLEEP_POWDER, MEGA_DRAIN, COTTON_SPORE ; Réaliste (Valentin)
	db 60, JUMPLUFF,   LEECH_SEED, SLEEP_POWDER, MEGA_DRAIN, COTTON_SPORE ; Réaliste (Valentin)
	db 61, BELLOSSOM,  PETAL_DANCE, SOLARBEAM, SUNNY_DAY, STUN_SPORE ; Réaliste (Valentin)
	db 62, SUNFLORA,   RAZOR_LEAF, GROWTH, MEGA_DRAIN, PETAL_DANCE ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (14)
	db "EDNA@", TRAINERTYPE_MOVES
	db 60, NIDOQUEEN,  BODY_SLAM, DOUBLE_KICK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 60, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db 61, CLEFABLE,   DOUBLESLAP, MOONLIGHT, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 62, NINETALES,  FLAMETHROWER, CONFUSE_RAY, QUICK_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (15)
	db "GINA@", TRAINERTYPE_MOVES
	db 50, JUMPLUFF,   LEECH_SEED, SLEEP_POWDER, MEGA_DRAIN, COTTON_SPORE ; Réaliste (Valentin)
	db 50, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 50, SUNFLORA,   RAZOR_LEAF, GROWTH, MEGA_DRAIN, PETAL_DANCE ; Réaliste (Valentin)
	db 51, VENUSAUR,   RAZOR_LEAF, SLEEP_POWDER, LEECH_SEED, GROWTH ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (16)
	db "TIFFANY@", TRAINERTYPE_MOVES
	db 50, WIGGLYTUFF, BODY_SLAM, SING, DOUBLESLAP, DEFENSE_CURL ; Réaliste (Valentin)
	db 50, AMPHAROS,   THUNDERPUNCH, FIRE_PUNCH, THUNDER_WAVE, COTTON_SPORE ; Réaliste (Valentin)
	db 50, GRANBULL,   BITE, LICK, SCARY_FACE, RAGE ; Réaliste (Valentin)
	db 51, CLEFABLE,   DOUBLESLAP, MOONLIGHT, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (17)
	db "TIFFANY@", TRAINERTYPE_MOVES
	db 60, WIGGLYTUFF, BODY_SLAM, SING, DOUBLESLAP, DEFENSE_CURL ; Réaliste (Valentin)
	db 60, AMPHAROS,   THUNDERPUNCH, FIRE_PUNCH, THUNDER_WAVE, COTTON_SPORE ; Réaliste (Valentin)
	db 60, GRANBULL,   BITE, LICK, SCARY_FACE, RAGE ; Réaliste (Valentin)
	db 60, CLEFABLE,   DOUBLESLAP, MOONLIGHT, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 61, TOGETIC,    METRONOME, ENCORE, SWEET_KISS, SAFEGUARD ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (18)
	db "ERIN@", TRAINERTYPE_MOVES
	db 60, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db 60, NINETALES,  FLAMETHROWER, CONFUSE_RAY, QUICK_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db 60, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db 60, RAPIDASH,   STOMP, FIRE_SPIN, TAKE_DOWN, AGILITY ; Réaliste (Valentin)
	db 61, RAPIDASH,   STOMP, FIRE_SPIN, TAKE_DOWN, AGILITY ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (19)
	db "TANYA@", TRAINERTYPE_MOVES
	db 60, EXEGGUTOR,  PSYCHIC_M, EGG_BOMB, SLEEP_POWDER, LEECH_SEED ; Réaliste (Valentin)
	db 60, VENUSAUR,   RAZOR_LEAF, SLEEP_POWDER, LEECH_SEED, GROWTH ; Réaliste (Valentin)
	db 61, TANGELA,    MEGA_DRAIN, SLEEP_POWDER, BIND, STUN_SPORE ; Réaliste (Valentin)
	db 62, JUMPLUFF,   LEECH_SEED, SLEEP_POWDER, MEGA_DRAIN, COTTON_SPORE ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (20)
	db "TIFFANY@", TRAINERTYPE_MOVES
	db 37, CLEFABLE,   SING, MOONLIGHT, THUNDER, ICE_PUNCH ; Réaliste (Valentin)
	db 37, WIGGLYTUFF, SING, BODY_SLAM, REST, SNORE ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (21)
	db "ERIN@", TRAINERTYPE_MOVES
	db 66, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db 66, NINETALES,  FLAMETHROWER, CONFUSE_RAY, QUICK_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db 66, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db 66, RAPIDASH,   STOMP, FIRE_SPIN, TAKE_DOWN, AGILITY ; Réaliste (Valentin)
	db 67, RAPIDASH,   STOMP, FIRE_SPIN, TAKE_DOWN, AGILITY ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (22)
	db "LIZ@", TRAINERTYPE_MOVES
	db 50, NIDOQUEEN,  BODY_SLAM, DOUBLE_KICK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 50, VICTREEBEL, RAZOR_LEAF, SLEEP_POWDER, ACID, WRAP ; Réaliste (Valentin)
	db 50, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 51, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (23)
	db "LIZ@", TRAINERTYPE_MOVES
	db 60, NIDOQUEEN,  BODY_SLAM, DOUBLE_KICK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 60, VICTREEBEL, RAZOR_LEAF, SLEEP_POWDER, ACID, WRAP ; Réaliste (Valentin)
	db 60, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 60, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db 61, CLEFABLE,   DOUBLESLAP, MOONLIGHT, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (24)
	db "GINA@", TRAINERTYPE_MOVES
	db 60, JUMPLUFF,   LEECH_SEED, SLEEP_POWDER, MEGA_DRAIN, COTTON_SPORE ; Réaliste (Valentin)
	db 60, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 60, SUNFLORA,   RAZOR_LEAF, GROWTH, MEGA_DRAIN, PETAL_DANCE ; Réaliste (Valentin)
	db 60, VENUSAUR,   RAZOR_LEAF, SLEEP_POWDER, LEECH_SEED, GROWTH ; Réaliste (Valentin)
	db 61, TANGELA,    MEGA_DRAIN, SLEEP_POWDER, BIND, STUN_SPORE ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (25)
	db "GINA@", TRAINERTYPE_MOVES
	db 66, JUMPLUFF,   LEECH_SEED, SLEEP_POWDER, MEGA_DRAIN, COTTON_SPORE ; Réaliste (Valentin)
	db 66, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 66, SUNFLORA,   RAZOR_LEAF, GROWTH, MEGA_DRAIN, PETAL_DANCE ; Réaliste (Valentin)
	db 66, VENUSAUR,   RAZOR_LEAF, SLEEP_POWDER, LEECH_SEED, GROWTH ; Réaliste (Valentin)
	db 67, TANGELA,    MEGA_DRAIN, SLEEP_POWDER, BIND, STUN_SPORE ; Réaliste (Valentin)
	db -1 ; end

	; PICNICKER (26)
	db "TIFFANY@", TRAINERTYPE_MOVES
	db 66, WIGGLYTUFF, BODY_SLAM, SING, DOUBLESLAP, DEFENSE_CURL ; Réaliste (Valentin)
	db 66, AMPHAROS,   THUNDERPUNCH, FIRE_PUNCH, THUNDER_WAVE, COTTON_SPORE ; Réaliste (Valentin)
	db 66, GRANBULL,   BITE, LICK, SCARY_FACE, RAGE ; Réaliste (Valentin)
	db 66, CLEFABLE,   DOUBLESLAP, MOONLIGHT, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 67, TOGETIC,    METRONOME, ENCORE, SWEET_KISS, SAFEGUARD ; Réaliste (Valentin)
	db -1 ; end

CamperGroup:
	; CAMPER (1)
	db "ROLAND@", TRAINERTYPE_MOVES
	db 15, NIDORAN_M,  HORN_ATTACK, DOUBLE_KICK, LEER, SUPERSONIC ; Réaliste (Valentin)
	db 15, RATTATA,    HYPER_FANG, QUICK_ATTACK, BITE, TAIL_WHIP ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (2)
	db "TODD@", TRAINERTYPE_MOVES
	db 25, PSYDUCK,    CONFUSION, DISABLE, ICE_BEAM, SCREECH ; Réaliste (Valentin)
	db 25, POLIWHIRL,    HYPNOSIS, WATER_GUN, DOUBLESLAP, RAIN_DANCE ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (3)
	db "IVAN@", TRAINERTYPE_MOVES
	db 24, DIGLETT,    MAGNITUDE, SAND_ATTACK, FAINT_ATTACK, SCRATCH ; Réaliste (Valentin)
	db 25, GOLBAT,     BITE, CONFUSE_RAY, LEECH_LIFE, SCREECH ; Réaliste (Valentin)
	db 26, DUGTRIO,    TRI_ATTACK, MAGNITUDE, SAND_ATTACK, FAINT_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (4)
	db "ELLIOT@", TRAINERTYPE_MOVES
	db 25, SANDSLASH,  SLASH, POISON_STING, SAND_ATTACK, METAL_CLAW ; Réaliste (Valentin)
	db 26, AZUMARILL,     ROLLOUT, DEFENSE_CURL, BUBBLEBEAM, WATER_GUN ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (5)
	db "BARRY@", TRAINERTYPE_MOVES
	db 60, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db 60, WEEZING,    SLUDGE_BOMB, FLAMETHROWER, THUNDERBOLT, EXPLOSION ; Réaliste (Valentin)
	db 61, GENGAR,     SHADOW_BALL, HYPNOSIS, DREAM_EATER, THUNDERBOLT ; Réaliste (Valentin)
	db 62, BEEDRILL,   TWINEEDLE, PIN_MISSILE, FURY_ATTACK, FOCUS_ENERGY ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (6)
	db "LLOYD@", TRAINERTYPE_MOVES
	db 60, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db 60, NIDOQUEEN,  BODY_SLAM, DOUBLE_KICK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 61, SANDSLASH,  SLASH, SWIFT, POISON_STING, DIG ; Réaliste (Valentin)
	db 62, ARCANINE,   FLAME_WHEEL, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (7)
	db "DEAN@", TRAINERTYPE_MOVES
	db 60, GOLDUCK,    SURF, CONFUSION, DISABLE, ICE_PUNCH ; Réaliste (Valentin)
	db 60, SANDSLASH,  SLASH, SWIFT, POISON_STING, DIG ; Réaliste (Valentin)
	db 61, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db 62, DONPHAN,    EARTHQUAKE, RAPID_SPIN, ROLLOUT, DEFENSE_CURL ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (8)
	db "SID@", TRAINERTYPE_MOVES
	db 60, DUGTRIO,    SLASH, DIG, MAGNITUDE, TRI_ATTACK ; Réaliste (Valentin)
	db 60, PRIMEAPE,   CROSS_CHOP, THRASH, SCREECH, ROCK_SLIDE ; Réaliste (Valentin)
	db 61, POLIWRATH,  SURF, BODY_SLAM, HYPNOSIS, ICE_PUNCH ; Réaliste (Valentin)
	db 62, MACHAMP,    KARATE_CHOP, SEISMIC_TOSS, VITAL_THROW, FIRE_PUNCH ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (9)
	db "HARVEY@", TRAINERTYPE_NORMAL
	db 17, NIDORINO
	db -1 ; end

	; CAMPER (10)
	db "DALE@", TRAINERTYPE_NORMAL
	db 17, NIDORINO
	db -1 ; end

	; CAMPER (11)
	db "TED@", TRAINERTYPE_MOVES
	db 22, MANKEY,     KARATE_CHOP, FURY_SWIPES, ROCK_SLIDE, LEER ; Réaliste (Valentin)
	db 22, MACHOP,     KARATE_CHOP, SEISMIC_TOSS, FOCUS_ENERGY, LOW_KICK ; Réaliste (Valentin)
	db 22, SANDSLASH,  METAL_CLAW, POISON_STING, SAND_ATTACK, DEFENSE_CURL ; Réaliste (Valentin)
	db 23, PHANPY,     BODY_SLAM, ANCIENTPOWER, DEFENSE_CURL, GROWL ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (12)
	db "TODD@", TRAINERTYPE_MOVES
	db 38, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 38, GOLDUCK,    SURF, CONFUSION, DISABLE, ICE_PUNCH ; Réaliste (Valentin)
	db 38, SANDSLASH,  SLASH, SWIFT, POISON_STING, DIG ; Réaliste (Valentin)
	db 39, MAGCARGO,   FLAMETHROWER, ROCK_THROW, AMNESIA, ACID_ARMOR ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (13)
	db "TODD@", TRAINERTYPE_MOVES
	db 50, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 50, GOLDUCK,    SURF, CONFUSION, DISABLE, ICE_PUNCH ; Réaliste (Valentin)
	db 50, SANDSLASH,  SLASH, SWIFT, POISON_STING, DIG ; Réaliste (Valentin)
	db 51, MAGCARGO,   FLAMETHROWER, ROCK_THROW, AMNESIA, ACID_ARMOR ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (14)
	db "THOMAS@", TRAINERTYPE_NORMAL
	db 37, GRAVELER
	db 40, GRAVELER
	db 44, GOLBAT
	db 47, GOLDUCK
	db -1 ; end

	; CAMPER (15)
	db "LEROY@", TRAINERTYPE_NORMAL
	db 37, GRAVELER
	db 40, GRAVELER
	db 44, GOLBAT
	db 47, GOLDUCK
	db -1 ; end

	; CAMPER (16)
	db "DAVID@", TRAINERTYPE_NORMAL
	db 37, GRAVELER
	db 40, GRAVELER
	db 44, GOLBAT
	db 47, GOLDUCK
	db -1 ; end

	; CAMPER (17)
	db "JOHN@", TRAINERTYPE_NORMAL
	db 37, GRAVELER
	db 40, GRAVELER
	db 44, GOLBAT
	db 47, GOLDUCK
	db -1 ; end

	; CAMPER (18)
	db "JERRY@", TRAINERTYPE_MOVES
	db 60, SANDSLASH,  SLASH, SWIFT, POISON_STING, DIG ; Réaliste (Valentin)
	db 60, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 61, RHYDON,     STOMP, FURY_ATTACK, HORN_DRILL, ROCK_SLIDE ; Réaliste (Valentin)
	db 62, OMASTAR,    HYDRO_PUMP, ANCIENTPOWER, ICE_BEAM, PROTECT ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (19)
	db "SPENCER@", TRAINERTYPE_MOVES
	db 37, SANDSLASH,  SLASH, DIG, METAL_CLAW, SAND_ATTACK ; Réaliste (Valentin)
	db 38, CROBAT,     WING_ATTACK, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (20)
	db "TODD@", TRAINERTYPE_MOVES
	db 60, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 60, GOLDUCK,    SURF, CONFUSION, DISABLE, ICE_PUNCH ; Réaliste (Valentin)
	db 60, SANDSLASH,  SLASH, SWIFT, POISON_STING, DIG ; Réaliste (Valentin)
	db 60, MAGCARGO,   FLAMETHROWER, ROCK_THROW, AMNESIA, ACID_ARMOR ; Réaliste (Valentin)
	db 61, DONPHAN,    EARTHQUAKE, RAPID_SPIN, ROLLOUT, DEFENSE_CURL ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (21)
	db "TODD@", TRAINERTYPE_MOVES
	db 66, GOLEM,      ROLLOUT, MAGNITUDE, SELFDESTRUCT, DEFENSE_CURL ; Réaliste (Valentin)
	db 66, GOLDUCK,    SURF, CONFUSION, DISABLE, ICE_PUNCH ; Réaliste (Valentin)
	db 66, SANDSLASH,  SLASH, SWIFT, POISON_STING, DIG ; Réaliste (Valentin)
	db 66, MAGCARGO,   FLAMETHROWER, ROCK_THROW, AMNESIA, ACID_ARMOR ; Réaliste (Valentin)
	db 67, DONPHAN,    EARTHQUAKE, RAPID_SPIN, ROLLOUT, DEFENSE_CURL ; Réaliste (Valentin)
	db -1 ; end

	; CAMPER (22)
	db "QUENTIN@", TRAINERTYPE_MOVES
	db 51, FEAROW,     DRILL_PECK, FURY_ATTACK, QUICK_ATTACK, AGILITY ; Réaliste (Valentin)
	db 51, PRIMEAPE,   CROSS_CHOP, THRASH, SEISMIC_TOSS, SCREECH ; Réaliste (Valentin)
	db 51, KANGASKHAN, DIZZY_PUNCH, BITE, THUNDERPUNCH, ICE_PUNCH ; Réaliste (Valentin)
	db 52, TAUROS,     THRASH, PURSUIT, THUNDER, FIRE_BLAST ; Réaliste (Valentin)
	db -1 ; end

ExecutiveFGroup:
	; EXECUTIVEF (1)
	db "EXECUTIVE@", TRAINERTYPE_MOVES
	db 50, VILEPLUME,  SLEEP_POWDER, PETAL_DANCE, SLUDGE_BOMB, MOONLIGHT ; Réaliste (Valentin)
	db 50, MURKROW,    DRILL_PECK, NIGHT_SHADE, FAINT_ATTACK, FLY ; Réaliste (Valentin)
	db 51, PERSIAN,    SLASH, FAINT_ATTACK, HYPNOSIS, SHADOW_BALL ; Réaliste (Valentin)
	db 51, CROBAT,     FLY, CONFUSE_RAY, BITE, LEECH_LIFE ; Réaliste (Valentin)
	db 52, ARBOK,      GLARE, SLUDGE_BOMB, CRUNCH, DIG ; Réaliste (Valentin)
	db -1 ; end

	; EXECUTIVEF (2)
	db "EXECUTIVE@", TRAINERTYPE_NORMAL
	db 42, ARBOK ; Réaliste (Valentin)
	db 42, VILEPLUME ; Réaliste (Valentin)
	db 43, PERSIAN ; Réaliste (Valentin)
	db 44, MURKROW ; Réaliste (Valentin)
	db -1 ; end

SageGroup:
	; SAGE (1)
	db "CHOW@", TRAINERTYPE_MOVES
	db  8, BELLSPROUT, VINE_WHIP, LEECH_LIFE, SYNTHESIS, GROWTH ; Réaliste (Valentin)
	db  8, BELLSPROUT, VINE_WHIP, ENCORE, GROWTH, LEECH_LIFE ; Réaliste (Valentin)
	db -1 ; end

	; SAGE (2)
	db "NICO@", TRAINERTYPE_MOVES
	db  8, BELLSPROUT, VINE_WHIP, SYNTHESIS, GROWTH, LEECH_LIFE ; Réaliste (Valentin)
	db  8, SENTRET,    TACKLE, PURSUIT, DEFENSE_CURL, REVERSAL ; Réaliste (Valentin)
	db -1 ; end

	; SAGE (3)
	db "JIN@", TRAINERTYPE_MOVES
	db  9, BELLSPROUT, VINE_WHIP, LEECH_LIFE, SYNTHESIS, GROWTH ; Réaliste (Valentin)
	db  9, BELLSPROUT, VINE_WHIP, ENCORE, GROWTH, REFLECT ; Réaliste (Valentin)
	db  9, GASTLY,     LICK, HYPNOSIS, SPITE, PSYWAVE ; Réaliste (Valentin)
	db -1 ; end

	; SAGE (4)
	db "TROY@", TRAINERTYPE_MOVES
	db  9, BELLSPROUT, VINE_WHIP, LEECH_LIFE, GROWTH, ENCORE ; Réaliste (Valentin)
	db  9, HOOTHOOT,   TACKLE, FORESIGHT, FAINT_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db  9, LEDYBA,     TACKLE, SUPERSONIC, PSYBEAM, LIGHT_SCREEN ; Réaliste (Valentin)
	db -1 ; end

	; SAGE (5)
	db "JEFFREY@", TRAINERTYPE_MOVES
	db 31, HAUNTER,    HYPNOSIS, NIGHTMARE, NIGHT_SHADE, CURSE ; Réaliste (Valentin)
	db 31, MISDREAVUS, PSYBEAM, CONFUSE_RAY, SPITE, PSYWAVE ; Réaliste (Valentin)
	db -1 ; end

	; SAGE (6)
	db "PING@", TRAINERTYPE_MOVES
	db 29, HAUNTER,     HYPNOSIS, LICK, NIGHT_SHADE, SPITE ; Réaliste (Valentin)
	db 29, HAUNTER,     CONFUSE_RAY, LICK, CURSE, NIGHT_SHADE ; Réaliste (Valentin)
	db 29, HAUNTER,     MEAN_LOOK, PERISH_SONG, CURSE, NIGHT_SHADE ; Réaliste (Valentin)
	db 30, HAUNTER,    HYPNOSIS, NIGHT_SHADE, LICK, CONFUSE_RAY ; Réaliste (Valentin)
	db -1 ; end

	; SAGE (7)
	db "EDMOND@", TRAINERTYPE_MOVES
	db  8, BELLSPROUT, VINE_WHIP, GROWTH, REFLECT, LEECH_LIFE ; Réaliste (Valentin)
	db  8, RATTATA,    QUICK_ATTACK, BITE, TAIL_WHIP, TACKLE ; Réaliste (Valentin)
	db -1 ; end

	; SAGE (8)
	db "NEAL@", TRAINERTYPE_MOVES
	db 10, BELLSPROUT, VINE_WHIP, LEECH_LIFE, SYNTHESIS, GROWTH ; Réaliste (Valentin)
	db 10, SPINARAK,   POISON_STING, SCARY_FACE, PSYBEAM, STRING_SHOT ; Réaliste (Valentin)
	db -1 ; end

	; SAGE (9)
	db "LI@", TRAINERTYPE_MOVES
	db 11, BELLSPROUT, VINE_WHIP, GROWTH, SYNTHESIS, LEECH_LIFE ; Réaliste (Valentin)
	db 11, BEEDRILL,   FURY_ATTACK, POISON_STING, HARDEN, STRING_SHOT ; Réaliste (Valentin)
	db 11, BUTTERFREE, CONFUSION, TACKLE, HARDEN, STRING_SHOT ; Réaliste (Valentin)
	db 11, ZUBAT,      LEECH_LIFE, SUPERSONIC, FAINT_ATTACK, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; SAGE (10)
	db "GAKU@", TRAINERTYPE_MOVES
	db 51, NOCTOWL,    HYPNOSIS, CONFUSION, TAKE_DOWN, REFLECT ; Réaliste (Valentin)
	db 51, FLAREON,    FIRE_BLAST, BITE, QUICK_ATTACK, TAKE_DOWN ; Réaliste (Valentin)
	db 51, XATU,       PSYCHIC_M, CONFUSE_RAY, FUTURE_SIGHT, NIGHT_SHADE ; Réaliste (Valentin)
	db 52, ESPEON,     PSYCHIC_M, MORNING_SUN, SHADOW_BALL, QUICK_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; SAGE (11)
	db "MASA@", TRAINERTYPE_MOVES
	db 51, NOCTOWL,    HYPNOSIS, CONFUSION, TAKE_DOWN, REFLECT ; Réaliste (Valentin)
	db 51, JOLTEON,    THUNDER, PIN_MISSILE, AGILITY, DOUBLE_KICK ; Réaliste (Valentin)
	db 51, HYPNO,      HYPNOSIS, PSYCHIC_M, NIGHTMARE, HEADBUTT ; Réaliste (Valentin)
	db 52, UMBREON,    FAINT_ATTACK, CONFUSE_RAY, MEAN_LOOK, MOONLIGHT ; Réaliste (Valentin)
	db -1 ; end

	; SAGE (12)
	db "KOJI@", TRAINERTYPE_MOVES
	db 51, NOCTOWL,    HYPNOSIS, CONFUSION, TAKE_DOWN, REFLECT ; Réaliste (Valentin)
	db 51, VAPOREON,   SURF, AURORA_BEAM, ACID_ARMOR, REST ; Réaliste (Valentin)
	db 51, SLOWKING,   PSYCHIC_M, SURF, AMNESIA, HEADBUTT ; Réaliste (Valentin)
	db 52, GENGAR,     HYPNOSIS, NIGHTMARE, SHADOW_BALL, CONFUSE_RAY ; Réaliste (Valentin)
	db -1 ; end

MediumGroup:
	; MEDIUM (1)
	db "MARTHA@", TRAINERTYPE_MOVES
	db 30, HAUNTER,     HYPNOSIS, NIGHT_SHADE, LICK, CONFUSE_RAY ; Réaliste (Valentin)
	db 31, HAUNTER,    MEAN_LOOK, PERISH_SONG, ENDURE, HYPNOSIS ; Réaliste (Valentin)
	db 31, MISDREAVUS, PSYBEAM, CONFUSE_RAY, PSYWAVE, SCREECH ; Réaliste (Valentin)
	db -1 ; end

	; MEDIUM (2)
	db "GRACE@", TRAINERTYPE_MOVES
	db 31, HAUNTER,    HYPNOSIS, NIGHT_SHADE, LICK, CONFUSE_RAY ; Réaliste (Valentin)
	db 32, HAUNTER,    CURSE, NIGHT_SHADE, HYPNOSIS, SPITE ; Réaliste (Valentin)
	db -1 ; end

	; MEDIUM (3)
	db "BETHANY@", TRAINERTYPE_NORMAL
	db 28, HAUNTER
	db -1 ; end

	; MEDIUM (4)
	db "MARGRET@", TRAINERTYPE_NORMAL
	db 28, HAUNTER
	db -1 ; end

	; MEDIUM (5)
	db "ETHEL@", TRAINERTYPE_NORMAL
	db 28, HAUNTER
	db -1 ; end

	; MEDIUM (6)
	db "REBECCA@", TRAINERTYPE_MOVES
	db 60, HYPNO,      HYPNOSIS, CONFUSION, HEADBUTT, DISABLE ; Réaliste (Valentin)
	db 60, GENGAR,     SHADOW_BALL, HYPNOSIS, DREAM_EATER, THUNDERBOLT ; Réaliste (Valentin)
	db 61, MISDREAVUS, SHADOW_BALL, PERISH_SONG, MEAN_LOOK, CONFUSE_RAY ; Réaliste (Valentin)
	db 62, SLOWKING,   SURF, PSYCHIC_M, AMNESIA, FLAMETHROWER ; Réaliste (Valentin)
	db -1 ; end

	; MEDIUM (7)
	db "DORIS@", TRAINERTYPE_MOVES
	db 60, SLOWBRO,    CONFUSION, SURF, DISABLE, HEADBUTT ; Réaliste (Valentin)
	db 60, SLOWKING,   SURF, PSYCHIC_M, AMNESIA, FLAMETHROWER ; Réaliste (Valentin)
	db 61, GENGAR,     SHADOW_BALL, HYPNOSIS, DREAM_EATER, THUNDERBOLT ; Réaliste (Valentin)
	db 62, JYNX,       LOVELY_KISS, ICE_BEAM, PSYCHIC_M, DREAM_EATER ; Réaliste (Valentin)
	db -1 ; end

BoarderGroup:
	; BOARDER (1)
	db "RONALD@", TRAINERTYPE_MOVES
	db 39, DEWGONG,    ICE_BEAM, SURF, TAKE_DOWN, PERISH_SONG ; Réaliste (Valentin)
	db 40, PILOSWINE,  POWDER_SNOW, TAKE_DOWN, MUD_SLAP, ROCK_SLIDE ; Réaliste (Valentin)
	db -1 ; end

	; BOARDER (2)
	db "BRAD@", TRAINERTYPE_MOVES
	db 39, PILOSWINE,  POWDER_SNOW, MUD_SLAP, ROCK_SLIDE, BODY_SLAM ; Réaliste (Valentin)
	db 40, SNEASEL,    FAINT_ATTACK, ICE_PUNCH, QUICK_ATTACK, DIG ; Réaliste (Valentin)
	db -1 ; end

	; BOARDER (3)
	db "DOUGLAS@", TRAINERTYPE_MOVES
	db 39, CLOYSTER,   SPIKES, AURORA_BEAM, PROTECT, SURF ; Réaliste (Valentin)
	db 40, LAPRAS,     ICE_BEAM, SURF, BODY_SLAM, CONFUSE_RAY ; Réaliste (Valentin)
	db -1 ; end

PokefanMGroup:
	; POKEFANM (1)
	db "WILLIAM@", TRAINERTYPE_MOVES
	db 25, PIKACHU,    THUNDERBOLT, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db 26, RAICHU,     THUNDERBOLT, QUICK_ATTACK, THUNDER_WAVE, SLAM ; Réaliste (Valentin)
	db -1 ; end

	; POKEFANM (2)
	db "DEREK@", TRAINERTYPE_MOVES
	db 37, RAICHU,     THUNDERBOLT, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db 38, RAICHU,     THUNDERBOLT, MUD_SLAP, QUICK_ATTACK, THUNDER_WAVE ; Réaliste (Valentin)
	db -1 ; end

	; POKEFANM (3)
	db "ROBERT@", TRAINERTYPE_MOVES
	db 60, QUAGSIRE,   SURF, AMNESIA, SLAM, MUD_SLAP ; Réaliste (Valentin)
	db 60, AZUMARILL,  SURF, DOUBLE_EDGE, RAIN_DANCE, ICE_PUNCH ; Réaliste (Valentin)
	db 61, WIGGLYTUFF, BODY_SLAM, SING, DOUBLESLAP, DEFENSE_CURL ; Réaliste (Valentin)
	db 62, GRANBULL,   BITE, LICK, SCARY_FACE, RAGE ; Réaliste (Valentin)
	db -1 ; end

	; POKEFANM (4)
	db "JOSHUA@", TRAINERTYPE_MOVES
	db 60, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db 60, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db 61, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db 62, RAICHU,     THUNDER, QUICK_ATTACK, THUNDER_WAVE, DOUBLE_TEAM ; Réaliste (Valentin)
	db -1 ; end

	; POKEFANM (5)
	db "CARTER@", TRAINERTYPE_MOVES
	db 60, VENUSAUR,   RAZOR_LEAF, SLEEP_POWDER, LEECH_SEED, GROWTH ; Réaliste (Valentin)
	db 60, CHARIZARD,  FLAMETHROWER, WING_ATTACK, EARTHQUAKE, SLASH ; Réaliste (Valentin)
	db 61, BLASTOISE,  SURF, ICE_BEAM, EARTHQUAKE, RAPID_SPIN ; Réaliste (Valentin)
	db 62, SNORLAX,    BODY_SLAM, EARTHQUAKE, REST, SLEEP_TALK ; Réaliste (Valentin)
	db -1 ; end

	; POKEFANM (6)
	db "TREVOR@", TRAINERTYPE_MOVES
	db 60, GOLDUCK,    SURF, CONFUSION, DISABLE, ICE_PUNCH ; Réaliste (Valentin)
	db 60, AZUMARILL,  SURF, DOUBLE_EDGE, RAIN_DANCE, ICE_PUNCH ; Réaliste (Valentin)
	db 61, CLEFABLE,   DOUBLESLAP, MOONLIGHT, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db 62, SLOWKING,   SURF, PSYCHIC_M, AMNESIA, FLAMETHROWER ; Réaliste (Valentin)
	db -1 ; end

	; POKEFANM (7)
	db "BRANDON@", TRAINERTYPE_MOVES
	db 25, GRANBULL,   BITE, CHARM, SCARY_FACE, LICK ; Réaliste (Valentin)
	db 25, AZUMARILL,     ROLLOUT, DEFENSE_CURL, WATER_GUN, BUBBLEBEAM ; Réaliste (Valentin)
	db -1 ; end

	; POKEFANM (8)
	db "JEREMY@", TRAINERTYPE_ITEM
	db 31, MEOWTH,     BERRY
	db 31, MEOWTH,     BERRY
	db 31, MEOWTH,     BERRY
	db -1 ; end

	; POKEFANM (9)
	db "COLIN@", TRAINERTYPE_ITEM
	db 36, DELIBIRD,   BERRY
	db -1 ; end

	; POKEFANM (10)
	db "DEREK@", TRAINERTYPE_ITEM
	db 21, PIKACHU,    BERRY
	db -1 ; end

	; POKEFANM (11)
	db "DEREK@", TRAINERTYPE_ITEM
	db 40, PIKACHU,    BERRY
	db -1 ; end

	; POKEFANM (12)
	db "ALEX@", TRAINERTYPE_MOVES
	db 60, NIDOKING,   THRASH, DOUBLE_KICK, BLIZZARD, THUNDER ; Réaliste (Valentin)
	db 60, SLOWKING,   SURF, PSYCHIC_M, AMNESIA, FLAMETHROWER ; Réaliste (Valentin)
	db 61, SEAKING,    WATERFALL, HORN_ATTACK, FURY_ATTACK, SUPERSONIC ; Réaliste (Valentin)
	db 62, NIDOQUEEN,  BODY_SLAM, DOUBLE_KICK, THUNDER, BLIZZARD ; Réaliste (Valentin)
	db -1 ; end

	; POKEFANM (13)
	db "REX@", TRAINERTYPE_MOVES
	db 60, DONPHAN,    EARTHQUAKE, RAPID_SPIN, ROLLOUT, DEFENSE_CURL ; Réaliste (Valentin)
	db 60, GRANBULL,   BITE, LICK, SCARY_FACE, RAGE ; Réaliste (Valentin)
	db 61, SNORLAX,    BODY_SLAM, EARTHQUAKE, REST, SLEEP_TALK ; Réaliste (Valentin)
	db 62, MILTANK,    BODY_SLAM, MILK_DRINK, EARTHQUAKE, ROLLOUT ; Réaliste (Valentin)
	db -1 ; end

	; POKEFANM (14)
	db "ALLAN@", TRAINERTYPE_MOVES
	db 60, URSARING,   SLASH, EARTHQUAKE, REST, SNORE ; Réaliste (Valentin)
	db 60, GRANBULL,   BITE, LICK, SCARY_FACE, RAGE ; Réaliste (Valentin)
	db 61, SNORLAX,    BODY_SLAM, EARTHQUAKE, REST, SLEEP_TALK ; Réaliste (Valentin)
	db 62, KANGASKHAN, MEGA_PUNCH, BITE, COMET_PUNCH, ROCK_SMASH ; Réaliste (Valentin)
	db -1 ; end

KimonoGirlGroup:
	; KIMONO_GIRL (1)
	db "NAOKO@", TRAINERTYPE_NORMAL
	db 22, SKIPLOOM
	db 22, VULPIX
	db 20, SKIPLOOM
	db -1 ; end

	; KIMONO_GIRL (2)
	db "NAOKO@", TRAINERTYPE_MOVES
	db 32, FLAREON,    EMBER, BITE, QUICK_ATTACK, CHARM ; Réaliste (Valentin)
	db -1 ; end

	; KIMONO_GIRL (3)
	db "SAYO@", TRAINERTYPE_MOVES
	db 32, ESPEON,     CONFUSION, SWIFT, QUICK_ATTACK, BITE ; Réaliste (Valentin)
	db -1 ; end

	; KIMONO_GIRL (4)
	db "ZUKI@", TRAINERTYPE_MOVES
	db 32, UMBREON,    PURSUIT, CONFUSE_RAY, BITE, CHARM ; Réaliste (Valentin)
	db -1 ; end

	; KIMONO_GIRL (5)
	db "KUNI@", TRAINERTYPE_MOVES
	db 32, VAPOREON,   SURF, BITE, QUICK_ATTACK, SAND_ATTACK ; Réaliste (Valentin)
	db -1 ; end

	; KIMONO_GIRL (6)
	db "MIKI@", TRAINERTYPE_MOVES
	db 32, JOLTEON,    THUNDERSHOCK, DOUBLE_KICK, QUICK_ATTACK, BITE ; Réaliste (Valentin)
	db -1 ; end

TwinsGroup:
	; TWINS (1)
	db "AMY & MAY@", TRAINERTYPE_MOVES
	db 20, SPINARAK,   NIGHT_SHADE, POISON_STING, SCARY_FACE, CONSTRICT ; Réaliste (Valentin)
	db 20, LEDIAN,     COMET_PUNCH, SUPERSONIC, PSYBEAM, LIGHT_SCREEN ; Réaliste (Valentin)
	db -1 ; end

	; TWINS (2)
	db "ANN & ANNE@", TRAINERTYPE_MOVES
	db 30, CLEFABLE,   SWEET_KISS, MINIMIZE, ENCORE, FIRE_PUNCH ; Réaliste (Valentin)
	db 30, WIGGLYTUFF, SING, ROLLOUT, DEFENSE_CURL, REST ; Réaliste (Valentin)
	db 30, TOGETIC,    SWEET_KISS, ENCORE, SWIFT, METRONOME ; Réaliste (Valentin)
	db -1 ; end

	; TWINS (3)
	db "ANN & ANNE@", TRAINERTYPE_MOVES
	db 30, WIGGLYTUFF, SING, ROLLOUT, DEFENSE_CURL, REST ; Réaliste (Valentin)
	db 30, CLEFABLE,   SWEET_KISS, MINIMIZE, ENCORE, FIRE_PUNCH ; Réaliste (Valentin)
	db 30, TOGETIC,    SWEET_KISS, ENCORE, SWIFT, METRONOME ; Réaliste (Valentin)
	db -1 ; end

	; TWINS (4)
	db "AMY & MAY@", TRAINERTYPE_MOVES
	db 20, SPINARAK,   NIGHT_SHADE, POISON_STING, SCARY_FACE, CONSTRICT ; Réaliste (Valentin)
	db 20, LEDIAN,     COMET_PUNCH, SUPERSONIC, PSYBEAM, LIGHT_SCREEN ; Réaliste (Valentin)
	db -1 ; end

	; TWINS (5)
	db "JO & ZOE@", TRAINERTYPE_MOVES
	db 60, VICTREEBEL, RAZOR_LEAF, SLEEP_POWDER, ACID, WRAP ; Réaliste (Valentin)
	db 60, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 61, BELLOSSOM,  PETAL_DANCE, SOLARBEAM, SUNNY_DAY, STUN_SPORE ; Réaliste (Valentin)
	db 62, SUNFLORA,   RAZOR_LEAF, GROWTH, MEGA_DRAIN, PETAL_DANCE ; Réaliste (Valentin)
	db -1 ; end

	; TWINS (6)
	db "JO & ZOE@", TRAINERTYPE_MOVES
	db 60, VILEPLUME,  PETAL_DANCE, SLEEP_POWDER, ACID, MOONLIGHT ; Réaliste (Valentin)
	db 60, VICTREEBEL, RAZOR_LEAF, SLEEP_POWDER, ACID, WRAP ; Réaliste (Valentin)
	db 61, SUNFLORA,   RAZOR_LEAF, GROWTH, MEGA_DRAIN, PETAL_DANCE ; Réaliste (Valentin)
	db 62, BELLOSSOM,  PETAL_DANCE, SOLARBEAM, SUNNY_DAY, STUN_SPORE ; Réaliste (Valentin)
	db -1 ; end

	; TWINS (7)
	db "MEG & PEG@", TRAINERTYPE_NORMAL
	db 35, TEDDIURSA
	db 35, PHANPY
	db -1 ; end

	; TWINS (8)
	db "MEG & PEG@", TRAINERTYPE_NORMAL
	db 35, PHANPY
	db 35, TEDDIURSA
	db -1 ; end

	; TWINS (9)
	db "LEA & PIA@", TRAINERTYPE_MOVES
	db 50, DRAGONAIR,  THUNDER_WAVE, TWISTER, FIRE_BLAST, SLAM ; Réaliste (Valentin)
	db 50, DRAGONAIR,  THUNDER_WAVE, TWISTER, BLIZZARD, SLAM ; Réaliste (Valentin)
	db 51, LAPRAS,     ICE_BEAM, SURF, CONFUSE_RAY, BODY_SLAM ; Réaliste (Valentin)
	db 51, LAPRAS,     ICE_BEAM, SURF, THUNDER, SING ; Réaliste (Valentin)
	db -1 ; end

	; TWINS (10)
	db "LEA & PIA@", TRAINERTYPE_MOVES
	db 42, DRATINI,    THUNDER_WAVE, TWISTER, ICE_BEAM, HEADBUTT
	db 42, DRATINI,    THUNDER_WAVE, TWISTER, FLAMETHROWER, HEADBUTT
	db -1 ; end

PokefanFGroup:
	; POKEFANF (1)
	db "BEVERLY@", TRAINERTYPE_MOVES
	db 25, GRANBULL,   BITE, CHARM, LICK, SCARY_FACE ; Réaliste (Valentin)
	db 26, GRANBULL,   BITE, ROAR, SCARY_FACE, LICK ; Réaliste (Valentin)
	db -1 ; end

	; POKEFANF (2)
	db "RUTH@", TRAINERTYPE_MOVES
	db 37, RAICHU,     THUNDERBOLT, SWEET_KISS, QUICK_ATTACK, DOUBLE_TEAM ; Réaliste (Valentin)
	db 37, TOGETIC,    SWEET_KISS, ENCORE, SWIFT, SAFEGUARD ; Réaliste (Valentin)
	db -1 ; end

	; POKEFANF (3)
	db "BEVERLY@", TRAINERTYPE_ITEM
	db 20, SNUBBULL,   BERRY
	db -1 ; end

	; POKEFANF (4)
	db "BEVERLY@", TRAINERTYPE_ITEM
	db 33, GRANBULL,   BERRY
	db -1 ; end

	; POKEFANF (5)
	db "GEORGIA@", TRAINERTYPE_ITEM
	db 26, SENTRET,    BERRY
	db 26, SENTRET,    BERRY
	db 26, SENTRET,    BERRY
	db 31, FURRET,     BERRY
	db 26, SENTRET,    BERRY
	db -1 ; end

	; POKEFANF (6)
	db "JAIME@", TRAINERTYPE_MOVES
	db 37, PERSIAN,    HYPNOSIS, BITE, FAINT_ATTACK, SHADOW_BALL ; Réaliste (Valentin)
	db 37, UMBREON,    CONFUSE_RAY, PURSUIT, FAINT_ATTACK, CHARM ; Réaliste (Valentin)
	db -1 ; end

RedGroup:
	; RED (1)
	db "RED@", TRAINERTYPE_MOVES
	db 95, ESPEON,     PSYCHIC_M, SHADOW_BALL, MORNING_SUN, BITE ; Réaliste (Valentin)
	db 96, SNORLAX,    BODY_SLAM, EARTHQUAKE, REST, SLEEP_TALK ; Réaliste (Valentin)
	db 97, VENUSAUR,   SOLARBEAM, SUNNY_DAY, SLEEP_POWDER, SYNTHESIS ; Réaliste (Valentin)
	db 97, CHARIZARD,  FLAMETHROWER, EARTHQUAKE, WING_ATTACK, BELLY_DRUM ; Réaliste (Valentin)
	db 97, BLASTOISE,  SURF, ICE_BEAM, EARTHQUAKE, RAPID_SPIN ; Réaliste (Valentin)
	db 100, PIKACHU,    THUNDERBOLT, QUICK_ATTACK, THUNDER_WAVE, IRON_TAIL ; Réaliste (Valentin)
	db -1 ; end

	; RED (2) ; Réaliste : revanche après Red
	db "RED@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

BlueGroup:
	; BLUE (1)
	db "BLUE@", TRAINERTYPE_MOVES
	db 88, PIDGEOT,    WING_ATTACK, QUICK_ATTACK, STEEL_WING, AGILITY ; Réaliste (Valentin)
	db 88, ALAKAZAM,   PSYCHIC_M, RECOVER, FIRE_PUNCH, REFLECT ; Réaliste (Valentin)
	db 89, RHYDON,     EARTHQUAKE, ROCK_SLIDE, THUNDERBOLT, IRON_TAIL ; Réaliste (Valentin)
	db 90, EXEGGUTOR,  PSYCHIC_M, SOLARBEAM, SUNNY_DAY, SLEEP_POWDER ; Réaliste (Valentin)
	db 90, GYARADOS,   HYDRO_PUMP, DRAGONBREATH, THUNDERBOLT, RAIN_DANCE ; Réaliste (Valentin)
	db 92, ARCANINE,   FLAMETHROWER, EXTREMESPEED, CRUNCH, IRON_TAIL ; Réaliste (Valentin)
	db -1 ; end

	; BLUE (2) ; Réaliste : revanche après Red
	db "BLUE@", TRAINERTYPE_NORMAL ; équipe : RealisteFarParties (realiste_parties.asm)
	db -1 ; end

OfficerGroup:
	; OFFICER (1)
	db "KEITH@", TRAINERTYPE_MOVES
	db 26, GROWLITHE,  EMBER, BITE, TAKE_DOWN, ROAR ; Réaliste (Valentin)
	db 26, GROWLITHE,  EMBER, BITE, BODY_SLAM, LEER ; Réaliste (Valentin)
	db -1 ; end

	; OFFICER (2)
	db "DIRK@", TRAINERTYPE_MOVES
	db 25, GROWLITHE,  EMBER, BITE, ROAR, LEER ; Réaliste (Valentin)
	db 25, GROWLITHE,  EMBER, TAKE_DOWN, BITE, SAFEGUARD ; Réaliste (Valentin)
	db -1 ; end

GruntFGroup:
	; GRUNTF (1)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 18, ZUBAT,      BITE, SUPERSONIC, LEECH_LIFE, QUICK_ATTACK ; Réaliste (Valentin)
	db 18, EKANS,      BITE, POISON_STING, WRAP, LEER ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTF (2)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, MURKROW,    DRILL_PECK, NIGHT_SHADE, FAINT_ATTACK, FLY ; Réaliste (Valentin)
	db 47, PERSIAN,    SLASH, FAINT_ATTACK, HYPNOSIS, SHADOW_BALL ; Réaliste (Valentin)
	db 48, VILEPLUME,  SLEEP_POWDER, PETAL_DANCE, SLUDGE_BOMB, MOONLIGHT ; Réaliste (Valentin)
	db 49, ARBOK,      GLARE, SLUDGE_BOMB, CRUNCH, DIG ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTF (3)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, ARBOK,      GLARE, SLUDGE_BOMB, CRUNCH, DIG ; Réaliste (Valentin)
	db 47, MURKROW,    DRILL_PECK, NIGHT_SHADE, FAINT_ATTACK, FLY ; Réaliste (Valentin)
	db 48, VILEPLUME,  SLEEP_POWDER, PETAL_DANCE, SLUDGE_BOMB, MOONLIGHT ; Réaliste (Valentin)
	db 48, BELLOSSOM,  STUN_SPORE, PETAL_DANCE, MOONLIGHT, SYNTHESIS ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTF (4)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 47, ARBOK,      GLARE, SLUDGE_BOMB, CRUNCH, DIG ; Réaliste (Valentin)
	db 47, BELLOSSOM,  STUN_SPORE, PETAL_DANCE, MOONLIGHT, SYNTHESIS ; Réaliste (Valentin)
	db 48, ARBOK,      WRAP, SLUDGE_BOMB, CRUNCH, SCREECH ; Réaliste (Valentin)
	db 48, VILEPLUME,  SLEEP_POWDER, PETAL_DANCE, SLUDGE_BOMB, MOONLIGHT ; Réaliste (Valentin)
	db -1 ; end

	; GRUNTF (5)
	db "GRUNT@", TRAINERTYPE_MOVES
	db 39, ARBOK,      GLARE, SLUDGE_BOMB, CRUNCH, DIG ; Réaliste (Valentin)
	db 40, SNEASEL,    FAINT_ATTACK, ICE_PUNCH, QUICK_ATTACK, SHADOW_BALL ; Réaliste (Valentin)
	db -1 ; end

MysticalmanGroup:
	; MYSTICALMAN (1)
	db "EUSINE@", TRAINERTYPE_MOVES
	db 38, HYPNO,      HYPNOSIS, NIGHTMARE, CONFUSION, THUNDERPUNCH ; Réaliste (Valentin)
	db 38, GENGAR,     HYPNOSIS, DREAM_EATER, SHADOW_BALL, DESTINY_BOND ; Réaliste (Valentin)
	db 39, ELECTRODE,  THUNDER, SWIFT, LIGHT_SCREEN, SELFDESTRUCT ; Réaliste (Valentin)
	db -1 ; end

