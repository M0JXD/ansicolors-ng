-- Copyright 2009 Rob Hoelz, 2011 Enrique García Cota, 2026 Jamie Drinkell. See COPYING.
--- Terminal Colors Module for Lua.
--
-- *termcolors* is a simple Lua module for printing to the console in color.
-- It is forked from *ansicolors.lua* to add detection for new terminals that support
-- ANSI codes (e.g. Windows Terminal) or use the `color` command on older Windows systems.
--
-- ## Usage
--
-- ```lua
-- local colors = require('termcolors')
-- print(colors('%{red}hello'))
-- print(colors('%{redbg}hello%{reset}'))
-- print(colors('%{bright red underline}hello'))
-- ```
--
-- The `colors()` function ensures that color attributes are reset at each end of the generated string.
-- If you want to generate complex strings piece-by-piece, use `colors.noReset()`,
-- which works exactly the same but without adding the reset codes at each end of the string.
--
-- ## Testing
--
-- Tests are currently unimplemented. I intend to use Busted or roll my own.
--
-- @module termcolors
local M = {}

--- Detect if ANSI escapes are supported.
-- @return truthy or falsey value whether the environment supports ANSI color sequences.
local function ansiSupport()
	local isWindows = type(package) == 'table' and type(package.config) == 'string' and
		package.config:sub(1, 1) == '\\'
	if isWindows then
		return os.getenv("ANSICON") or os.getenv('WT_SESSION')
	else
		return true
	end
end

--- Detect if Windows "color" command is supported.
-- @return truthy or falsey value whether the environment supports the Windows `color` command.
local function winColorSupport()
	local isWindows = type(package) == 'table' and type(package.config) == 'string' and
		package.config:sub(1, 1) == '\\'
	if isWindows then
		if not (os.getenv("ANSICON") or os.getenv('WT_SESSION')) then
			return true
		end
	end
	return false
end

--- ANSI Color Mode Keys table.
-- @table keys
local keys = {
	reset = 0,
	bright = 1, dim = 2, underline = 4, blink = 5, reverse = 7, hidden = 8,
	black = 30, red = 31, green = 32, yellow = 33, blue = 34, magenta = 35, cyan = 36, white = 37,
	blackbg = 40, redbg = 41, greenbg = 42, yellowbg = 43, bluebg = 44, magentabg = 45, cyanbg = 46,
	whitebg = 47
}

--- Windows Color Command keys table.
-- @table windows_keys
local windows_keys = {
	black = 0,
	blue = 1,
	green = 2,
	aqua = 3,
	red = 4,
	purple = 5,
	yellow = 6,
	white = 7,
	gray = 8,
	light_blue = 9,
	light_green = 'a',
	light_aqua = 'b',
	light_red = 'c',
	light_purple = 'd',
	light_yellow = 'e',
	bright_white = 'f'
}

local escapeString = string.char(27) .. '[%dm'

--- Inserts the escape character to the terminal number.
-- @param number number to insert.
-- @return Escape string with number added.
local function escapeNumber(number)
	return escapeString:format(number)
end

local supported = ansiSupport()

--- Converts key to terminal escape code.
-- @param str key to substitute with escape code.
-- @return String with escape codes substituted.
local function escapeKeys(str)
	if not supported then return "" end

	local buffer = {}
	local number
	for word in str:gmatch("%w+") do
		number = keys[word]
		assert(number, "Unknown key: " .. word)
		table.insert(buffer, escapeNumber(number))
	end

	return table.concat(buffer)
end

--- Replaces %{key} codes.
-- @param str String with %{key} entries to color in.
-- @return String with keys replaced for terminal sequences.
local function replaceCodes(str)
	str = string.gsub(str, "(%%{(.-)})", function(_, str) return escapeKeys(str) end)
	return str
end

--- Apply terminal colors with automatic reset.
-- @param str String with %{key} entries to color in.
-- @return  String with keys replaced for terminal sequences.
local function ansicolors(str)
	str = tostring(str or '')
	return replaceCodes('%{reset}' .. str .. '%{reset}')
end

--- Replaces %{key} codes.
-- @function noReset
-- @param str String with %{key} entries to color in.
-- @return String with keys replaced for terminal sequences.
M.noReset = winColorSupport() and nil or replaceCodes

return
	setmetatable(M, {__call = function(_, str) return ansicolors(str) end})
