Script_BattleWhiteout::
	callasm BattleBGMap
	sjump Script_Whiteout

OverworldWhiteoutScript::
	reanchormap
	callasm OverworldBGMap

Script_Whiteout:
; Réaliste (Nuzlocke) : perdre = fin de la partie ; la sauvegarde est effacée et le jeu redémarre (23/12)
	checkevent EVENT_REALISTE_NO_NUZLOCKE
	iftrue .classic
	writetext .RealisteGameOverText
	waitbutton
	special FadeOutToWhite
	pause 40
	callasm RealisteGameOver
.classic
	writetext .WhitedOutText
	waitbutton
	special FadeOutToWhite
	pause 40
	special HealParty
	checkflag ENGINE_BUG_CONTEST_TIMER
	iftrue .bug_contest
	callasm HalveMoney
	callasm GetWhiteoutSpawn
	farscall Script_AbortBugContest
	special WarpToSpawnPoint
	newloadmap MAPSETUP_WARP
	endall

.bug_contest
	jumpstd BugContestResultsWarpScript

.WhitedOutText:
	text_far _WhitedOutText
	text_end

.RealisteGameOverText:
	text "Your whole team"
	line "has fainted!"
	para "The NUZLOCKE run"
	line "ends here…"
	para "Your save file"
	line "is erased."
	done

RealisteGameOver:
; invalide la sauvegarde (principale et de secours) puis redémarre : l'écran titre n'a plus de « Continuer »
	ld a, BANK(sCheckValue1)
	call OpenSRAM
	xor a
	ld [sCheckValue1], a
	ld [sCheckValue2], a
	call CloseSRAM
	ld a, BANK(sBackupCheckValue1)
	call OpenSRAM
	xor a
	ld [sBackupCheckValue1], a
	ld [sBackupCheckValue2], a
	call CloseSRAM
	jp Reset

OverworldBGMap:
	call ClearPalettes
	call ClearScreen
	call WaitBGMap2
	call HideSprites
	call RotateThreePalettesLeft
	ret

BattleBGMap:
	ld b, SCGB_BATTLE_GRAYSCALE
	call GetSGBLayout
	call SetDefaultBGPAndOBP
	ret

HalveMoney:
	farcall StubbedTrainerRankings_WhiteOuts

; Halve the player's money.
	ld hl, wMoney
	ld a, [hl]
	srl a
	ld [hli], a
	ld a, [hl]
	rra
	ld [hli], a
	ld a, [hl]
	rra
	ld [hl], a
	ret

GetWhiteoutSpawn:
	ld a, [wLastSpawnMapGroup]
	ld d, a
	ld a, [wLastSpawnMapNumber]
	ld e, a
	farcall IsSpawnPoint
	ld a, c
	jr c, .yes
	xor a ; SPAWN_HOME

.yes
	ld [wDefaultSpawnpoint], a
	ret
