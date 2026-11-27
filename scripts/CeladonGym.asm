CeladonGym_Script:
	ld hl, wCurrentMapScriptFlags
	bit BIT_CUR_MAP_LOADED_2, [hl]
	res BIT_CUR_MAP_LOADED_2, [hl]
	call nz, .LoadNames
	call EnableAutoTextBoxDrawing
	ld hl, CeladonGym_TrainerHeaders
	ld de, CeladonGym_ScriptPointers
	ld a, [wCeladonGymCurScript]
	call ExecuteCurMapScriptInTable
	ld [wCeladonGymCurScript], a
	ret

.LoadNames:
	ld hl, .CityName
	ld de, .LeaderName
	jp LoadGymLeaderAndCityName

.CityName:
	db "CLDN@" ; タマムシ

.LeaderName:
	db "ERIKA@" ; エリカ

CeladonGymResetScripts:
	xor a ; SCRIPT_CELADONGYM_DEFAULT
	ld [wJoyIgnore], a
	ld [wCeladonGymCurScript], a
	ld [wCurMapScript], a
	ret

CeladonGym_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_CELADONGYM_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_CELADONGYM_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_CELADONGYM_END_BATTLE
	dw_const CeladonGymErikaPostBattleScript,       SCRIPT_CELADONGYM_ERIKA_POST_BATTLE

CeladonGymErikaPostBattleScript:
	ld a, [wIsInBattle]
	cp $ff
	jp z, CeladonGymResetScripts
	ld a, PAD_CTRL_PAD
	ld [wJoyIgnore], a

CeladonGymReceiveTM21:
	ld a, TEXT_CELADONGYM_RAINBOWBADGE_INFO
	ldh [hTextID], a
	call DisplayTextID
	SetEvent EVENT_BEAT_ERIKA
	lb bc, TM_MEGA_DRAIN, 1
	call GiveItem
	jr nc, .BagFull
	ld a, TEXT_CELADONGYM_RECEIVED_TM21
	ldh [hTextID], a
	call DisplayTextID
	SetEvent EVENT_GOT_TM21
	jr .gymVictory
.BagFull
	ld a, TEXT_CELADONGYM_TM21_NO_ROOM
	ldh [hTextID], a
	call DisplayTextID
.gymVictory
	ld hl, wObtainedBadges
	set BIT_RAINBOWBADGE, [hl]
	ld hl, wBeatGymFlags
	set BIT_RAINBOWBADGE, [hl]

	; deactivate gym trainers
	SetEventRange EVENT_BEAT_CELADON_GYM_TRAINER_0, EVENT_BEAT_CELADON_GYM_TRAINER_6

	jp CeladonGymResetScripts

CeladonGym_TextPointers:
	def_text_pointers
	dw_const CeladonGymErikaText,            TEXT_CELADONGYM_ERIKA
	dw_const CeladonGymCooltrainerF1Text,    TEXT_CELADONGYM_COOLTRAINER_F1
	dw_const CeladonGymBeauty1Text,          TEXT_CELADONGYM_BEAUTY1
	dw_const CeladonGymCooltrainerF2Text,    TEXT_CELADONGYM_COOLTRAINER_F2
	dw_const CeladonGymBeauty2Text,          TEXT_CELADONGYM_BEAUTY2
	dw_const CeladonGymCooltrainerF3Text,    TEXT_CELADONGYM_COOLTRAINER_F3
	dw_const CeladonGymBeauty3Text,          TEXT_CELADONGYM_BEAUTY3
	dw_const CeladonGymCooltrainerF4Text,    TEXT_CELADONGYM_COOLTRAINER_F4
	dw_const CeladonGymRainbowBadgeInfoText, TEXT_CELADONGYM_RAINBOWBADGE_INFO
	dw_const CeladonGymReceivedTM21Text,     TEXT_CELADONGYM_RECEIVED_TM21
	dw_const CeladonGymTM21NoRoomText,       TEXT_CELADONGYM_TM21_NO_ROOM

	def_trainers CeladonGym, 2
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_0, 2, CooltrainerF1
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_1, 2, Beauty1
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_2, 4, CooltrainerF2
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_3, 4, Beauty2
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_4, 2, CooltrainerF3
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_5, 2, Beauty3
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_6, 3, CooltrainerF4
	db -1 ; end

CeladonGymErikaText:
	text_asm
	CheckEvent EVENT_BEAT_ERIKA
	jr z, .beforeBeat
	CheckEventReuseA EVENT_GOT_TM21
	jr nz, .afterBeat
	call z, CeladonGymReceiveTM21
	call DisableWaitingAfterTextDisplay
	jr .done
.afterBeat
	ld hl, .PostBattleAdviceText
	call PrintText
	jr .done
.beforeBeat
	ld hl, .PreBattleText
	call PrintText
	ld hl, wStatusFlags3
	set BIT_TALKED_TO_TRAINER, [hl]
	set BIT_PRINT_END_BATTLE_TEXT, [hl]
	ld hl, .ReceivedRainbowBadgeText
	ld de, .ReceivedRainbowBadgeText
	call SaveEndBattleTextPointers
	ldh a, [hSpriteIndex]
	ld [wSpriteIndex], a
	call EngageMapTrainer
	call InitBattleEnemyParameters
	ld a, $4
	ld [wGymLeaderNo], a
	ld a, SCRIPT_CELADONGYM_ERIKA_POST_BATTLE
	ld [wCeladonGymCurScript], a
	ld [wCurMapScript], a
.done
	jp TextScriptEnd

.PreBattleText:
	text_far _CeladonGymErikaPreBattleText
	text_end

.ReceivedRainbowBadgeText:
	text_far _CeladonGymErikaReceivedRainbowBadgeText
	text_end

.PostBattleAdviceText:
	text_far _CeladonGymErikaPostBattleAdviceText
	text_end

CeladonGymRainbowBadgeInfoText:
	text_far _CeladonGymRainbowBadgeInfoText
	text_end

CeladonGymReceivedTM21Text:
	text_far _CeladonGymReceivedTM21Text
	text_end

CeladonGymTM21NoRoomText:
	text_far _CeladonGymTM21NoRoomText
	text_end

CeladonGymCooltrainerF1Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymCooltrainerF1BattleText:
	text_far _CeladonGymCooltrainerF1BattleText
	text_end

CeladonGymCooltrainerF1EndBattleText:
	text_far _CeladonGymCooltrainerF1EndBattleText
	text_end

CeladonGymCooltrainerF1AfterBattleText:
	text_far _CeladonGymCooltrainerF1AfterBattleText
	text_end

CeladonGymBeauty1Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymBeauty1BattleText:
	text_far _CeladonGymBeauty1BattleText
	text_end

CeladonGymBeauty1EndBattleText:
	text_far _CeladonGymBeauty1EndBattleText
	text_end

CeladonGymBeauty1AfterBattleText:
	text_far _CeladonGymBeauty1AfterBattleText
	text_end

CeladonGymCooltrainerF2Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader2
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymCooltrainerF2BattleText:
	text_far _CeladonGymCooltrainerF2BattleText
	text_end

CeladonGymCooltrainerF2EndBattleText:
	text_far _CeladonGymCooltrainerF2EndBattleText
	text_end

CeladonGymCooltrainerF2AfterBattleText:
	text_far _CeladonGymCooltrainerF2AfterBattleText
	text_end

CeladonGymBeauty2Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader3
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymBeauty2BattleText:
	text_far _CeladonGymBeauty2BattleText
	text_end

CeladonGymBeauty2EndBattleText:
	text_far _CeladonGymBeauty2EndBattleText
	text_end

CeladonGymBeauty2AfterBattleText:
	text_far _CeladonGymBeauty2AfterBattleText
	text_end

CeladonGymCooltrainerF3Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader4
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymCooltrainerF3BattleText:
	text_far _CeladonGymCooltrainerF3BattleText
	text_end

CeladonGymCooltrainerF3EndBattleText:
	text_far _CeladonGymCooltrainerF3EndBattleText
	text_end

CeladonGymCooltrainerF3AfterBattleText:
	text_far _CeladonGymCooltrainerF3AfterBattleText
	text_end

CeladonGymBeauty3Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader5
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymBeauty3BattleText:
	text_far _CeladonGymBeauty3BattleText
	text_end

CeladonGymBeauty3EndBattleText:
	text_far _CeladonGymBeauty3EndBattleText
	text_end

CeladonGymBeauty3AfterBattleText:
	text_far _CeladonGymBeauty3AfterBattleText
	text_end

CeladonGymCooltrainerF4Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader6
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymCooltrainerF4BattleText:
	text_far _CeladonGymCooltrainerF4BattleText
	text_end

CeladonGymCooltrainerF4EndBattleText:
	text_far _CeladonGymCooltrainerF4EndBattleText
	text_end

CeladonGymCooltrainerF4AfterBattleText:
	text_far _CeladonGymCooltrainerF4AfterBattleText
	text_end
