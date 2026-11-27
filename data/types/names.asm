TypeNames:
	table_width 2

	dw .Normal
	dw .Fighting
	dw .Flying
	dw .Poison
	dw .Ground
	dw .Rock
	dw .Bird
	dw .Bug
	dw .Ghost

REPT UNUSED_TYPES_END - UNUSED_TYPES
	dw .Normal
ENDR

	dw .Fire
	dw .Water
	dw .Grass
	dw .Electric
	dw .Psychic
	dw .Ice
	dw .Dragon

	assert_table_length NUM_TYPES

.Normal:   db "NORM@" ; ノーマル
.Fighting: db "FGHT@" ; かくとう
.Flying:   db "FLY@" ; ひこう
.Poison:   db "PSN@" ; どく
.Fire:     db "FIRE@" ; ほのお
.Water:    db "WATR@" ; みず
.Grass:    db "GRAS@" ; くさ
.Electric: db "ELEC@" ; でんき
.Psychic:  db "PSY@" ; エスパー
.Ice:      db "ICE@" ; こおり
.Ground:   db "GRND@" ; じめん
.Rock:     db "ROCK@" ; いわ
.Bird:     db "BIRD@" ; とり
.Bug:      db "BUG@" ; むし
.Ghost:    db "GHST@" ; ゴースト
.Dragon:   db "DRGN@" ; ドラゴン
