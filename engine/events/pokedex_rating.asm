DisplayDexRating:
	ld hl, wPokedexSeen
	ld b, wPokedexSeenEnd - wPokedexSeen
	call CountSetBits
	ld a, [wNumSetBits]
	ldh [hDexRatingNumMonsSeen], a
	ld hl, wPokedexOwned
	ld b, wPokedexOwnedEnd - wPokedexOwned
	call CountSetBits
	ld a, [wNumSetBits]
	ldh [hDexRatingNumMonsOwned], a
	ld hl, DexRatingsTable
.findRating
	ld a, [hli]
	ld b, a
	ldh a, [hDexRatingNumMonsOwned]
	cp b
	jr c, .foundRating
	inc hl
	inc hl
	jr .findRating
.foundRating
	ld a, [hli]
	ld h, [hl]
	ld l, a ; load text pointer into hl
	CheckAndResetEventA EVENT_HALL_OF_FAME_DEX_RATING
	jr nz, .hallOfFame
	push hl
	ld hl, DexCompletionText
	call PrintText
	pop hl
	call PrintText
	farcall PlayPokedexRatingSfx
	jp WaitForTextScrollButtonPress
.hallOfFame
	ld de, wDexRatingNumMonsSeen
	ldh a, [hDexRatingNumMonsSeen]
	ld [de], a
	inc de
	ldh a, [hDexRatingNumMonsOwned]
	ld [de], a
	inc de
.copyRatingTextLoop
	ld a, [hli]
	cp '<DONE>'
	jr z, .doneCopying
	ld [de], a
	inc de
	jr .copyRatingTextLoop
.doneCopying
	ld [de], a
	ret

DexCompletionText:
	text_far _DexCompletionText
	text_end

; The Hall of Fame copies a rating text to wDexRatingText up to its first
; <DONE> byte, so each rating keeps a <DONE> byte after its text_far, and its
; pointer must not contain one.
MACRO dex_rating_text
	text_far \1
	text_end
	done
	ASSERT LOW(\1) != '<DONE>' && HIGH(\1) != '<DONE>' && BANK(\1) != '<DONE>', \
		"\1 has a <DONE> byte in its far pointer"
ENDM

DexRatingsTable:
	dbw 10, DexRatingText_Own0To9
	dbw 20, DexRatingText_Own10To19
	dbw 30, DexRatingText_Own20To29
	dbw 40, DexRatingText_Own30To39
	dbw 50, DexRatingText_Own40To49
	dbw 60, DexRatingText_Own50To59
	dbw 70, DexRatingText_Own60To69
	dbw 80, DexRatingText_Own70To79
	dbw 90, DexRatingText_Own80To89
	dbw 100, DexRatingText_Own90To99
	dbw 110, DexRatingText_Own100To109
	dbw 120, DexRatingText_Own110To119
	dbw 130, DexRatingText_Own120To129
	dbw 140, DexRatingText_Own130To139
	dbw 150, DexRatingText_Own140To149
	dbw NUM_POKEMON + 1, DexRatingText_Own150To151

DexRatingText_Own0To9:
	dex_rating_text _DexRatingText_Own0To9

DexRatingText_Own10To19:
	dex_rating_text _DexRatingText_Own10To19

DexRatingText_Own20To29:
	dex_rating_text _DexRatingText_Own20To29

DexRatingText_Own30To39:
	dex_rating_text _DexRatingText_Own30To39

DexRatingText_Own40To49:
	dex_rating_text _DexRatingText_Own40To49

DexRatingText_Own50To59:
	dex_rating_text _DexRatingText_Own50To59

DexRatingText_Own60To69:
	dex_rating_text _DexRatingText_Own60To69

DexRatingText_Own70To79:
	dex_rating_text _DexRatingText_Own70To79

DexRatingText_Own80To89:
	dex_rating_text _DexRatingText_Own80To89

DexRatingText_Own90To99:
	dex_rating_text _DexRatingText_Own90To99

DexRatingText_Own100To109:
	dex_rating_text _DexRatingText_Own100To109

DexRatingText_Own110To119:
	dex_rating_text _DexRatingText_Own110To119

DexRatingText_Own120To129:
	dex_rating_text _DexRatingText_Own120To129

DexRatingText_Own130To139:
	dex_rating_text _DexRatingText_Own130To139

DexRatingText_Own140To149:
	dex_rating_text _DexRatingText_Own140To149

DexRatingText_Own150To151:
	dex_rating_text _DexRatingText_Own150To151
