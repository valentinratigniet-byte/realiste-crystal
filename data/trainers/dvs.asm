TrainerClassDVs:
; entries correspond to trainer classes (see constants/trainer_constants.asm)
	table_width 2
	;  atk,def,spd,spc
	dn  0,  0,  0,  0 ; FALKNER (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; WHITNEY (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; BUGSY (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; MORTY (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; PRYCE (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; JASMINE (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; CHUCK (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; CLAIR (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; RIVAL1 (Réaliste : DV aléatoires, 23/12)
	dn  9,  8,  8,  8 ; POKEMON_PROF
	dn  0,  0,  0,  0 ; WILL (Réaliste : DV aléatoires, 23/12)
	dn 13, 12, 13, 13 ; CAL
	dn  0,  0,  0,  0 ; BRUNO (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; KAREN (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; KOGA (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; CHAMPION (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; BROCK (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; MISTY (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; LT_SURGE (Réaliste : DV aléatoires, 23/12)
	dn  9,  8,  8,  8 ; SCIENTIST
	dn  0,  0,  0,  0 ; ERIKA (Réaliste : DV aléatoires, 23/12)
	dn  9,  8,  8,  8 ; YOUNGSTER
	dn  9,  8,  8,  8 ; SCHOOLBOY
	dn  9,  8,  8,  8 ; BIRD_KEEPER
	dn  5,  8,  8,  8 ; LASS
	dn  0,  0,  0,  0 ; JANINE (Réaliste : DV aléatoires, 23/12)
	dn 13,  8, 12,  8 ; COOLTRAINERM
	dn  7, 12, 12,  8 ; COOLTRAINERF
	dn  6,  9, 12,  8 ; BEAUTY
	dn  9,  8,  8,  8 ; POKEMANIAC
	dn 13,  8, 10,  8 ; GRUNTM
	dn  9,  8,  8,  8 ; GENTLEMAN
	dn  9,  8,  8,  8 ; SKIER
	dn  6,  8,  8,  8 ; TEACHER
	dn  0,  0,  0,  0 ; SABRINA (Réaliste : DV aléatoires, 23/12)
	dn  9,  8,  8,  8 ; BUG_CATCHER
	dn  9,  8,  8,  8 ; FISHER
	dn  9,  8,  8,  8 ; SWIMMERM
	dn  7,  8,  8,  8 ; SWIMMERF
	dn  9,  8,  8,  8 ; SAILOR
	dn  9,  8,  8,  8 ; SUPER_NERD
; BUG: RIVAL2 has lower DVs than RIVAL1 (see docs/bugs_and_glitches.md)
	dn  0,  0,  0,  0 ; RIVAL2 (Réaliste : DV aléatoires, 23/12)
	dn  9,  8,  8,  8 ; GUITARIST
	dn 10,  8,  8,  8 ; HIKER
	dn  9,  8,  8,  8 ; BIKER
	dn  0,  0,  0,  0 ; BLAINE (Réaliste : DV aléatoires, 23/12)
	dn  9,  8,  8,  8 ; BURGLAR
	dn  9,  8,  8,  8 ; FIREBREATHER
	dn  9,  8,  8,  8 ; JUGGLER
	dn  9,  8,  8,  8 ; BLACKBELT_T
	dn 13,  8, 10,  8 ; EXECUTIVEM
	dn  9,  8,  8,  8 ; PSYCHIC_T
	dn  6, 10, 10,  8 ; PICNICKER
	dn  9,  8,  8,  8 ; CAMPER
	dn  7, 14, 10,  8 ; EXECUTIVEF
	dn  9,  8,  8,  8 ; SAGE
	dn  7,  8,  8,  8 ; MEDIUM
	dn  9,  8,  8,  8 ; BOARDER
	dn  9,  8,  8,  8 ; POKEFANM
	dn  6,  8,  8, 10 ; KIMONO_GIRL
	dn  6,  8, 10,  8 ; TWINS
	dn  6, 13,  8,  8 ; POKEFANF
	dn  0,  0,  0,  0 ; RED (Réaliste : DV aléatoires, 23/12)
	dn  0,  0,  0,  0 ; BLUE (Réaliste : DV aléatoires, 23/12)
	dn  9,  8,  8,  8 ; OFFICER
	dn  7, 14, 10,  8 ; GRUNTF
	dn  9,  8,  8,  8 ; MYSTICALMAN
	assert_table_length NUM_TRAINER_CLASSES
