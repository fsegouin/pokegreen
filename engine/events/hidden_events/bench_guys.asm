PrintBenchGuyText:
	call EnableAutoTextBoxDrawing
	ld hl, BenchGuyTextPointers
	ld a, [wCurMap]
	ld b, a
.loop
	ld a, [hli]
	cp -1
	ret z
	cp b
	jr z, .match
	inc hl
	inc hl
	jr .loop
.match
	ld a, [hli]
	ld b, a
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp b

	; bug: an 'inc hl' instruction is needed before looping back. When trying to
	; talk to a bench guy from above, this Sprite Facing test will fail, and the
	; next loop iteration will be misaligned within BenchGuyTextPointers table.
	; As a result, the routine will miss the terminator byte, and continue to
	; process data beyond the table boundary.
	; It seems that it will only return after starting to read data from VRAM
	; (According to Pan Docs, during PPU mode 3, reads return garbage value,
	; usually $FF).
	jr nz, .loop ; player isn't facing the bench guy
	ld a, [hl]
	jp PrintPredefTextID

INCLUDE "data/events/bench_guys.asm"

ViridianCityPokecenterBenchGuyText::
	text_far _ViridianCityPokecenterBenchGuyText
	text_end

PewterCityPokecenterBenchGuyText::
	text_far _PewterCityPokecenterBenchGuyText
	text_end

CeruleanCityPokecenterBenchGuyText::
	text_far _CeruleanCityPokecenterBenchGuyText
	text_end

LavenderCityPokecenterBenchGuyText::
	text_far _LavenderCityPokecenterBenchGuyText
	text_end

MtMoonPokecenterBenchGuyText::
	text_far _MtMoonPokecenterBenchGuyText
	text_end

RockTunnelPokecenterBenchGuyText::
	text_far _RockTunnelPokecenterBenchGuyText
	text_end

SafariZoneWestRestHouseStoolText::
	text_far _SafariZoneWestRestHouseStoolText
	text_end

SafariZoneEastRestHouseStoolText::
	text_far _SafariZoneEastRestHouseStoolText
	text_end

SafariZoneNorthRestHouseStoolText::
	text_far _SafariZoneNorthRestHouseStoolText
	text_end

VermilionCityPokecenterBenchGuyText::
	text_far _VermilionCityPokecenterBenchGuyText
	text_end

CeladonCityPokecenterBenchGuyText::
	text_far _CeladonCityPokecenterBenchGuyText
	text_end

FuchsiaCityPokecenterBenchGuyText::
	text_far _FuchsiaCityPokecenterBenchGuyText
	text_end

CinnabarIslandPokecenterBenchGuyText::
	text_far _CinnabarIslandPokecenterBenchGuyText
	text_end

SaffronCityPokecenterBenchGuyText::
	text_asm
	CheckEvent EVENT_BEAT_SILPH_CO_GIOVANNI
	ld hl, SaffronCityPokecenterBenchGuyText2
	jr nz, .printText
	ld hl, SaffronCityPokecenterBenchGuyText1
.printText
	call PrintText
	jp TextScriptEnd

SaffronCityPokecenterBenchGuyText1:
	text_far _SaffronCityPokecenterBenchGuyText1
	text_end

SaffronCityPokecenterBenchGuyText2:
	text_far _SaffronCityPokecenterBenchGuyText2
	text_end

CeladonCityHotelText::
	text_far _CeladonCityHotelText
	text_end
