local Palette = {}

local function channels(hex)
	local red, green, blue = hex:match("^#(%x%x)(%x%x)(%x%x)$")
	assert(red, "monochrome: invalid hex color " .. tostring(hex))
	return { tonumber(red, 16), tonumber(green, 16), tonumber(blue, 16) }
end

local function toward(from, to, amount)
	return math.floor(from + (to - from) * amount)
end

function Palette.from(colors)
	local background = channels(colors.ui.base00)

	local function faded(hex, amount)
		local color = channels(hex)
		return string.format(
			"#%02x%02x%02x",
			toward(color[1], background[1], amount),
			toward(color[2], background[2], amount),
			toward(color[3], background[3], amount)
		)
	end

	return { ui = colors.ui, code = colors.code, faded = faded }
end

return Palette
