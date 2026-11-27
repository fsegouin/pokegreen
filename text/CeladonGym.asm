SECTION "Text CeladonGym", ROMX

_CeladonGymErikaPreBattleText::
	text "Hello. Lovely"
	line "weather isn't it?"
	cont "It's so pleasant."

	para "...Oh dear..."
	line "I must have dozed"
	cont "off. Welcome."

	para "My name is ERIKA."
	line "I am the LEADER"
	cont "of CELADON GYM."

	para "I teach the art of"
	line "flower arranging."
	cont "My #MON are of"
	cont "the grass-type."

	para "Oh, I'm sorry, I"
	line "had no idea that"
	cont "you wished to"
	cont "challenge me."

	para "Very well, but I"
	line "shall not lose."
	done

_CeladonGymErikaReceivedRainbowBadgeText::
	text "Oh!"
	line "I concede defeat."

	para "You are remarkably"
	line "strong."

	para "I must confer you"
	line "the RAINBOWBADGE."
	prompt

_CeladonGymErikaPostBattleAdviceText::
	text "You are cataloging"
	line "#MON? I must"
	cont "say I'm impressed."

	para "I would never"
	line "collect #MON"
	cont "if they were"
	cont "unattractive."
	done

_CeladonGymRainbowBadgeInfoText::
	text "The RAINBOWBADGE"
	line "will make #MON"
	cont "up to L50 obey."

	para "It also allows"
	line "#MON to use"
	cont "STRENGTH in and"
	cont "out of battle."

	para "Please also take"
	line "this with you."
	done

_CeladonGymReceivedTM21Text::
	text "<PLAYER> received"
	line "@"
	text_ram wStringBuffer
	text "!@"
	sound_get_item_1
	text_start

	para "TM21 contains"
	line "MEGA DRAIN."

	para "Half the damage"
	line "it inflicts is"
	cont "drained to heal"
	cont "your #MON!"
	done

_CeladonGymTM21NoRoomText::
	text "You should make"
	line "room for this."
	done

_CeladonGymCooltrainerF1BattleText::
	text "Hey!"

	para "You are not"
	line "allowed in here!"
	done

_CeladonGymCooltrainerF1EndBattleText::
	text "You're"
	line "too rough!"
	prompt

_CeladonGymCooltrainerF1AfterBattleText::
	text "Bleaah!"
	line "I hope ERIKA"
	cont "wipes you out!"
	done

_CeladonGymBeauty1BattleText::
	text "I was getting"
	line "bored."
	done

_CeladonGymBeauty1EndBattleText::
	text "My"
	line "makeup!"
	prompt

_CeladonGymBeauty1AfterBattleText::
	text "Grass-type #MON"
	line "are tough against"
	cont "the water-type!"

	para "They also have an"
	line "edge on rock and"
	cont "ground #MON!"
	done

_CeladonGymCooltrainerF2BattleText::
	text "Aren't you the"
	line "peeping Tom?"
	done

_CeladonGymCooltrainerF2EndBattleText::
	text "I'm"
	line "in shock!"
	prompt

_CeladonGymCooltrainerF2AfterBattleText::
	text "Oh, you weren't"
	line "peeping? We get a"
	cont "lot of gawkers!"
	done

_CeladonGymBeauty2BattleText::
	text "Look at my grass"
	line "#MON!"

	para "They're so easy"
	line "to raise!"
	done

_CeladonGymBeauty2EndBattleText::
	text "No!"
	prompt

_CeladonGymBeauty2AfterBattleText::
	text "We only use grass-"
	line "type #MON at"
	cont "our GYM!"

	para "We also use them"
	line "for making flower"
	cont "arrangements!"
	done

_CeladonGymCooltrainerF3BattleText::
	text "Don't bring any"
	line "bugs or fire"
	cont "#MON in here!"
	done

_CeladonGymCooltrainerF3EndBattleText::
	text "Oh!"
	line "You!"
	prompt

_CeladonGymCooltrainerF3AfterBattleText::
	text "Our LEADER, ERIKA,"
	line "might be quiet,"
	cont "but she's also"
	cont "very skilled!"
	done

_CeladonGymBeauty3BattleText::
	text "Pleased to meet"
	line "you. My hobby is"
	cont "#MON training."
	done

_CeladonGymBeauty3EndBattleText::
	text "Oh!"
	line "Splendid!"
	prompt

_CeladonGymBeauty3AfterBattleText::
	text "I have a blind"
	line "date coming up."
	cont "I have to learn"
	cont "to be polite."
	done

_CeladonGymCooltrainerF4BattleText::
	text "Welcome to"
	line "CELADON GYM!"

	para "You better not"
	line "underestimate"
	cont "girl power!"
	done

_CeladonGymCooltrainerF4EndBattleText::
	text "Oh!"
	line "Beaten!"
	prompt

_CeladonGymCooltrainerF4AfterBattleText::
	text "I didn't bring my"
	line "best #MON!"

	para "Wait 'til next"
	line "time!"
	done
