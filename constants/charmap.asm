; $00-$16 are also TX_* constants (see macros/scripts/text.asm)
;
; Character names follow pokered's charmap, so its English strings can be used
; as is. The Japanese characters at the end are only the ones the original code
; still uses as constants.

; Control characters (see home/text.asm)

	charmap "<NULL>",    $00
	charmap "<_CONT>",   $4b ; implements "<CONT>"
	charmap "<SCROLL>",  $4c
	charmap "<NEXT>",    $4e
	charmap "<LINE>",    $4f
	charmap "@",         $50 ; string terminator
	charmap "<PARA>",    $51
	charmap "<PLAYER>",  $52 ; wPlayerName
	charmap "<RIVAL>",   $53 ; wRivalName
	charmap "#",         $54 ; "POKé"
	charmap "<CONT>",    $55
	charmap "<……>",      $56 ; "……"
	charmap "<DONE>",    $57
	charmap "<PROMPT>",  $58
	charmap "<TARGET>",  $59 ; wBattleMonNick / "Enemy " wEnemyMonNick
	charmap "<USER>",    $5a ; wBattleMonNick / "Enemy " wEnemyMonNick
	charmap "<PC>",      $5b ; "PC"
	charmap "<TM>",      $5c ; "TM"
	charmap "<TRAINER>", $5d ; "TRNR"
	charmap "<ROCKET>",  $5e ; "ROCKET"

; Actual characters (from gfx/font/font_extra.png)

	charmap "<BOLD_A>", $60
	charmap "<BOLD_B>", $61
	charmap "<BOLD_C>", $62
	charmap "<BOLD_D>", $63
	charmap "<BOLD_E>", $64
	charmap "<BOLD_F>", $65
	charmap "<BOLD_G>", $66
	charmap "<BOLD_H>", $67
	charmap "<BOLD_I>", $68
	charmap "<BOLD_V>", $69
	charmap "<BOLD_S>", $6a
	charmap "<BOLD_L>", $6b
	charmap "<BOLD_M>", $6c
	charmap "<COLON>",  $6d ; colon with tinier dots than ":"

	charmap "·", $74 ; middle dot
	charmap "…", $75 ; ellipsis

	charmap "┌", $79
	charmap "─", $7a
	charmap "┐", $7b
	charmap "│", $7c
	charmap "└", $7d
	charmap "┘", $7e
	charmap " ", $7f

; Actual characters (from gfx/font/font_battle_extra.png)

	charmap "<LV>", $6e
	charmap "<to>", $70 ; narrow "to" (the Japanese tile was "ど")
	charmap "<ID>", $73
	charmap "№",    $74

; Actual characters (from other graphics files)

	; needed for StatusScreen (see engine/pokemon/status_screen.asm)
	charmap "<BOLD_P>", $72 ; gfx/font/P.1bpp

	; needed for LoadTownMap_Fly (see engine/items/town_map.asm)
	charmap "▲", $ed ; gfx/town_map/up_arrow.1bpp

	; needed for PrintAlphabet (see engine/menus/naming_screen.asm)
	charmap "<ED>", $f0 ; gfx/font/ED.1bpp

; Actual characters (from gfx/font/font.png)
;
; This is pokered's English font: the kana tiles of the Japanese font are
; replaced by Latin letters, while the punctuation, arrows, symbols and digits
; stay in the same tiles.

	charmap "A", $80
	charmap "B", $81
	charmap "C", $82
	charmap "D", $83
	charmap "E", $84
	charmap "F", $85
	charmap "G", $86
	charmap "H", $87
	charmap "I", $88
	charmap "J", $89
	charmap "K", $8a
	charmap "L", $8b
	charmap "M", $8c
	charmap "N", $8d
	charmap "O", $8e
	charmap "P", $8f
	charmap "Q", $90
	charmap "R", $91
	charmap "S", $92
	charmap "T", $93
	charmap "U", $94
	charmap "V", $95
	charmap "W", $96
	charmap "X", $97
	charmap "Y", $98
	charmap "Z", $99

	charmap "(", $9a
	charmap ")", $9b
	charmap ":", $9c
	charmap ";", $9d
	charmap "[", $9e
	charmap "]", $9f

	charmap "a", $a0
	charmap "b", $a1
	charmap "c", $a2
	charmap "d", $a3
	charmap "e", $a4
	charmap "f", $a5
	charmap "g", $a6
	charmap "h", $a7
	charmap "i", $a8
	charmap "j", $a9
	charmap "k", $aa
	charmap "l", $ab
	charmap "m", $ac
	charmap "n", $ad
	charmap "o", $ae
	charmap "p", $af
	charmap "q", $b0
	charmap "r", $b1
	charmap "s", $b2
	charmap "t", $b3
	charmap "u", $b4
	charmap "v", $b5
	charmap "w", $b6
	charmap "x", $b7
	charmap "y", $b8
	charmap "z", $b9

	charmap "é",  $ba
	charmap "'d", $bb
	charmap "'l", $bc
	charmap "'s", $bd
	charmap "'t", $be
	charmap "'v", $bf

; pokered keeps "'r" and "'m" in $e4 and $e5, but PlaceNextChar draws those two
; codes one line above the cursor, as the handakuten and dakuten marks.
	charmap "'r", $c0
	charmap "'m", $c1

	charmap "'",      $e0
	charmap "<PK>",   $e1
	charmap "<MN>",   $e2
	charmap "<PKMN>", $e1, $e2 ; pokered prints "<PK><MN>" for "<PKMN>"
	charmap "-",      $e3

	charmap "?", $e6
	charmap "!", $e7
	charmap ".", $e8

	charmap "▷", $ec
	charmap "▶", $ed
	charmap "▼", $ee
	charmap "♂", $ef
	charmap "¥", $f0
	charmap "×", $f1
	charmap "<DOT>", $f2 ; decimal point; same as "." in English
	charmap "/", $f3
	charmap ",", $f4
	charmap "♀", $f5

	charmap "0", $f6
	charmap "1", $f7
	charmap "2", $f8
	charmap "3", $f9
	charmap "4", $fa
	charmap "5", $fb
	charmap "6", $fc
	charmap "7", $fd
	charmap "8", $fe
	charmap "9", $ff

; Japanese characters the original code still uses as constants. No text uses
; them: the English font draws other glyphs in their tiles.
;
; - PlaceNextChar (home/text.asm) turns the voiced kana codes $05-$48 into a
;   plain kana plus a dakuten or handakuten on the line above.
; - The naming screen (engine/menus/naming_screen.asm) tests for the diacritic
;   tiles and "の".
; - vc/vc_constants.asm names the characters the Virtual Console patch matches.

	charmap "ガ", $05
	charmap "ギ", $06
	charmap "バ", $19
	charmap "ブ", $1b
	charmap "が", $26
	charmap "じ", $2c
	charmap "だ", $30
	charmap "ば", $3a
	charmap "ぶ", $3c
	charmap "パ", $40
	charmap "ぱ", $44

	charmap "カ", $85
	charmap "キ", $86
	charmap "ク", $87
	charmap "コ", $89
	charmap "サ", $8a
	charmap "ト", $93
	charmap "ノ", $98
	charmap "ハ", $99
	charmap "フ", $9b
	charmap "ミ", $9e
	charmap "メ", $a0
	charmap "ル", $a6
	charmap "レ", $a7
	charmap "ン", $ab
	charmap "ッ", $ac
	charmap "い", $b2
	charmap "か", $b6
	charmap "き", $b7
	charmap "く", $b8
	charmap "こ", $ba
	charmap "な", $c5
	charmap "の", $c9
	charmap "は", $ca
	charmap "ふ", $cc
	charmap "ま", $cf
	charmap "リ", $d8
	charmap "わ", $dc
	charmap "ん", $de
	charmap "゜", $e4 ; handakuten
	charmap "゛", $e5 ; dakuten
	charmap "０", $f6
	charmap "１", $f7
