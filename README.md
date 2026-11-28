# ansicolors

ANSI Escape Terminal Colors for Lua.


*ansicolors.lua* is a simple Lua module for printing to the console in color.
This is a fork to add detection for new terminals that support ANSI codes (e.g. Windows Terminal).

## Usage

```lua
local colors = require('ansicolors')
print(colors('%{red}hello'))
print(colors('%{redbg}hello%{reset}'))
print(colors('%{bright red underline}hello'))
```

The `colors()` function ensures that color attributes are reset at each end of the generated string.
If you want to generate complex strings piece-by-piece, use `colors.noReset()`,
which works exactly the same but without adding the reset codes at each end of the string.

## Testing

Tests are currently unimplemented. I intend to use Busted or roll my own.


<a id="ansicolors.__call"></a>
## `ansicolors.__call`(*str*)

Apply terminal colors with automatic reset (*__call* metamethod).

Parameters:
- *str*:  String with %{key} entries to color in.

Returns: String with keys replaced for terminal sequences.

<a id="ansicolors.keys"></a>
## `ansicolors.keys`

ANSI Keys.

Fields:
- `reset`: Reset any previously applied colors.
- `bright`: Make foreground color bright (bold).
- `dim`: Make foreground color dim.
- `underline`: Underline text.
- `blink`: Make text blink.
- `reverse`: Reverse foreground and background.
- `hidden`: Make text hidden.
- `black`: Set foreground to black.
- `red`: Set foreground to red.
- `green`: Set foreground to green.
- `yellow`: Set foreground to yellow.
- `blue`: Set foreground to blue.
- `magenta`: Set foreground to magenta.
- `cyan`: Set foreground to cyan.
- `white`: Set foreground to white.
- `blackbg`: Set background to black.
- `redbg`: Set background to red.
- `greenbg`: Set background to green.
- `yellowbg`: Set background to yellow.
- `bluebg`: Set background to blue.
- `magentabg`: Set background to magenta.
- `cyanbg`: Set background to cyan.
- `whitebg`: Set background to white.

<a id="ansicolors.noReset"></a>
## `ansicolors.noReset`(*str*)

Replaces %{key} codes.

Parameters:
- *str*:  String with %{key} entries to color in.

Returns: String with keys replaced for terminal sequences.



