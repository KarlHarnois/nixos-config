return function(palette)
	local ui = palette.ui

	return {
		Todo = { fg = ui.base0A, bg = ui.base01 },
		["@comment.todo"] = { link = "Todo" },
		["@comment.warning"] = { link = "DiagnosticWarn" },
		["@comment.error"] = { link = "DiagnosticError" },
		["@markup.strong"] = { bold = true },
		["@markup.italic"] = { italic = true },
		["@markup.strikethrough"] = { fg = ui.base04, strikethrough = true },
		["@markup.heading"] = { fg = ui.base0D },
		["@markup.raw"] = { fg = ui.base09 },
		["@markup.link"] = { fg = ui.base05 },
		["@markup.link.url"] = { fg = ui.base09, underline = true },
		["@markup.link.label"] = { link = "SpecialChar" },
		["@markup.list"] = { fg = ui.base0F },
		["@diff.plus"] = { link = "DiffAdd" },
		["@diff.minus"] = { link = "DiffDelete" },
		["@diff.delta"] = { link = "DiffChange" },
	}
end
