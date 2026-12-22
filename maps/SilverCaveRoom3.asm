	object_const_def
	const SILVERCAVEROOM3_RED

SilverCaveRoom3_MapScripts:
	def_scene_scripts

	def_callbacks

Red:
; Réaliste : après la 1re victoire, Red ne revient se battre (Mewtwo, niveau 100) qu'une fois les 16 revanches et la Ligue niveau 100 gagnées
	checkevent EVENT_REALISTE_BEAT_RED
	iffalse .RealisteFight
	checkevent EVENT_REALISTE_BEAT_LEAGUE100
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_FALKNER
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_BUGSY
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_WHITNEY
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_MORTY
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_CHUCK
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_JASMINE
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_PRYCE
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_CLAIR
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_BROCK
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_MISTY
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_LT_SURGE
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_ERIKA
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_JANINE
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_SABRINA
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_BLAINE
	iffalse .RealisteNotYet
	checkevent EVENT_REALISTE_REMATCH_BLUE
	iffalse .RealisteNotYet
	sjump .RealisteFight
.RealisteNotYet:
	faceplayer
	opentext
	writetext RealisteRedNotYetText
	waitbutton
	closetext
	end
.RealisteFight:
	special FadeOutMusic
	faceplayer
	opentext
	writetext RedSeenText
	waitbutton
	closetext
	winlosstext RedWinLossText, RedWinLossText
	loadtrainer RED, RED1
	checkevent EVENT_REALISTE_BEAT_RED
	iffalse .RealisteRed1
	loadtrainer RED, RED2
.RealisteRed1:
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	checkevent EVENT_REALISTE_BEAT_RED ; Réaliste
	iffalse .RealisteFirstWin
	setevent EVENT_REALISTE_BEAT_RED_FINAL
.RealisteFirstWin:
	setevent EVENT_REALISTE_BEAT_RED
	special FadeOutMusic
	opentext
	writetext RedLeavesText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear SILVERCAVEROOM3_RED
	pause 15
	special FadeInFromBlack
	pause 30
	special HealParty
	reanchormap
	credits
	end

RealisteRedNotYetText: ; Réaliste
	text "…"
	line "…"
	para "(Beat all 16"
	line "LEADERS and the"
	cont "lv.100 LEAGUE.)"
	done

RedSeenText:
	text "<……>"
	line "<……>"
	done

RedWinLossText:
	text "…"
	done

RedLeavesText:
	text "<……>"
	line "<……>"
	done

SilverCaveRoom3_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 33, SILVER_CAVE_ROOM_2, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9, 10, SPRITE_RED, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Red, EVENT_RED_IN_MT_SILVER
