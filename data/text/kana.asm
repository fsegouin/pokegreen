; The kana grids hold the English alphabets: katakana becomes upper case and
; hiragana lower case. The cells of the dakuten and handakuten keys hold blanks,
; so the code that applies Dakutens and Handakutens is never reached.

HiraganaCharacters:
	db "abcdefghi"
	db "jklmnopqr"
	db "stuvwxyz "
	db "×():;[]<PK><MN>"
	db "-?!♂♀/<DOT>, "
	db "        <ED>"
	db "UPPER CASE@" ; カナ

KatakanaCharacters:
	db "ABCDEFGHI"
	db "JKLMNOPQR"
	db "STUVWXYZ "
	db "×():;[]<PK><MN>"
	db "-?!♂♀/<DOT>, "
	db "        <ED>"
	db "lower case@" ; かな

; The case labels above are as wide as this text was, so nothing follows them.
KanaInputText:
	db "@" ; にゅうりょく
