Route13_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route13_TrainerHeaders
	ld de, Route13_ScriptPointers
	ld a, [wRoute13CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute13CurScript], a
	ret

Route13_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE13_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE13_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE13_END_BATTLE

Route13_TextPointers:
	def_text_pointers
	dw_const Route13CooltrainerM1Text, TEXT_ROUTE13_COOLTRAINER_M1
	dw_const Route13CooltrainerF1Text, TEXT_ROUTE13_COOLTRAINER_F1
	dw_const Route13CooltrainerF2Text, TEXT_ROUTE13_COOLTRAINER_F2
	dw_const Route13CooltrainerF3Text, TEXT_ROUTE13_COOLTRAINER_F3
	dw_const Route13CooltrainerF4Text, TEXT_ROUTE13_COOLTRAINER_F4
	dw_const Route13CooltrainerM2Text, TEXT_ROUTE13_COOLTRAINER_M2
	dw_const Route13Beauty1Text,       TEXT_ROUTE13_BEAUTY1
	dw_const Route13Beauty2Text,       TEXT_ROUTE13_BEAUTY2
	dw_const Route13BikerText,         TEXT_ROUTE13_BIKER
	dw_const Route13CooltrainerM3Text, TEXT_ROUTE13_COOLTRAINER_M3
	dw_const Route13TrainerTips1Text,  TEXT_ROUTE13_TRAINER_TIPS1
	dw_const Route13TrainerTips2Text,  TEXT_ROUTE13_TRAINER_TIPS2
	dw_const Route13SignText,          TEXT_ROUTE13_SIGN

	def_trainers Route13
	trainer EVENT_BEAT_ROUTE_13_TRAINER_0, 2, CooltrainerM1
	trainer EVENT_BEAT_ROUTE_13_TRAINER_1, 2, CooltrainerF1
	trainer EVENT_BEAT_ROUTE_13_TRAINER_2, 2, CooltrainerF2
	trainer EVENT_BEAT_ROUTE_13_TRAINER_3, 2, CooltrainerF3
	trainer EVENT_BEAT_ROUTE_13_TRAINER_4, 4, CooltrainerF4
	trainer EVENT_BEAT_ROUTE_13_TRAINER_5, 2, CooltrainerM2
	trainer EVENT_BEAT_ROUTE_13_TRAINER_6, 4, Beauty1
	trainer EVENT_BEAT_ROUTE_13_TRAINER_7, 2, Beauty2
	trainer EVENT_BEAT_ROUTE_13_TRAINER_8, 2, Biker
	trainer EVENT_BEAT_ROUTE_13_TRAINER_9, 4, CooltrainerM3
	db -1 ; end

Route13CooltrainerM1Text:
	text_asm
	ld hl, Route13_TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route13CooltrainerM1BattleText:
	text_far _Route13CooltrainerM1BattleText
	text_end

Route13CooltrainerM1EndBattleText:
	text_far _Route13CooltrainerM1EndBattleText
	text_end

Route13CooltrainerM1AfterBattleText:
	text_far _Route13CooltrainerM1AfterBattleText
	text_end

Route13CooltrainerF1Text:
	text_asm
	ld hl, Route13_TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route13CooltrainerF1BattleText:
	text_far _Route13CooltrainerF1BattleText
	text_end

Route13CooltrainerF1EndBattleText:
	text_far _Route13CooltrainerF1EndBattleText
	text_end

Route13CooltrainerF1AfterBattleText:
	text_far _Route13CooltrainerF1AfterBattleText
	text_end

Route13CooltrainerF2Text:
	text_asm
	ld hl, Route13_TrainerHeader2
	call TalkToTrainer
	jp TextScriptEnd

Route13CooltrainerF2BattleText:
	text_far _Route13CooltrainerF2BattleText
	text_end

Route13CooltrainerF2EndBattleText:
	text_far _Route13CooltrainerF2EndBattleText
	text_end

Route13CooltrainerF2AfterBattleText:
	text_far _Route13CooltrainerF2AfterBattleText
	text_end

Route13CooltrainerF3Text:
	text_asm
	ld hl, Route13_TrainerHeader3
	call TalkToTrainer
	jp TextScriptEnd

Route13CooltrainerF3BattleText:
	text_far _Route13CooltrainerF3BattleText
	text_end

Route13CooltrainerF3EndBattleText:
	text_far _Route13CooltrainerF3EndBattleText
	text_end

Route13CooltrainerF3AfterBattleText:
	text_far _Route13CooltrainerF3AfterBattleText
	text_end

Route13CooltrainerF4Text:
	text_asm
	ld hl, Route13_TrainerHeader4
	call TalkToTrainer
	jp TextScriptEnd

Route13CooltrainerF4BattleText:
	text_far _Route13CooltrainerF4BattleText
	text_end

Route13CooltrainerF4EndBattleText:
	text_far _Route13CooltrainerF4EndBattleText
	text_end

Route13CooltrainerF4AfterBattleText:
	text_far _Route13CooltrainerF4AfterBattleText
	text_end

Route13CooltrainerM2Text:
	text_asm
	ld hl, Route13_TrainerHeader5
	call TalkToTrainer
	jp TextScriptEnd

Route13CooltrainerM2BattleText:
	text_far _Route13CooltrainerM2BattleText
	text_end

Route13CooltrainerM2EndBattleText:
	text_far _Route13CooltrainerM2EndBattleText
	text_end

Route13CooltrainerM2AfterBattleText:
	text_far _Route13CooltrainerM2AfterBattleText
	text_end

Route13Beauty1Text:
	text_asm
	ld hl, Route13_TrainerHeader6
	call TalkToTrainer
	jp TextScriptEnd

Route13Beauty1BattleText:
	text_far _Route13Beauty1BattleText
	text_end

Route13Beauty1EndBattleText:
	text_far _Route13Beauty1EndBattleText
	text_end

Route13Beauty1AfterBattleText:
	text_far _Route13Beauty1AfterBattleText
	text_end

Route13Beauty2Text:
	text_asm
	ld hl, Route13_TrainerHeader7
	call TalkToTrainer
	jp TextScriptEnd

Route13Beauty2BattleText:
	text_far _Route13Beauty2BattleText
	text_end

Route13Beauty2EndBattleText:
	text_far _Route13Beauty2EndBattleText
	text_end

Route13Beauty2AfterBattleText:
	text_far _Route13Beauty2AfterBattleText
	text_end

Route13BikerText:
	text_asm
	ld hl, Route13_TrainerHeader8
	call TalkToTrainer
	jp TextScriptEnd

Route13BikerBattleText:
	text_far _Route13BikerBattleText
	text_end

Route13BikerEndBattleText:
	text_far _Route13BikerEndBattleText
	text_end

Route13BikerAfterBattleText:
	text_far _Route13BikerAfterBattleText
	text_end

Route13CooltrainerM3Text:
	text_asm
	ld hl, Route13_TrainerHeader9
	call TalkToTrainer
	jp TextScriptEnd

Route13CooltrainerM3BattleText:
	text_far _Route13CooltrainerM3BattleText
	text_end

Route13CooltrainerM3EndBattleText:
	text_far _Route13CooltrainerM3EndBattleText
	text_end

Route13CooltrainerM3AfterBattleText:
	text_far _Route13CooltrainerM3AfterBattleText
	text_end

Route13TrainerTips1Text:
	text_far _Route13TrainerTips1Text
	text_end

Route13TrainerTips2Text:
	text_far _Route13TrainerTips2Text
	text_end

Route13SignText:
	text_far _Route13SignText
	text_end
