; Réaliste Crystal : choix de l'équipe (A/B/C, revanches après Red), hors de la banque des équipes d'origine.
; Appelée par farcall depuis ReadTrainerParty (hl d'entrée inutilisé).

RealisteTrainerVariant:
; Réaliste Crystal : équipes A/B/C des zones 5 à 7.
; Entrée : hl = groupe de la classe.
; Aucun des badges Minéral/Tempête/Glacier : équipe A, carry nul, b = ID, hl inchangé.
; 1 badge : équipe B, 2 : équipe C, copiée depuis RealisteParties dans sRealisteParty :
; carry mis, SRAM ouverte (refermée dans ReadTrainerParty.done), hl = sRealisteParty.
	push hl
	ld a, [wOtherTrainerID]
	ld b, a
	ld a, [wOtherTrainerClass]
	ld c, a
; Réaliste : revanches après Red, rangées entières dans la banque RealisteParties (table RealisteFarParties)
	ld hl, RealisteFarParties
.far
	push hl
	ld a, BANK(RealisteFarParties)
	call GetFarWord ; l = classe, h = ID
	ld a, l
	cp -1
	jr z, .no_far
	cp c
	jr nz, .far_next
	ld a, h
	cp b
	jr nz, .far_next
	pop hl
	inc hl
	inc hl
	ld a, BANK(RealisteFarParties)
	call GetFarWord ; hl = équipe
	jr .copy
.far_next
	pop hl
	ld de, 4
	add hl, de
	jr .far
.no_far
	pop hl
	ld hl, RealisteVariants
.loop
	ld a, [hli]
	cp -1
	jr z, .done
	ld e, a
	and $7f ; bit 7 = REALISTE_TOTAL_BADGES (Route 27)
	cp c
	jr nz, .skip5
	ld a, [hli]
	cp b
	jr nz, .skip4
	bit 7, e
	jr nz, .total
	ld a, [wJohtoBadges]
	and (1 << (ENGINE_MINERALBADGE - ENGINE_ZEPHYRBADGE)) | (1 << (ENGINE_STORMBADGE - ENGINE_ZEPHYRBADGE)) | (1 << (ENGINE_GLACIERBADGE - ENGINE_ZEPHYRBADGE))
	ld d, 0
.count
	and a
	jr z, .counted
	ld e, a
	dec a
	and e
	inc d
	jr .count
.counted
	ld a, d
	and a
	jr z, .done
	cp 3 ; Réaliste : les 3 badges = équipe C aussi
	jr c, .bc
	ld a, 2
.bc
	dec a
.chosen
	add a
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
.copy
	ld a, BANK(sRealisteParty)
	call OpenSRAM
	ld de, sRealisteParty
	ld bc, sRealistePartyEnd - sRealisteParty
	ld a, BANK(RealisteParties)
	call FarCopyBytes
	pop hl
	ld hl, sRealisteParty
	scf
	ret
.total
; Réaliste, Route 27 (accessible dès le 4e badge) : 6 badges de Johto ou moins = équipe A, 7 = B, 8 = C
	ld a, [wJohtoBadges]
	ld d, 0
.count_all
	and a
	jr z, .counted_all
	ld e, a
	dec a
	and e
	inc d
	jr .count_all
.counted_all
	ld a, d
	sub 7
	jr c, .done
	jr .chosen ; 0 = B, 1 = C
.skip5
	inc hl
.skip4
	inc hl
	inc hl
	inc hl
	inc hl
	jr .loop
.done
	pop hl
	and a
	ret

INCLUDE "data/trainers/realiste_variants.asm"

RealisteGiveHeldItem::
; Réaliste Crystal : objet tenu du dernier Pokémon ajouté à l'équipe adverse (équipes sans objet : TrainerType1/2).
; Objet de l'espèce (RealisteHeldItems) ; sauf objet fétiche, remplacé selon les attaques :
; Repos -> Baie Menthe, sinon Reflet/Lilliput -> Poudre Claire, sinon attaque à critiques élevés -> Lentilscope.
	ld a, [wOTPartyCount]
	dec a
	ld hl, wOTPartyMon1Species
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld d, h
	ld e, l
	ld hl, MON_ITEM ; écrasé : en combat de dresseur, TryAddMonToParty y met wEnemyMonItem (reste du combat précédent)
	add hl, de
	push hl
; Albert et Hector avant le 2e badge : seulement des Restes, sur le 6e Pokémon (Valentin, 23/12)
	ld a, [wOtherTrainerClass]
	cp FALKNER
	jr z, .early_leader
	cp BUGSY
	jr nz, .not_early
.early_leader
	push de
	ld hl, wJohtoBadges
	ld b, 1
	call CountSetBits
	pop de
	cp 2
	jr nc, .not_early
	ld c, NO_ITEM
	ld a, [wOTPartyCount]
	cp PARTY_LENGTH
	jp nz, .done
	ld c, LEFTOVERS
	jp .done
.not_early
; avant le 4e badge de Johto, seuls les boss (champions, rival…) ont des objets (Valentin, 23/12)
	push de
	ld hl, wJohtoBadges
	ld b, 1
	call CountSetBits
	cp 4
	jr nc, .with_items
	ld a, [wOtherTrainerClass]
	ld hl, RealisteItemBosses
	ld de, 1
	call IsInArray
	jr c, .with_items
	pop de
	ld c, NO_ITEM
	jr .done
.with_items
	pop de
	ld a, [de]
	dec a
	ld c, a
	ld b, 0
	ld hl, RealisteHeldItems
	add hl, bc
	ld c, [hl] ; objet proposé
	ld a, [de]
	cp CHANSEY ; Leveinard : Restes, toujours
	jr z, .done
	ld hl, RealisteSignatureItems
.sig
	ld a, [hli]
	cp -1
	jr z, .moves
	cp c
	jr z, .done
	jr .sig
.moves
	ld hl, MON_MOVES
	add hl, de
	ld d, 0 ; rang : 3 Repos, 2 esquive, 1 critique
	ld b, NUM_MOVES
.move
	ld a, [hli]
	and a
	jr z, .done
	ld e, a
	cp REST
	jr nz, .not_rest
	ld c, MINT_BERRY
	ld d, 3
	jr .next
.not_rest
	ld a, d
	cp 2
	jr nc, .next
	ld a, e
	cp DOUBLE_TEAM
	jr z, .evasion
	cp MINIMIZE
	jr z, .evasion
	ld a, d
	and a
	jr nz, .next
	push hl
	ld hl, RealisteCritMoves
.crit
	ld a, [hli]
	cp -1
	jr z, .crit_done
	cp e
	jr nz, .crit
	ld c, SCOPE_LENS
	ld d, 1
.crit_done
	pop hl
	jr .next
.evasion
	ld c, BRIGHTPOWDER
	ld d, 2
.next
	dec b
	jr nz, .move
.done
	pop hl
	ld [hl], c
	ret

RealisteItemBosses: ; champions, Conseil 4, rival, Blue et Red
	db FALKNER, WHITNEY, BUGSY, MORTY, PRYCE, JASMINE, CHUCK, CLAIR
	db BROCK, MISTY, LT_SURGE, ERIKA, JANINE, SABRINA, BLAINE, BLUE
	db WILL, KOGA, BRUNO, KAREN, CHAMPION, RIVAL1, RIVAL2, RED
	db -1

RealisteSignatureItems:
	db LIGHT_BALL, THICK_CLUB, STICK, METAL_POWDER, -1

RealisteCritMoves:
	db SLASH, KARATE_CHOP, RAZOR_LEAF, CRABHAMMER, CROSS_CHOP, AEROBLAST, -1

INCLUDE "data/trainers/realiste_held_items.asm"

RealisteOwnsFamily::
; Réaliste Crystal (Nuzlocke, clause des doublons) : carry si le joueur a déjà, vivant, un Pokémon de la même famille
; que wTempEnemyMonSpecies, dans l'équipe (PV > 0) ou au PC (un Pokémon K.O. ne peut pas y être déposé).
	ld a, [wTempEnemyMonSpecies]
	call .root
	ld d, a
	ld a, [wPartyCount]
	and a
	jr z, .boxes
	ld e, a
	ld hl, wPartySpecies
	ld bc, wPartyMon1HP
.party
	ld a, [hli]
	push hl
	cp EGG
	jr z, .party_next
	call .root
	cp d
	jr nz, .party_next
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	dec bc
	or h
	jr nz, .found_party
.party_next
	ld hl, PARTYMON_STRUCT_LENGTH
	add hl, bc
	ld b, h
	ld c, l
	pop hl
	dec e
	jr nz, .party
.boxes
	ld a, BANK(sBox) ; boîte courante (copie de travail)
	call OpenSRAM
	ld hl, sBoxCount
	call .scan
	jr c, .found_sram
	ld e, 0
	ld bc, .BoxAddresses
.box
	ld a, [wCurBox]
	cp e
	jr z, .box_next ; déjà lue dans sBox
	ld a, [bc]
	call OpenSRAM
	inc bc
	ld a, [bc]
	ld l, a
	inc bc
	ld a, [bc]
	ld h, a
	dec bc
	dec bc
	call .scan
	jr c, .found_sram
.box_next
	inc bc
	inc bc
	inc bc
	inc e
	ld a, e
	cp NUM_BOXES
	jr nz, .box
	call CloseSRAM
	and a
	ret
.found_sram
	call CloseSRAM
	scf
	ret
.found_party
	pop hl
	scf
	ret

.scan
; hl = début d'une boîte (nombre puis espèces) ; carry si un Pokémon de la famille d y est. Écrase a, hl.
	push bc
	ld a, [hli]
	cp MONS_PER_BOX + 1
	jr nc, .scan_no ; boîte jamais initialisée
	and a
	jr z, .scan_no
	ld b, a
.scan_loop
	ld a, [hli]
	cp EGG
	jr z, .scan_next
	call .root
	cp d
	jr z, .scan_yes
.scan_next
	dec b
	jr nz, .scan_loop
.scan_no
	pop bc
	and a
	ret
.scan_yes
	pop bc
	scf
	ret

.root
; a = espèce -> a = forme de base de sa famille. Garde hl.
	push hl
	dec a
	ld hl, RealisteFamilies
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hl]
	pop hl
	ret

.BoxAddresses:
for n, 1, NUM_BOXES + 1
	db BANK(sBox{d:n})
	dw sBox{d:n}
endr

INCLUDE "data/pokemon/realiste_families.asm"
