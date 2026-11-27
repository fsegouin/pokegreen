SECTION "Text engine/link", ROMX

_CableClubNPCAreaReservedFor2FriendsLinkedByCableText::
	text "This area is"
	line "reserved for 2"
	cont "friends who are"
	cont "linked by cable."
	done

_CableClubNPCWelcomeText::
	text "Welcome to the"
	line "Cable Club!"
	done

_CableClubNPCPleaseApplyHereHaveToSaveText::
	text "Please apply here."

	para "Before opening"
	line "the link, we have"
	cont "to save the game."
	done

_CableClubNPCPleaseWaitText::
	text "Please wait.@"
	text_end

_CableClubNPCLinkClosedBecauseOfInactivityText::
	vc_patch Change_link_closed_inactivity_message
IF DEF(_RED_VC) || DEF(_GREEN_VC)
	text "Please come again!"
	done
	text_start
	db   "osed because of"
	cont "inactivity."
ELSE
	text "The link has been"
	line "closed because of"
	cont "inactivity."
ENDC
	vc_patch_end

	para "Please contact"
	line "your friend and"
	cont "come again!"
	done

_CableClubNPCPleaseComeAgainText::
	text "Please come again!"
	done

_CableClubNPCMakingPreparationsText::
	text "We're making"
	line "preparations."
	done

IF DEF(_REV0)
_DataCorruptedText::
	text_ram wStringBuffer
	text " data is"
	line "corrupted!"
	_cnt "Turn off the power"
	scrl "and try again."
	done
ENDC

_WillBeTradedText::
	text_ram wNameOfPlayerMonToBeTraded
	text " and @"
	text_ram wNameBuffer
	text_start
	line "will be traded."
	done
