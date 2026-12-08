return function(palette)
	local ui = palette.ui

	return {
		SpellBad = { undercurl = true, sp = ui.base08 },
		SpellLocal = { undercurl = true, sp = ui.base0C },
		SpellCap = { undercurl = true, sp = ui.base0D },
		SpellRare = { undercurl = true, sp = ui.base0E },
		DiagnosticError = { fg = ui.base08 },
		DiagnosticWarn = { fg = ui.base0E },
		DiagnosticInfo = { fg = ui.base0D },
		DiagnosticHint = { fg = ui.base0C },
		DiagnosticUnderlineError = { undercurl = true, sp = ui.base08 },
		DiagnosticUnderlineWarn = { undercurl = true, sp = ui.base0E },
		DiagnosticUnderlineInfo = { undercurl = true, sp = ui.base0D },
		DiagnosticUnderlineHint = { undercurl = true, sp = ui.base0C },
		LspReferenceText = { underline = true, sp = ui.base04 },
		LspReferenceRead = { underline = true, sp = ui.base04 },
		LspReferenceWrite = { underline = true, sp = ui.base04 },
		LspInlayHint = { fg = ui.base03, italic = true },
	}
end
