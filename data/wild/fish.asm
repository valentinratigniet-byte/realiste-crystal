DEF time_group EQUS "0," ; use the nth TimeFishGroups entry

MACRO fishgroup
; chance, old rod, good rod, super rod
	db \1
	dw \2, \3, \4
ENDM

FishGroups:
; entries correspond to FISHGROUP_* constants
	table_width FISHGROUP_DATA_LENGTH
	fishgroup 50 percent + 1, .Shore_Old,            .Shore_Good,            .Shore_Super
	fishgroup 50 percent + 1, .Ocean_Old,            .Ocean_Good,            .Ocean_Super
	fishgroup 50 percent + 1, .Lake_Old,             .Lake_Good,             .Lake_Super
	fishgroup 50 percent + 1, .Pond_Old,             .Pond_Good,             .Pond_Super
	fishgroup 50 percent + 1, .Dratini_Old,          .Dratini_Good,          .Dratini_Super
	fishgroup 50 percent + 1, .Qwilfish_Swarm_Old,   .Qwilfish_Swarm_Good,   .Qwilfish_Swarm_Super
	fishgroup 50 percent + 1, .Remoraid_Swarm_Old,   .Remoraid_Swarm_Good,   .Remoraid_Swarm_Super
	fishgroup 50 percent + 1, .Gyarados_Old,         .Gyarados_Good,         .Gyarados_Super
	fishgroup 50 percent + 1, .Dratini_2_Old,        .Dratini_2_Good,        .Dratini_2_Super
	fishgroup 50 percent + 1, .WhirlIslands_Old,     .WhirlIslands_Good,     .WhirlIslands_Super
	fishgroup 50 percent + 1, .Qwilfish_Old,         .Qwilfish_Good,         .Qwilfish_Super
	fishgroup 50 percent + 1, .Remoraid_Old,         .Remoraid_Good,         .Remoraid_Super
	fishgroup 50 percent + 1, .Qwilfish_NoSwarm_Old, .Qwilfish_NoSwarm_Good, .Qwilfish_NoSwarm_Super
	fishgroup 50 percent + 1, .RSea_Old, .RSea_Good, .RSea_Super
	fishgroup 50 percent + 1, .RFresh_Old, .RFresh_Good, .RFresh_Super
	fishgroup 50 percent + 1, .RRoute32_Old, .RRoute32_Good, .RRoute32_Super
	fishgroup 50 percent + 1, .RZone3_Old, .RZone3_Good, .RZone3_Super
	fishgroup 50 percent + 1, .RZone4_Old, .RZone4_Good, .RZone4_Super
	fishgroup 50 percent + 1, .RZ5Sea_Old, .RZ5Sea_Good, .RZ5Sea_Super
	fishgroup 50 percent + 1, .RZ5Fresh_Old, .RZ5Fresh_Good, .RZ5Fresh_Super
	fishgroup 50 percent + 1, .RZ9Sea_Old, .RZ9Sea_Good, .RZ9Sea_Super
	fishgroup 50 percent + 1, .RZ9Fresh_Old, .RZ9Fresh_Good, .RZ9Fresh_Super
	fishgroup 50 percent + 1, .RKSea_Old, .RKSea_Good, .RKSea_Super
	fishgroup 50 percent + 1, .RKFresh_Old, .RKFresh_Good, .RKFresh_Super
	fishgroup 50 percent + 1, .RSilver_Old, .RSilver_Good, .RSilver_Super
	assert_table_length NUM_FISHGROUPS

.RZone4_Old: ; Réaliste
	db  70 percent + 1, MAGIKARP, 26
	db  85 percent + 1, GOLDEEN, 26
	db 100 percent,     POLIWAG, 26
.RZone4_Good:
	db  35 percent,     POLIWAG, 30
	db  70 percent,     GOLDEEN, 30
	db  90 percent + 1, PSYDUCK, 30
	db 100 percent,     MAGIKARP, 30
.RZone4_Super:
	db  40 percent,     POLIWHIRL, 45
	db  70 percent,     SEAKING, 45
	db  90 percent + 1, GOLDUCK, 45
	db 100 percent,     GYARADOS, 45

.RKSea_Old: ; Réaliste
	db 70 percent + 1, MAGIKARP, 56
	db 85 percent + 1, TENTACRUEL, 56
	db 100 percent,    KINGLER, 56
.RKSea_Good:
	db 35 percent,     TENTACRUEL, 58
	db 70 percent,     KINGLER, 58
	db 90 percent + 1, CLOYSTER, 58
	db 100 percent,    STARMIE, 58
.RKSea_Super:
	db 40 percent,     TENTACRUEL, 64
	db 70 percent,     LANTURN, 64
	db 90 percent + 1, KINGLER, 64
	db 100 percent,    GYARADOS, 64

.RKFresh_Old: ; Réaliste
	db 70 percent + 1, MAGIKARP, 56
	db 85 percent + 1, SEAKING, 56
	db 100 percent,    POLIWRATH, 56
.RKFresh_Good:
	db 35 percent,     SEAKING, 58
	db 70 percent,     POLIWRATH, 58
	db 90 percent + 1, GOLDUCK, 58
	db 100 percent,    SLOWBRO, 58
.RKFresh_Super:
	db 40 percent,     SEAKING, 64
	db 70 percent,     POLIWRATH, 64
	db 90 percent + 1, GYARADOS, 64
	db 100 percent,    SLOWKING, 64

.RSilver_Old: ; Réaliste
	db 70 percent + 1, MAGIKARP, 86
	db 85 percent + 1, SEAKING, 86
	db 100 percent,    POLIWRATH, 86
.RSilver_Good:
	db 35 percent,     SEAKING, 88
	db 70 percent,     POLIWRATH, 88
	db 90 percent + 1, GOLDUCK, 88
	db 100 percent,    GYARADOS, 88
.RSilver_Super:
	db 40 percent,     GYARADOS, 90
	db 70 percent,     POLIWRATH, 90
	db 90 percent + 1, SEAKING, 90
	db 100 percent,    GOLDUCK, 90

.RZ9Sea_Old: ; Réaliste (zone 9)
	db 70 percent + 1, MAGIKARP, 52
	db 85 percent + 1, TENTACRUEL, 52
	db 100 percent,    KINGLER, 52
.RZ9Sea_Good:
	db 35 percent,     TENTACRUEL, 54
	db 70 percent,     LANTURN, 54
	db 90 percent + 1, CLOYSTER, 54
	db 100 percent,    CORSOLA, 54
.RZ9Sea_Super:
	db 40 percent,     TENTACRUEL, 60
	db 70 percent,     LANTURN, 60
	db 90 percent + 1, KINGLER, 60
	db 100 percent,    GYARADOS, 60

.RZ9Fresh_Old: ; Réaliste (zone 9)
	db 70 percent + 1, MAGIKARP, 52
	db 85 percent + 1, SEAKING, 52
	db 100 percent,    POLIWHIRL, 52
.RZ9Fresh_Good:
	db 35 percent,     SEAKING, 54
	db 70 percent,     POLIWHIRL, 54
	db 90 percent + 1, SLOWBRO, 54
	db 100 percent,    GOLDUCK, 54
.RZ9Fresh_Super:
	db 40 percent,     SEAKING, 60
	db 70 percent,     POLIWRATH, 60
	db 90 percent + 1, GYARADOS, 60
	db 100 percent,    SLOWKING, 60

.RZ5Sea_Old: ; Réaliste (zones 5-7)
	db  70 percent + 1, TENTACOOL, 33
	db  85 percent + 1, KRABBY, 33
	db 100 percent,     SHELLDER, 33
.RZ5Sea_Good:
	db  35 percent,     TENTACOOL, 35
	db  70 percent,     CHINCHOU, 35
	db  90 percent + 1, SHELLDER, 35
	db 100 percent,     CORSOLA, 35
.RZ5Sea_Super:
	db  40 percent,     TENTACRUEL, 41
	db  70 percent,     LANTURN, 41
	db  90 percent + 1, KINGLER, 41
	db 100 percent,     MANTINE, 41

.RZ5Fresh_Old: ; Réaliste (zones 5-7)
	db  70 percent + 1, POLIWAG, 33
	db  85 percent + 1, GOLDEEN, 33
	db 100 percent,     MAGIKARP, 33
.RZ5Fresh_Good:
	db  35 percent,     POLIWHIRL, 35
	db  70 percent,     GOLDEEN, 35
	db  90 percent + 1, WOOPER, 35
	db 100 percent,     REMORAID, 35
.RZ5Fresh_Super:
	db  40 percent,     SEAKING, 41
	db  70 percent,     POLIWHIRL, 41
	db  90 percent + 1, QUAGSIRE, 41
	db 100 percent,     OCTILLERY, 41

.RSea_Old: ; Réaliste
	db  70 percent + 1, MAGIKARP, 12
	db  85 percent + 1, TENTACOOL, 12
	db 100 percent,     KRABBY, 12
.RSea_Good:
	db  35 percent,     TENTACOOL, 30
	db  70 percent,     KRABBY, 30
	db  90 percent + 1, HORSEA, 30
	db 100 percent,     MAGIKARP, 30
.RSea_Super:
	db  40 percent,     TENTACRUEL, 45
	db  70 percent,     KINGLER, 45
	db  90 percent + 1, SEADRA, 45
	db 100 percent,     LANTURN, 45

.RFresh_Old: ; Réaliste
	db  70 percent + 1, MAGIKARP, 12
	db  85 percent + 1, POLIWAG, 12
	db 100 percent,     GOLDEEN, 12
.RFresh_Good:
	db  35 percent,     POLIWAG, 30
	db  70 percent,     GOLDEEN, 30
	db  90 percent + 1, WOOPER, 30
	db 100 percent,     MAGIKARP, 30
.RFresh_Super:
	db  40 percent,     POLIWHIRL, 45
	db  70 percent,     SEAKING, 45
	db  90 percent + 1, QUAGSIRE, 45
	db 100 percent,     GYARADOS, 45

.RRoute32_Old: ; Réaliste
	db  70 percent + 1, MAGIKARP, 12
	db  85 percent + 1, QWILFISH, 12
	db 100 percent,     TENTACOOL, 12
.RRoute32_Good:
	db  35 percent,     QWILFISH, 30
	db  70 percent,     TENTACOOL, 30
	db  90 percent + 1, POLIWAG, 30
	db 100 percent,     MAGIKARP, 30
.RRoute32_Super:
	db  40 percent,     QWILFISH, 45
	db  70 percent,     TENTACRUEL, 45
	db  90 percent + 1, POLIWHIRL, 45
	db 100 percent,     GYARADOS, 45

.RZone3_Old: ; Réaliste
	db  70 percent + 1, MAGIKARP, 18
	db  85 percent + 1, PSYDUCK, 18
	db 100 percent,     MARILL, 18
.RZone3_Good:
	db  35 percent,     PSYDUCK, 30
	db  70 percent,     MARILL, 30
	db  90 percent + 1, GOLDEEN, 30
	db 100 percent,     MAGIKARP, 30
.RZone3_Super:
	db  40 percent,     GOLDUCK, 45
	db  70 percent,     AZUMARILL, 45
	db  90 percent + 1, SEAKING, 45
	db 100 percent,     GYARADOS, 45

.Shore_Old:
	db  70 percent + 1, MAGIKARP,   10
	db  85 percent + 1, MAGIKARP,   10
	db 100 percent,     KRABBY,     10
.Shore_Good:
	db  35 percent,     MAGIKARP,   20
	db  70 percent,     KRABBY,     20
	db  90 percent + 1, KRABBY,     20
	db 100 percent,     time_group 0
.Shore_Super:
	db  40 percent,     KRABBY,     40
	db  70 percent,     time_group 1
	db  90 percent + 1, KRABBY,     40
	db 100 percent,     KINGLER,    40

.Ocean_Old:
	db  70 percent + 1, MAGIKARP,   10
	db  85 percent + 1, MAGIKARP,   10
	db 100 percent,     TENTACOOL,  10
.Ocean_Good:
	db  35 percent,     MAGIKARP,   20
	db  70 percent,     TENTACOOL,  20
	db  90 percent + 1, CHINCHOU,   20
	db 100 percent,     time_group 2
.Ocean_Super:
	db  40 percent,     CHINCHOU,   40
	db  70 percent,     time_group 3
	db  90 percent + 1, TENTACRUEL, 40
	db 100 percent,     LANTURN,    40

.Lake_Old:
	db  70 percent + 1, MAGIKARP,   10
	db  85 percent + 1, MAGIKARP,   10
	db 100 percent,     GOLDEEN,    10
.Lake_Good:
	db  35 percent,     MAGIKARP,   20
	db  70 percent,     GOLDEEN,    20
	db  90 percent + 1, GOLDEEN,    20
	db 100 percent,     time_group 4
.Lake_Super:
	db  40 percent,     GOLDEEN,    40
	db  70 percent,     time_group 5
	db  90 percent + 1, MAGIKARP,   40
	db 100 percent,     SEAKING,    40

.Pond_Old:
	db  70 percent + 1, MAGIKARP,   10
	db  85 percent + 1, MAGIKARP,   10
	db 100 percent,     POLIWAG,    10
.Pond_Good:
	db  35 percent,     MAGIKARP,   20
	db  70 percent,     POLIWAG,    20
	db  90 percent + 1, POLIWAG,    20
	db 100 percent,     time_group 6
.Pond_Super:
	db  40 percent,     POLIWAG,    40
	db  70 percent,     time_group 7
	db  90 percent + 1, MAGIKARP,   40
	db 100 percent,     POLIWAG,    40

.Dratini_Old: ; Réaliste (zone 8)
	db 70 percent + 1, MAGIKARP, 32
	db 85 percent + 1, MAGIKARP, 32
	db 100 percent,    DRATINI, 32
.Dratini_Good:
	db 35 percent,     DRATINI, 34
	db 70 percent,     HORSEA, 34
	db 90 percent + 1, MAGIKARP, 34
	db 100 percent,    DRATINI, 34
.Dratini_Super:
	db 40 percent,     DRAGONAIR, 40
	db 70 percent,     SEADRA, 40
	db 90 percent + 1, GYARADOS, 40
	db 100 percent,    DRAGONAIR, 40

.Qwilfish_Swarm_Old:
	db  70 percent + 1, MAGIKARP,   5
	db  85 percent + 1, MAGIKARP,   5
	db 100 percent,     QWILFISH,   5
.Qwilfish_Swarm_Good:
	db  35 percent,     MAGIKARP,   20
	db  70 percent,     QWILFISH,   20
	db  90 percent + 1, QWILFISH,   20
	db 100 percent,     time_group 10
.Qwilfish_Swarm_Super:
	db  40 percent,     QWILFISH,   40
	db  70 percent,     time_group 11
	db  90 percent + 1, QWILFISH,   40
	db 100 percent,     QWILFISH,   40

.Remoraid_Swarm_Old:
	db  70 percent + 1, MAGIKARP,   10
	db  85 percent + 1, MAGIKARP,   10
	db 100 percent,     REMORAID,   10
.Remoraid_Swarm_Good:
	db  35 percent,     MAGIKARP,   20
	db  70 percent,     REMORAID,   20
	db  90 percent + 1, REMORAID,   20
	db 100 percent,     time_group 12
.Remoraid_Swarm_Super:
	db  40 percent,     REMORAID,   40
	db  70 percent,     time_group 13
	db  90 percent + 1, REMORAID,   40
	db 100 percent,     REMORAID,   40

.Gyarados_Old: ; Réaliste : 33 / 35 / 41
	db  70 percent + 1, MAGIKARP,   33
	db  85 percent + 1, MAGIKARP,   33
	db 100 percent,     MAGIKARP,   33
.Gyarados_Good:
	db  35 percent,     MAGIKARP,   35
	db  70 percent,     MAGIKARP,   35
	db  90 percent + 1, MAGIKARP,   35
	db 100 percent,     time_group 14
.Gyarados_Super:
	db  40 percent,     MAGIKARP,   41
	db  70 percent,     time_group 15
	db  90 percent + 1, MAGIKARP,   41
	db 100 percent,     MAGIKARP,   41

.Dratini_2_Old: ; Réaliste (zone 8)
	db 70 percent + 1, MAGIKARP, 32
	db 85 percent + 1, MAGIKARP, 32
	db 100 percent,    DRATINI, 32
.Dratini_2_Good:
	db 35 percent,     DRATINI, 34
	db 70 percent,     HORSEA, 34
	db 90 percent + 1, MAGIKARP, 34
	db 100 percent,    DRATINI, 34
.Dratini_2_Super:
	db 40 percent,     DRAGONAIR, 40
	db 70 percent,     SEADRA, 40
	db 90 percent + 1, GYARADOS, 40
	db 100 percent,    DRAGONAIR, 40

.WhirlIslands_Old: ; Réaliste (zone 8)
	db 70 percent + 1, TENTACOOL, 32
	db 85 percent + 1, KRABBY, 32
	db 100 percent,    KRABBY, 32
.WhirlIslands_Good:
	db 35 percent,     TENTACOOL, 34
	db 70 percent,     HORSEA, 34
	db 90 percent + 1, KRABBY, 34
	db 100 percent,    SHELLDER, 34
.WhirlIslands_Super:
	db 40 percent,     TENTACRUEL, 40
	db 70 percent,     SEADRA, 40
	db 90 percent + 1, KINGLER, 40
	db 100 percent,    CORSOLA, 40

.Qwilfish_NoSwarm_Old:
.Qwilfish_Old:
	db  70 percent + 1, MAGIKARP,   10
	db  85 percent + 1, MAGIKARP,   10
	db 100 percent,     TENTACOOL,  10
.Qwilfish_NoSwarm_Good:
.Qwilfish_Good:
	db  35 percent,     MAGIKARP,   20
	db  70 percent,     TENTACOOL,  20
	db  90 percent + 1, TENTACOOL,  20
	db 100 percent,     time_group 20
.Qwilfish_NoSwarm_Super:
.Qwilfish_Super:
	db  40 percent,     TENTACOOL,  40
	db  70 percent,     time_group 21
	db  90 percent + 1, MAGIKARP,   40
	db 100 percent,     QWILFISH,   40

.Remoraid_Old:
	db  70 percent + 1, MAGIKARP,   10
	db  85 percent + 1, MAGIKARP,   10
	db 100 percent,     POLIWAG,    10
.Remoraid_Good:
	db  35 percent,     MAGIKARP,   20
	db  70 percent,     POLIWAG,    20
	db  90 percent + 1, POLIWAG,    20
	db 100 percent,     time_group 6
.Remoraid_Super:
	db  40 percent,     POLIWAG,    40
	db  70 percent,     time_group 7
	db  90 percent + 1, MAGIKARP,   40
	db 100 percent,     REMORAID,   40

TimeFishGroups:
	;  day              nite
	db CORSOLA,    20,  STARYU,     20 ; 0
	db CORSOLA,    40,  STARYU,     40 ; 1
	db SHELLDER,   20,  SHELLDER,   20 ; 2
	db SHELLDER,   40,  SHELLDER,   40 ; 3
	db GOLDEEN,    20,  GOLDEEN,    20 ; 4
	db GOLDEEN,    40,  GOLDEEN,    40 ; 5
	db POLIWAG,    20,  POLIWAG,    20 ; 6
	db POLIWAG,    40,  POLIWAG,    40 ; 7
	db DRATINI,    20,  DRATINI,    20 ; 8
	db DRATINI,    40,  DRATINI,    40 ; 9
	db QWILFISH,   20,  QWILFISH,   20 ; 10
	db QWILFISH,   40,  QWILFISH,   40 ; 11
	db REMORAID,   20,  REMORAID,   20 ; 12
	db REMORAID,   40,  REMORAID,   40 ; 13
	db GYARADOS,   35,  GYARADOS,   35 ; 14 (Réaliste)
	db GYARADOS,   41,  GYARADOS,   41 ; 15 (Réaliste)
	db DRATINI,    10,  DRATINI,    10 ; 16
	db DRATINI,    10,  DRATINI,    10 ; 17
	db HORSEA,     20,  HORSEA,     20 ; 18
	db HORSEA,     40,  HORSEA,     40 ; 19
	db TENTACOOL,  20,  TENTACOOL,  20 ; 20
	db TENTACOOL,  40,  TENTACOOL,  40 ; 21
