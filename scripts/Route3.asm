Route3_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route3_TrainerHeaders
	ld de, Route3_ScriptPointers
	ld a, [wRoute3CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute3CurScript], a
	ret

Route3_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE3_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE3_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE3_END_BATTLE

Route3_TextPointers:
	def_text_pointers
	dw_const Route3SuperNerdText,     TEXT_ROUTE3_SUPER_NERD
	dw_const Route3Youngster1Text,    TEXT_ROUTE3_YOUNGSTER1
	dw_const Route3Youngster2Text,    TEXT_ROUTE3_YOUNGSTER2
	dw_const Route3CooltrainerF1Text, TEXT_ROUTE3_COOLTRAINER_F1
	dw_const Route3Youngster3Text,    TEXT_ROUTE3_YOUNGSTER3
	dw_const Route3CooltrainerF2Text, TEXT_ROUTE3_COOLTRAINER_F2
	dw_const Route3Youngster4Text,    TEXT_ROUTE3_YOUNGSTER4
	dw_const Route3Youngster5Text,    TEXT_ROUTE3_YOUNGSTER5
	dw_const Route3CooltrainerF3Text, TEXT_ROUTE3_COOLTRAINER_F3
	dw_const Route3SignText,          TEXT_ROUTE3_SIGN

	def_trainers Route3, 2
	trainer EVENT_BEAT_ROUTE_3_TRAINER_0, 2, Youngster1
	trainer EVENT_BEAT_ROUTE_3_TRAINER_1, 3, Youngster2
	trainer EVENT_BEAT_ROUTE_3_TRAINER_2, 2, CooltrainerF1
	trainer EVENT_BEAT_ROUTE_3_TRAINER_3, 1, Youngster3
	trainer EVENT_BEAT_ROUTE_3_TRAINER_4, 4, CooltrainerF2
	trainer EVENT_BEAT_ROUTE_3_TRAINER_5, 3, Youngster4
	trainer EVENT_BEAT_ROUTE_3_TRAINER_6, 3, Youngster5
	trainer EVENT_BEAT_ROUTE_3_TRAINER_7, 2, CooltrainerF3
	db -1 ; end

Route3SuperNerdText:
	text_far _Route3Text1
	text_end

Route3Youngster1Text:
	text_asm
	ld hl, Route3_TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route3Youngster1BattleText:
	text_far _Route3Youngster1BattleText
	text_end

Route3Youngster1EndBattleText:
	text_far _Route3Youngster1EndBattleText
	text_end

Route3Youngster1AfterBattleText:
	text_far _Route3Youngster1AfterBattleText
	text_end

Route3Youngster2Text:
	text_asm
	ld hl, Route3_TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route3Youngster2BattleText:
	text_far _Route3Youngster2BattleText
	text_end

Route3Youngster2EndBattleText:
	text_far _Route3Youngster2EndBattleText
	text_end

Route3Youngster2AfterBattleText:
	text_far _Route3Youngster2AfterBattleText
	text_end

Route3CooltrainerF1Text:
	text_asm
	ld hl, Route3_TrainerHeader2
	call TalkToTrainer
	jp TextScriptEnd

Route3CooltrainerF1BattleText:
	text_far _Route3CooltrainerF1BattleText
	text_end

Route3CooltrainerF1EndBattleText:
	text_far _Route3CooltrainerF1EndBattleText
	text_end

Route3CooltrainerF1AfterBattleText:
	text_far _Route3CooltrainerF1AfterBattleText
	text_end

Route3Youngster3Text:
	text_asm
	ld hl, Route3_TrainerHeader3
	call TalkToTrainer
	jp TextScriptEnd

Route3Youngster3BattleText:
	text_far _Route3Youngster3BattleText
	text_end

Route3Youngster3EndBattleText:
	text_far _Route3Youngster3EndBattleText
	text_end

Route3Youngster3AfterBattleText:
	text_far _Route3Youngster3AfterBattleText
	text_end

Route3CooltrainerF2Text:
	text_asm
	ld hl, Route3_TrainerHeader4
	call TalkToTrainer
	jp TextScriptEnd

Route3CooltrainerF2BattleText:
	text_far _Route3CooltrainerF2BattleText
	text_end

Route3CooltrainerF2EndBattleText:
	text_far _Route3CooltrainerF2EndBattleText
	text_end

Route3CooltrainerF2AfterBattleText:
	text_far _Route3CooltrainerF2AfterBattleText
	text_end

Route3Youngster4Text:
	text_asm
	ld hl, Route3_TrainerHeader5
	call TalkToTrainer
	jp TextScriptEnd

Route3Youngster4BattleText:
	text_far _Route3Youngster4BattleText
	text_end

Route3Youngster4EndBattleText:
	text_far _Route3Youngster4EndBattleText
	text_end

Route3Youngster4AfterBattleText:
	text_far _Route3Youngster4AfterBattleText
	text_end

Route3Youngster5Text:
	text_asm
	ld hl, Route3_TrainerHeader6
	call TalkToTrainer
	jp TextScriptEnd

Route3Youngster5BattleText:
	text_far _Route3Youngster5BattleText
	text_end

Route3Youngster5EndBattleText:
	text_far _Route3Youngster5EndBattleText
	text_end

Route3Youngster5AfterBattleText:
	text_far _Route3Youngster5AfterBattleText
	text_end

Route3CooltrainerF3Text:
	text_asm
	ld hl, Route3_TrainerHeader7
	call TalkToTrainer
	jp TextScriptEnd

Route3CooltrainerF3BattleText:
	text_far _Route3CooltrainerF3BattleText
	text_end

Route3CooltrainerF3EndBattleText:
	text_far _Route3CooltrainerF3EndBattleText
	text_end

Route3CooltrainerF3AfterBattleText:
	text_far _Route3CooltrainerF3AfterBattleText
	text_end

Route3SignText:
	text_far _Route3SignText
	text_end
