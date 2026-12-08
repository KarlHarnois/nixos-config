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

local background = brightened(ui.base00)
local bar = brightened(ui.base02)
local text = brightened(ui.base05)

local function mode(accent)
	return {
		a = { bg = accent, fg = background, gui = "bold" },
		b = { bg = background, fg = accent },
		c = { bg = bar, fg = text },
	}
end

local theme = {
	normal = mode(brightened(ui.base05)),
	insert = mode(brightened(ui.base0B)),
	replace = mode(brightened(ui.base09)),
	visual = mode(brightened(ui.base0C)),
	command = mode(brightened(ui.base08)),
}

theme.terminal = theme.command
theme.inactive = theme.normal

return theme
