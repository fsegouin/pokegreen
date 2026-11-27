SECTION "Text FuchsiaGoodRodHouse", ROMX

_FuchsiaGoodRodHouseFishingGuruText::
	text "I'm the FISHING"
	line "GURU's older"
	cont "brother!"

	para "I simply Looove"
	line "fishing!"

	para "Do you like to"
	line "fish?"
	done

_FuchsiaGoodRodHouseFishingGuruReceivedGoodRodText::
	text "Grand! I like"
	line "your style!"

	para "Take this and"
	line "fish, young one!"

	para "<PLAYER> received"
	line "a @"
	text_ram wStringBuffer
	text "!@"
	sound_get_item_1
	text_end

_FuchsiaGoodRodHouseFishingGuruUnusedText::
	para "Fishing is a"
	line "man's romance!"

	para "An OLD ROD only"
	line "catches MAGIKARP,"
	line "but with this"
	line "GOOD ROD, you can"
	line "catch better ones!"
	done

_FuchsiaGoodRodHouseFishingGuruThatsSoDisappointingText::
	text "Oh... That's so"
	line "disappointing..."
	done

_FuchsiaGoodRodHouseFishingGuruHowAreTheFishText::
	text "Hello there,"
	line "<PLAYER>!"

	para "How are the fish"
	line "biting?"
	done

_FuchsiaGoodRodHouseFishingGuruNoRoomText::
	text "Oh no!"

	para "You have no room"
	line "for my gift!"
	done
