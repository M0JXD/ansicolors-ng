# Termcolors

Terminal Colors Module for Lua.


*termcolors* is a simple Lua module for printing to the console in color.
It is forked from *ansicolors.lua* to add detection for new terminals that support
ANSI codes (e.g. Windows Terminal) or use the `color` command on older Windows systems.

## Usage

```lua
local colors = require('termcolors')
print(colors('%{red}hello'))
print(colors('%{redbg}hello%{reset}'))
print(colors('%{bright red underline}hello'))
```

The `colors()` function ensures that color attributes are reset at each end of the generated string.
If you want to generate complex strings piece-by-piece, use `colors.noReset()`,
which works exactly the same but without adding the reset codes at each end of the string.

## Testing

Tests are currently unimplemented. I intend to use Busted or roll my own.


<a id="termcolors.keys"></a>
## `termcolors.keys`

ANSI Color Mode Keys table.

Fields:
- `reset`: 
- `bright`: 
- `dim`: 
- `underline`: 
- `blink`: 
- `reverse`: 
- `hidden`: 
- `black`: 
- `red`: 
- `green`: 
- `yellow`: 
- `blue`: 
- `magenta`: 
- `cyan`: 
- `white`: 
- `blackbg`: 
- `redbg`: 
- `greenbg`: 
- `yellowbg`: 
- `bluebg`: 
- `magentabg`: 
- `cyanbg`: 
- `whitebg`: 

<a id="termcolors.noReset"></a>
## `termcolors.noReset`(*str*)

Replaces %{key} codes.

Parameters:
- *str*:  String with %{key} entries to color in.

Returns: String with keys replaced for terminal sequences.

<a id="termcolors.windows_keys"></a>
## `termcolors.windows_keys`

Windows Color Command keys table.

Fields:
- `black`: 
- `blue`: 
- `green`: 
- `aqua`: 
- `red`: 
- `purple`: 
- `yellow`: 
- `white`: 
- `gray`: 
- `light_blue`: 
- `light_green`: 
- `light_aqua`: 
- `light_red`: 
- `light_purple`: 
- `light_yellow`: 
- `bright_white`: 



