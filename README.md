# Japanese Pokémon Red and Green

This is a disassembly of ポケットモンスター　赤・緑.

It builds the following ROMs:

- Pocket Monsters - Red Version (J) (V1.0) [S].gb `sha1: 0623ad12f48c259447980d68bd85ddbf8204b2cd`
- Pocket Monsters - Green Version (J) (V1.0) [S].gb `sha1: 82c0eef40a5e2423699d9fd8ba15dfaa8b51d196`
- Pocket Monsters - Red Version (J) (V1.1) [S].gb `sha1: ef74c79cded14204ac79e77f4964d9cb25003120`
- Pocket Monsters - Green Version (J) (V1.1) [S].gb `sha1: 4b97cd44aa3f0dd290bfe7b3ac17b7bd8270897b`
- DMGAPAJ1.B90.patch `sha1: df7aabbfdaffd2d257c526cec20c279974526791`
- DMGAPBJ1.B91.patch `sha1: d1ffec642f924ef1b8a7e05c05f1e5c5becf700d`

To set up the repository, see [**INSTALL.md**](INSTALL.md).

## English translation (`english` branch)

This branch translates the Japanese game into English while keeping its own code, so its bugs and quirks stay intact. Because the text changes, the ROMs built from this branch no longer match the hashes above, and `make compare` fails. The `master` branch keeps building the original ROMs byte for byte.

### Translation rules

- **Text source:** strings come from [**pokered**][pokered]'s English text wherever a Japanese string has a counterpart there. Strings that differ in Red and Green, or that have no counterpart, are translated from the Japanese.
- **Original name lengths:** every name keeps the length the Japanese game stores and displays, so RAM, save data and memory glitches behave as in the original. Most English names are therefore abbreviated, and the Japanese original sits next to each one as a comment. Dialogue is not limited and uses full names.

  | Names | Letters | Limited by | Example |
  | --- | --- | --- | --- |
  | Pokémon, nicknames, player, rival | 5 | 5-byte name storage | `BULBA`, `CHMLN` |
  | Moves | 7 | move menu width | `THNDBLT` |
  | Items | 8 | item list width | `ULTRBALL` |
  | Trainer classes | 10 | `TRAINER_NAME_LENGTH` | `BUGCATCHER` |
  | Places | 9 (8 for Fly destinations) | town map name area, Fly screen arrows | `LAVENDER`, `VERMIL.`, `R.TUNNEL` |
  | Types | 4 | battle and status screen slots | `FGHT`, `ELEC` |

  Like the Japanese names, places drop "Town" and "City" (`PALLET`). The default names follow Green: the player is offered GREEN, GARY and JOHN, the rival RED, ASH and JACK.
- **Fixed layouts stay fixed:** menu labels and other strings printed at fixed positions keep the Japanese width, since the code sizes boxes, cursors and cleared areas around them.
- **Original behaviour stays:** quirks of the Japanese code are kept even where the US release changed them. For example, prices print the currency sign after the amount (`500¥`).

### Technical changes

- **Font:** `gfx/font/font.png` takes its letters from pokered, while the digits, symbols and text box borders stay Japanese. `'r` and `'m` use tiles `$c0` and `$c1`, because the text engine draws codes `$e4` and `$e5` one line higher, as the handakuten and dakuten marks.
- **Charmap:** `constants/charmap.asm` maps pokered's character names (including `<PKMN>`, `<DOT>`, `<COLON>`, `<to>` and the bold letters), so pokered's strings can be used as is. The only Japanese characters left are the ones the original code uses as constants: the dakuten logic of the text engine, the naming screen and the Virtual Console patch constants.
- **Leftover bytes:** the unused bytes the original ROM had at the end of most banks (`garbage.asm`) are removed to make room.
- **Cartridge:** the ROM uses an MBC3 mapper instead of MBC1, as the US release does, so it can grow past 512 KB. English text takes about twice the bytes of the kana it replaces.
- **Far text:** the text engine gains the US release's `text_far` command (`TX_FAR`, `$17`), so text can live in a different bank from the script that prints it. Dialogue moves out of the full map and engine banks into `text/<MapName>.asm` and `text/engine/<area>.asm`, included by `text.asm`, as in pokered.
- **Relocated sections:** move names, trainer class names and the in-game trade code no longer fit their original banks with English text, so the linker places them freely. All their readers switch banks with `BANK()`, so behaviour is unchanged.
- **Bugs that read text bytes:** two original bugs depend on the bytes of Japanese text, and both keep those exact bytes. `HoFPrintTextAndDelay` falls through into the text that follows it and runs it as code, so the 8 bytes it ran in Japanese are now written out as instructions before the English text. The Vermilion Gym trash can puzzle reads past its table into what was Japanese text, so those 15 bytes stay at the same offsets (`GymTrashCanUnderflowBytes`).
- **Trainer card:** `gfx/trainer_card/trainer_card_font.png` keeps the Japanese card's gym leader names, which have 16 pixels each, as 4-letter names in a 3x5 pixel font (`BRCK`, `MSTY`, ...), and its badge label reads `BADGES`.
- **Fly screen:** the destination names are padded to 8 tiles. The screen leaves 8 columns before its arrows and only clears the columns the shorter Japanese names needed, so padding lets each name fully overwrite the previous one.
- **Pokédex:** the entries are translated from Green's own Pokédex, not the US one, and keep the metric heights and weights. The Pokédex code and its entries moved to their own section so the English text fits.
- **Status screen:** the battle font's `ど` tile, no longer used, now holds pokered's narrow `to` for "LEVEL UP to <level>".
- **Built-in words:** the text engine's built-in strings print `POKé`, `PC`, `TM`, `ROCKET` and `Enemy `, as in the US release. `<TRAINER>` prints `TRNR`: dialogue spells the word out, and the code's only remaining use is the in-game trades' original trainer name, which has 5 tiles on the status screen. The stored byte is unchanged, since it also lands in `wGrassRate`.

## Credits

The whole repository structure, most ASM files, tools and build scripts originate from pret [**pokered**][pokered].

## See also

- [**Symbols**][symbols]
- **Wiki** (WIP)

[pokered]: https://github.com/pret/pokered
[symbols]: https://github.com/Narishma-gb/pokegreen/tree/symbols
