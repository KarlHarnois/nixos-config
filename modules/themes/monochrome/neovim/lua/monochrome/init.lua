local Palette = require("monochrome.palette")
local terminal = require("monochrome.terminal")

local NAME = "monochrome"

local GROUP_MODULES = {
	"editor",
	"diff",
	"diagnostics",
	"completion",
	"syntax",
	"treesitter",
	"languages",
	"semantic",
	"markup",
}

local Monochrome = {}

local palette

local function reset_highlighting()
	vim.cmd("highlight clear")
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end
end

local function set_groups(groups)
	for name, attributes in pairs(groups) do
		vim.api.nvim_set_hl(0, name, attributes)
	end
end

function Monochrome.setup(colors)
	palette = Palette.from(colors)
	vim.cmd.colorscheme(NAME)
end

function Monochrome.palette()
	return palette
end

function Monochrome.load()
	assert(palette, "monochrome: call setup with the ui and code colors before loading the colorscheme")
	reset_highlighting()
	vim.o.termguicolors = true
	vim.g.colors_name = NAME
	for _, module in ipairs(GROUP_MODULES) do
		set_groups(require("monochrome.groups." .. module)(palette))
	end
	terminal.apply(palette)
end

return Monochrome
