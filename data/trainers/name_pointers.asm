TrainerNamePointers:
; These are shortened variants of some trainer class names, used for trainers' defeat speeches.
; If no short name exists, points to the full opponent's name stored in wTrainerName.
	table_width 2
	dw .YoungsterName
	dw .BugCatcherName
	dw .LassName
	dw wTrainerName
	dw .JrTrainerMName
	dw .JrTrainerFName
	dw .PokemaniacName
	dw .SuperNerdName
	dw wTrainerName
	dw wTrainerName
	dw .BurglarName
	dw .EngineerName
	dw .UnusedJugglerName
	dw wTrainerName
	dw .SwimmerName
	dw wTrainerName
	dw wTrainerName
	dw .BeautyName
	dw wTrainerName
	dw .RockerName
	dw .JugglerName
	dw wTrainerName
	dw wTrainerName
	dw .BlackbeltName
	dw wTrainerName
	dw .ProfOakName
	dw .ChiefName
	dw .ScientistName
	dw wTrainerName
	dw .RocketName
	dw .CooltrainerMName
	dw .CooltrainerFName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	assert_table_length NUM_TRAINERS

.YoungsterName:     db "YOUNGSTER@" ; たんパン
.BugCatcherName:    db "BUGCATCHER@" ; むしとり
.LassName:          db "LASS@" ; ミニスカ
.JrTrainerMName:    db "JR.TRNR♂@" ; ボーイ
.JrTrainerFName:    db "JR.TRNR♀@" ; ガール
.PokemaniacName:    db "MANIAC@" ; マニア
.SuperNerdName:     db "NERD@" ; りかけい
.BurglarName:       db "BURGLAR@" ; どろぼう
.EngineerName:      db "ENGINEER@" ; オヤジ
.UnusedJugglerName: db "JACK@" ; ジャック
.SwimmerName:       db "SWIMMER@" ; かいパン
.BeautyName:        db "BEAUTY@" ; おねえさん
.RockerName:        db "ROCKER@" ; グループ
.JugglerName:       db "JUGGLER@" ; ジャグラー
.BlackbeltName:     db "KARATE@" ; からて
.ProfOakName:       db "OAK@" ; オーキド
.ChiefName:         db "CHIEF@" ; チーフ
.ScientistName:     db "SCIENTIST@" ; けんきゅういん
.RocketName:        db "GRUNT@" ; だんいん
.CooltrainerMName:  db "ELITE♂@" ; エリート♂
.CooltrainerFName:  db "ELITE♀@" ; エリート♀
