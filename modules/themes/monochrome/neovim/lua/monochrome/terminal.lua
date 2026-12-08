local ANSI_SLOTS = {
	"base00",
	"base08",
	"base0B",
	"base0A",
	"base0D",
	"base0E",
	"base0C",
	"base05",
	"base03",
	"base08",
	"base0B",
	"base0A",
	"base0D",
	"base0E",
	"base0C",
	"base07",
}

local terminal = {}

function terminal.apply(palette)
	for index, slot in ipairs(ANSI_SLOTS) do
		vim.g["terminal_color_" .. (index - 1)] = palette.ui[slot]
	end
end

return terminal
