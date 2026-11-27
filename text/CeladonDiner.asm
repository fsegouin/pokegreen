SECTION "Text CeladonDiner", ROMX

_CeladonDinerCookText::
	text "Hi!"

	para "Sorry, we're full"
	line "of regulars!"
	done

_CeladonDinerMiddleAgedWomanText::
	text "My #MON are"
	line "weak, so I often"
	cont "buy medicine at"
	cont "the DEPT. STORE."
	done

_CeladonDinerMiddleAgedManText::
	text "Psst! There's a"
	line "basement under"
	cont "the GAME CORNER."
	done

_CeladonDinerFisherText::
	text "Munch..."

	para "The man at that"
	line "table lost it all"
	cont "at the slots."
	done

_CeladonDinerGymGuideImFlatOutBustedText::
	text "Go ahead! Laugh!"

	para "I'm flat out"
	line "busted!"

	para "No more slots for"
	line "me! I'm going"
	cont "straight!"

	para "Here! I won't be"
	line "needing this any-"
	cont "more!"
	prompt

_CeladonDinerGymGuideReceivedCoinCaseText::
	text "<PLAYER> received"
	line "a @"
	text_ram wStringBuffer
	text "!@"
	sound_get_key_item
	text_end

_CeladonDinerGymGuideCoinCaseNoRoomText::
	text "Make room for"
	line "this!"
	done

_CeladonDinerGymGuideWinItBackText::
	text "I always thought"
	line "I was going to"
	cont "win it back..."
	done
