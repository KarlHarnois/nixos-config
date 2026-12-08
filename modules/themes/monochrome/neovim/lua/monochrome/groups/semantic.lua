return function()
	return {
		["@lsp.type.enum"] = { link = "@type" },
		["@lsp.type.keyword"] = { link = "@keyword" },
		["@lsp.type.interface"] = { link = "@type" },
		["@lsp.type.namespace"] = { link = "@module" },
		["@lsp.type.parameter"] = { link = "@variable.parameter" },
		["@lsp.type.class"] = { link = "@function" },
		["@lsp.type.property"] = {},
		["@lsp.type.variable"] = {},
		["@lsp.typemod.method.defaultLibrary"] = { link = "@function.builtin" },
		["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
		["@lsp.typemod.operator.injected"] = { link = "@operator" },
		["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" },
		["@lsp.typemod.string.injected"] = { link = "@string" },
		["@lsp.typemod.variable.injected"] = { link = "@variable" },
	}
end
