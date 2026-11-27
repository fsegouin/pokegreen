CreditsTextPointers:
; entries correspond to CRED_* constants
	table_width 2
	dw .CredStaff
	dw .CredTajiri
	dw .CredOota
	dw .CredMorimoto
	dw .CredWatanabe
	dw .CredMasuda
	dw .CredNisino
	dw .CredSugimori
	dw .CredNishida
	dw .CredMiyamoto
	dw .CredKawaguchi
	dw .CredIshihara
	dw .CredYamauchi
	dw .CredZinnai
	dw .CredHishida
	dw .CredSakai
	dw .CredYamaguchi
	dw .CredYamamoto
	dw .CredTaniguchi
	dw .CredNonomura
	dw .CredFuziwara
	dw .CredMatsusima
	dw .CredTomisawa
	dw .CredKawamoto
	dw .CredKakei
	dw .CredTsuchiya
	dw .CredNakamura
	dw .CredYuda
	dw .CredMon
	dw .CredDirector
	dw .CredProgrammers
	dw .CredCharDesign
	dw .CredMusic
	dw .CredSoundEffects
	dw .CredGameDesign
	dw .CredMonsterDesign
	dw .CredGameScene
	dw .CredParam
	dw .CredMap
	dw .CredTest
	dw .CredSpecial
	dw .CredProducers
	dw .CredExecutive
	assert_table_length NUM_CRED_STRINGS

.CredStaff:
	db "STAFF@"
.CredTajiri:
	db "SATOSHI TAJIRI@"
.CredOota:
	db "TAKENORI OOTA@"
.CredMorimoto:
	db "SHIGEKI MORIMOTO@"
.CredWatanabe:
	db "TETSUYA WATANABE@"
.CredMasuda:
	db "JUNICHI MASUDA@"
.CredNisino:
	db "KOHJI NISINO@"
.CredSugimori:
	db "KEN SUGIMORI@"
.CredNishida:
	db "ATSUKO NISHIDA@"
.CredMiyamoto:
	db "SHIGERU MIYAMOTO@"
.CredKawaguchi:
	db "TAKASHI KAWAGUCHI@"
.CredIshihara:
	db "TSUNEKAZU ISHIHARA@"
.CredYamauchi:
	db "HIROSHI YAMAUCHI@"
.CredZinnai:
	db "HIROYUKI ZINNAI@"
.CredHishida:
	db "TATSUYA HISHIDA@"
.CredSakai:
	db "YASUHIRO SAKAI@"
.CredYamaguchi:
	db "WATARU YAMAGUCHI@"
.CredYamamoto:
	db "KAZUYUKI YAMAMOTO@"
.CredTaniguchi:
	db "RYOHSUKE TANIGUCHI@"
.CredNonomura:
	db "FUMIHIRO NONOMURA@"
.CredFuziwara:
	db "MOTOFUMI FUZIWARA@"
.CredMatsusima:
	db "KENJI MATSUSIMA@"
.CredTomisawa:
	db "AKIHITO TOMISAWA@"
.CredKawamoto:
	db "HIROSHI KAWAMOTO@"
.CredKakei:
	db "AKIYOSHI KAKEI@"
.CredTsuchiya:
	db "KAZUKI TSUCHIYA@"
.CredNakamura:
	db "TAKEO NAKAMURA@"
.CredYuda:
	db "MASAMITSU YUDA@"
.CredMon:
	db "POCKET MONSTERS@"
.CredDirector:
	db "DIRECTOR@"
.CredProgrammers:
	db "PROGRAMMERS@"
.CredCharDesign:
	db "CHARACTER DESIGN@"
.CredMusic:
	db "MUSIC@"
.CredSoundEffects:
	db "SOUND EFFECTS@"
.CredGameDesign:
	db "GAME DESIGN@"
.CredMonsterDesign:
	db "MONSTER DESIGN@"
.CredGameScene:
	db "GAME SCENARIO@"
.CredParam:
	db "PARAMETRIC DESIGN@"
.CredMap:
	db "MAP DESIGN@"
.CredTest:
	db "PRODUCT TESTING@"
.CredSpecial:
	db "SPECIAL THANKS@"
.CredProducers:
	db "PRODUCERS@"
.CredExecutive:
	db "EXECUTIVE PRODUCER@"

CreditsTextOffsets:
	table_width 1
	db -2
	db -6
	db -6
	db -7
	db -7
	db -6
	db -5
	db -5
	db -6
	db -7
	db -8
	db -8
	db -7
	db -7
	db -7
	db -6
	db -7
	db -8
	db -8
	db -8
	db -7
	db -7
	db -7
	db -7
	db -6
	db -7
	db -6
	db -6
	db -7
	db -3
	db -5
	db -7
	db -2
	db -6
	db -5
	db -6
	db -6
	db -8
	db -4
	db -7
	db -6
	db -4
	db -8
	assert_table_length NUM_CRED_STRINGS
