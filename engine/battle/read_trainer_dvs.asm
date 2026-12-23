GetTrainerDVs:
; Return the DVs of wOtherTrainerClass in bc

	push hl
	ld a, [wOtherTrainerClass]
	dec a
	ld c, a
	ld b, 0

	ld hl, TrainerClassDVs
	add hl, bc
	add hl, bc

	ld a, [hli]
	ld b, a
	ld c, [hl]
; Réaliste : 0/0 = DV aléatoires (boss)
	or c
	jr nz, .done
	call Random
	ld b, a
	call Random
	ld c, a
.done
	pop hl
	ret

INCLUDE "data/trainers/dvs.asm"
