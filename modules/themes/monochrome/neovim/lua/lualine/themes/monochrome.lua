local ui = require("monochrome").palette().ui

local LUALINE_AUTO_BRIGHTENING = 0.1

local function brightened(hex)
	local channels = { hex:match("^#(%x%x)(%x%x)(%x%x)$") }
	local lighter = vim.tbl_map(function(channel)
		local value = tonumber(channel, 16)
		return math.floor(math.min(value + value * LUALINE_AUTO_BRIGHTENING, 255))
	end, channels)
	return string.format("#%02x%02x%02x", lighter[1], lighter[2], lighter[3])
end

local background = "#000000"
local highlight = ui.base07

local function mode(accent)
	return {
		a = { bg = accent, fg = background, gui = "bold" },
		b = { bg = background, fg = accent },
		c = { bg = background, fg = highlight },
	}
end

local quiet = {
	a = { bg = brightened(ui.base02), fg = brightened(ui.base08), gui = "bold" },
	b = { bg = background, fg = brightened(ui.base03) },
	c = { bg = background, fg = highlight },
}

local theme = {
	normal = quiet,
	insert = mode(highlight),
	replace = mode(brightened(ui.base09)),
	visual = mode(highlight),
	command = mode(brightened(ui.base08)),
}

theme.terminal = theme.command
theme.inactive = theme.normal

return theme
