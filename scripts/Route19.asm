Route19_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route19_TrainerHeaders
	ld de, Route19_ScriptPointers
	ld a, [wRoute19CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute19CurScript], a
	ret

Route19_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE19_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE19_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE19_END_BATTLE

Route19_TextPointers:
	def_text_pointers
	dw_const Route19CooltrainerM1Text, TEXT_ROUTE19_COOLTRAINER_M1
	dw_const Route19CooltrainerM2Text, TEXT_ROUTE19_COOLTRAINER_M2
	dw_const Route19Swimmer1Text,      TEXT_ROUTE19_SWIMMER1
	dw_const Route19Swimmer2Text,      TEXT_ROUTE19_SWIMMER2
	dw_const Route19Swimmer3Text,      TEXT_ROUTE19_SWIMMER3
	dw_const Route19Swimmer4Text,      TEXT_ROUTE19_SWIMMER4
	dw_const Route19Swimmer5Text,      TEXT_ROUTE19_SWIMMER5
	dw_const Route19Swimmer6Text,      TEXT_ROUTE19_SWIMMER6
	dw_const Route19Swimmer7Text,      TEXT_ROUTE19_SWIMMER7
	dw_const Route19Swimmer8Text,      TEXT_ROUTE19_SWIMMER8
	dw_const Route19SignText,          TEXT_ROUTE19_SIGN

	def_trainers Route19
	trainer EVENT_BEAT_ROUTE_19_TRAINER_0, 4, CooltrainerM1
	trainer EVENT_BEAT_ROUTE_19_TRAINER_1, 3, CooltrainerM2
	trainer EVENT_BEAT_ROUTE_19_TRAINER_2, 3, Swimmer1
	trainer EVENT_BEAT_ROUTE_19_TRAINER_3, 4, Swimmer2
	trainer EVENT_BEAT_ROUTE_19_TRAINER_4, 4, Swimmer3
	trainer EVENT_BEAT_ROUTE_19_TRAINER_5, 4, Swimmer4
	trainer EVENT_BEAT_ROUTE_19_TRAINER_6, 3, Swimmer5
	trainer EVENT_BEAT_ROUTE_19_TRAINER_7, 4, Swimmer6
	trainer EVENT_BEAT_ROUTE_19_TRAINER_8, 4, Swimmer7
	trainer EVENT_BEAT_ROUTE_19_TRAINER_9, 4, Swimmer8
	db -1 ; end

Route19CooltrainerM1Text:
	text_asm
	ld hl, Route19_TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route19CooltrainerM1BattleText:
	text_far _Route19CooltrainerM1BattleText
	text_end

Route19CooltrainerM1EndBattleText:
	text_far _Route19CooltrainerM1EndBattleText
	text_end

Route19CooltrainerM1AfterBattleText:
	text_far _Route19CooltrainerM1AfterBattleText
	text_end

Route19CooltrainerM2Text:
	text_asm
	ld hl, Route19_TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route19CooltrainerM2BattleText:
	text_far _Route19CooltrainerM2BattleText
	text_end

Route19CooltrainerM2EndBattleText:
	text_far _Route19CooltrainerM2EndBattleText
	text_end

Route19CooltrainerM2AfterBattleText:
	text_far _Route19CooltrainerM2AfterBattleText
	text_end

Route19Swimmer1Text:
	text_asm
	ld hl, Route19_TrainerHeader2
	call TalkToTrainer
	jp TextScriptEnd

Route19Swimmer1BattleText:
	text_far _Route19Swimmer1BattleText
	text_end

Route19Swimmer1EndBattleText:
	text_far _Route19Swimmer1EndBattleText
	text_end

Route19Swimmer1AfterBattleText:
	text_far _Route19Swimmer1AfterBattleText
	text_end

Route19Swimmer2Text:
	text_asm
	ld hl, Route19_TrainerHeader3
	call TalkToTrainer
	jp TextScriptEnd

Route19Swimmer2BattleText:
	text_far _Route19Swimmer2BattleText
	text_end

Route19Swimmer2EndBattleText:
	text_far _Route19Swimmer2EndBattleText
	text_end

Route19Swimmer2AfterBattleText:
	text_far _Route19Swimmer2AfterBattleText
	text_end

Route19Swimmer3Text:
	text_asm
	ld hl, Route19_TrainerHeader4
	call TalkToTrainer
	jp TextScriptEnd

Route19Swimmer3BattleText:
	text_far _Route19Swimmer3BattleText
	text_end

Route19Swimmer3EndBattleText:
	text_far _Route19Swimmer3EndBattleText
	text_end

Route19Swimmer3AfterBattleText:
	text_far _Route19Swimmer3AfterBattleText
	text_end

Route19Swimmer4Text:
	text_asm
	ld hl, Route19_TrainerHeader5
	call TalkToTrainer
	jp TextScriptEnd

Route19Swimmer4BattleText:
	text_far _Route19Swimmer4BattleText
	text_end

Route19Swimmer4EndBattleText:
	text_far _Route19Swimmer4EndBattleText
	text_end

Route19Swimmer4AfterBattleText:
	text_far _Route19Swimmer4AfterBattleText
	text_end

Route19Swimmer5Text:
	text_asm
	ld hl, Route19_TrainerHeader6
	call TalkToTrainer
	jp TextScriptEnd

Route19Swimmer5BattleText:
	text_far _Route19Swimmer5BattleText
	text_end

Route19Swimmer5EndBattleText:
	text_far _Route19Swimmer5EndBattleText
	text_end

Route19Swimmer5AfterBattleText:
	text_far _Route19Swimmer5AfterBattleText
	text_end

Route19Swimmer6Text:
	text_asm
	ld hl, Route19_TrainerHeader7
	call TalkToTrainer
	jp TextScriptEnd

Route19Swimmer6BattleText:
	text_far _Route19Swimmer6BattleText
	text_end

Route19Swimmer6EndBattleText:
	text_far _Route19Swimmer6EndBattleText
	text_end

Route19Swimmer6AfterBattleText:
	text_far _Route19Swimmer6AfterBattleText
	text_end

Route19Swimmer7Text:
	text_asm
	ld hl, Route19_TrainerHeader8
	call TalkToTrainer
	jp TextScriptEnd

Route19Swimmer7BattleText:
	text_far _Route19Swimmer7BattleText
	text_end

Route19Swimmer7EndBattleText:
	text_far _Route19Swimmer7EndBattleText
	text_end

Route19Swimmer7AfterBattleText:
	text_far _Route19Swimmer7AfterBattleText
	text_end

Route19Swimmer8Text:
	text_asm
	ld hl, Route19_TrainerHeader9
	call TalkToTrainer
	jp TextScriptEnd

Route19Swimmer8BattleText:
	text_far _Route19Swimmer8BattleText
	text_end

Route19Swimmer8EndBattleText:
	text_far _Route19Swimmer8EndBattleText
	text_end

Route19Swimmer8AfterBattleText:
	text_far _Route19Swimmer8AfterBattleText
	text_end

Route19SignText:
	text_far _Route19SignText
	text_end
