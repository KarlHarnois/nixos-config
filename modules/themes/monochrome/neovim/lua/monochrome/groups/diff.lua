return function(palette)
	local ui = palette.ui
	local faded = palette.faded

	return {
		DiffAdd = { bg = faded(ui.base0B, 0.85) },
		DiffChange = { bg = faded(ui.base01, 0.2) },
		DiffDelete = { bg = faded(ui.base08, 0.9) },
		DiffText = { bg = faded(ui.base09, 0.8) },
		DiffTextAdd = { bg = faded(ui.base0B, 0.9) },
		DiffAdded = { fg = ui.base0B, bg = ui.base00 },
		DiffFile = { fg = ui.base08, bg = ui.base00 },
		DiffNewFile = { fg = ui.base0B, bg = ui.base00 },
		DiffLine = { fg = ui.base0D, bg = ui.base00 },
		DiffRemoved = { fg = ui.base08, bg = ui.base00 },
		gitcommitOverflow = { fg = ui.base08 },
		gitcommitSummary = { fg = ui.base0B },
		gitcommitComment = { fg = ui.base03 },
		gitcommitUntracked = { fg = ui.base03 },
		gitcommitDiscarded = { fg = ui.base03 },
		gitcommitSelected = { fg = ui.base03 },
		gitcommitHeader = { fg = ui.base0E },
		gitcommitSelectedType = { fg = ui.base0D },
		gitcommitUnmergedType = { fg = ui.base0D },
		gitcommitDiscardedType = { fg = ui.base0D },
		gitcommitBranch = { fg = ui.base09, bold = true },
		gitcommitUntrackedFile = { fg = ui.base0A },
		gitcommitUnmergedFile = { fg = ui.base08, bold = true },
		gitcommitDiscardedFile = { fg = ui.base08, bold = true },
		gitcommitSelectedFile = { fg = ui.base0B, bold = true },
		GitGutterAdd = { fg = ui.base0B, bg = ui.base00 },
		GitGutterChange = { fg = ui.base0D, bg = ui.base00 },
		GitGutterDelete = { fg = ui.base08, bg = ui.base00 },
		GitGutterChangeDelete = { fg = ui.base0E, bg = ui.base00 },
	}
end
