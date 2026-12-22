TreeMons:
; entries correspond to TREEMON_SET_* constants
	table_width 2
	dw TreeMonSet_None
	dw TreeMonSet_Canyon
	dw TreeMonSet_Town
	dw TreeMonSet_Route
	dw TreeMonSet_Kanto
	dw TreeMonSet_Lake
	dw TreeMonSet_Forest
	dw TreeMonSet_Rock
	dw TreeMonSet_RRoute
	dw TreeMonSet_RKanto
	dw TreeMonSet_RTown
	dw TreeMonSet_RCanyon
	dw TreeMonSet_RForest
	dw TreeMonSet_RRock
	dw TreeMonSet_RRoute4
	dw TreeMonSet_RZone5
	dw TreeMonSet_RRock5
	dw TreeMonSet_RZone8
	dw TreeMonSet_RZone9
	assert_table_length NUM_TREEMON_SETS
	dw TreeMonSet_None ; unused

; Two tables each (common, rare).
; Structure:
;	db  %, species, level

TreeMonSet_None:
; no encounter data

TreeMonSet_Canyon:
; common
	db 50, SPEAROW,    10
	db 15, SPEAROW,    10
	db 15, SPEAROW,    10
	db 10, AIPOM,      10
	db  5, AIPOM,      10
	db  5, AIPOM,      10
	db -1
; rare
	db 50, SPEAROW,    10
	db 15, HERACROSS,  10
	db 15, HERACROSS,  10
	db 10, AIPOM,      10
	db  5, AIPOM,      10
	db  5, AIPOM,      10
	db -1

TreeMonSet_Town:
; common
	db 50, SPEAROW,    10
	db 15, EKANS,      10
	db 15, SPEAROW,    10
	db 10, AIPOM,      10
	db  5, AIPOM,      10
	db  5, AIPOM,      10
	db -1
; rare
	db 50, SPEAROW,    10
	db 15, HERACROSS,  10
	db 15, HERACROSS,  10
	db 10, AIPOM,      10
	db  5, AIPOM,      10
	db  5, AIPOM,      10
	db -1

TreeMonSet_Route:
; common
	db 50, HOOTHOOT,   10
	db 15, SPINARAK,   10
	db 15, LEDYBA,     10
	db 10, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db -1
; rare
	db 50, HOOTHOOT,   10
	db 15, PINECO,     10
	db 15, PINECO,     10
	db 10, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db -1

TreeMonSet_Kanto:
; common
	db 50, HOOTHOOT,   10
	db 15, EKANS,      10
	db 15, HOOTHOOT,   10
	db 10, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db -1
; rare
	db 50, HOOTHOOT,   10
	db 15, PINECO,     10
	db 15, PINECO,     10
	db 10, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db -1

TreeMonSet_Lake:
; common
	db 50, HOOTHOOT,   10
	db 15, VENONAT,    10
	db 15, HOOTHOOT,   10
	db 10, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db -1
; rare
	db 50, HOOTHOOT,   10
	db 15, PINECO,     10
	db 15, PINECO,     10
	db 10, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db -1

TreeMonSet_Forest:
; common
	db 50, HOOTHOOT,   10
	db 15, PINECO,     10
	db 15, PINECO,     10
	db 10, NOCTOWL,    10
	db  5, BUTTERFREE, 10
	db  5, BEEDRILL,   10
	db -1
; rare
	db 50, HOOTHOOT,   10
	db 15, CATERPIE,   10
	db 15, WEEDLE,     10
	db 10, HOOTHOOT,   10
	db  5, METAPOD,    10
	db  5, KAKUNA,     10
	db -1

TreeMonSet_Rock:
	db 90, KRABBY,     15
	db 10, SHUCKLE,    15
	db -1

TreeMonSet_RRoute: ; Réaliste
; common
	db 50, HOOTHOOT, 20
	db 15, SPINARAK, 20
	db 15, LEDYBA, 20
	db 20, EXEGGCUTE, 20
	db -1
; rare
	db 50, HOOTHOOT, 20
	db 30, PINECO, 20
	db 20, EXEGGCUTE, 20
	db -1

TreeMonSet_RKanto: ; Réaliste
; common
	db 65, HOOTHOOT, 20
	db 15, EKANS, 20
	db 20, EXEGGCUTE, 20
	db -1
; rare
	db 50, HOOTHOOT, 20
	db 30, PINECO, 20
	db 20, EXEGGCUTE, 20
	db -1

TreeMonSet_RTown: ; Réaliste
; common
	db 50, SPEAROW, 20
	db 15, EKANS, 20
	db 35, AIPOM, 20
	db -1
; rare
	db 50, SPEAROW, 20
	db 30, HERACROSS, 20
	db 20, AIPOM, 20
	db -1

TreeMonSet_RCanyon: ; Réaliste
; common
	db 50, SPEAROW, 20
	db 50, AIPOM, 20
	db -1
; rare
	db 50, SPEAROW, 20
	db 30, HERACROSS, 20
	db 20, AIPOM, 20
	db -1

TreeMonSet_RForest: ; Réaliste
; common
	db 50, HOOTHOOT, 20
	db 15, CATERPIE, 20
	db 15, WEEDLE, 20
	db 20, VENONAT, 20
	db -1
; rare
	db 50, HOOTHOOT, 20
	db 30, PINECO, 20
	db 20, SCYTHER, 20
	db -1

TreeMonSet_RRock: ; Réaliste
	db 60, GEODUDE, 25
	db 30, KRABBY, 25
	db 10, SHUCKLE, 25
	db -1

TreeMonSet_RRoute4: ; Réaliste (zone 4)
; common
	db 50, NOCTOWL, 27
	db 15, ARIADOS, 27
	db 15, LEDIAN, 27
	db 20, EXEGGCUTE, 27
	db -1
; rare
	db 50, NOCTOWL, 27
	db 30, PINECO, 27
	db 20, EXEGGCUTE, 27
	db -1

TreeMonSet_RZone5: ; Réaliste (zones 5-7)
; common
	db 30, PIDGEOTTO, 33
	db 25, RATICATE, 33
	db 25, NOCTOWL, 33
	db 20, VENOMOTH, 33
	db -1
; rare
	db 40, KAKUNA, 33
	db 40, PINECO, 33
	db 20, HERACROSS, 33
	db -1

TreeMonSet_RRock5: ; Réaliste (zones 5-7)
	db 50, GRAVELER, 35
	db 25, SHELLDER, 35
	db 15, KRABBY, 35
	db 10, SHUCKLE, 35
	db -1

TreeMonSet_RZone8: ; Réaliste (zone 8, Route 45)
; common
	db 30, FEAROW, 32
	db 25, AIPOM, 32
	db 25, NOCTOWL, 32
	db 20, FORRETRESS, 32
	db -1
; rare
	db 40, HERACROSS, 32
	db 40, PINECO, 32
	db 20, AIPOM, 32
	db -1

TreeMonSet_RZone9: ; Réaliste (zone 9, Routes 26 et 27)
; common
	db 30, NOCTOWL, 52
	db 25, FEAROW, 52
	db 25, EXEGGUTOR, 52
	db 20, FORRETRESS, 52
	db -1
; rare
	db 40, HERACROSS, 52
	db 40, FORRETRESS, 52
	db 20, EXEGGUTOR, 52
	db -1
