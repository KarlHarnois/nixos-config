local GITHUB_DARK_CODE = {
	text = "#f0f6fc",
	comment = "#9198a1",
	keyword = "#ff7b72",
	func = "#d2a8ff",
	constant = "#79c0ff",
	string = "#a5d6ff",
	variable = "#ffa657",
	tag = "#7ee787",
}

local Palette = {}

local function channels(hex)
	local red, green, blue = hex:match("^#(%x%x)(%x%x)(%x%x)$")
	assert(red, "monochrome: invalid hex color " .. tostring(hex))
	return { tonumber(red, 16), tonumber(green, 16), tonumber(blue, 16) }
end

local function toward(from, to, amount)
	return math.floor(from + (to - from) * amount)
end

function Palette.from(base16)
	local background = channels(base16.base00)

	local function faded(hex, amount)
		local color = channels(hex)
		return string.format(
			"#%02x%02x%02x",
			toward(color[1], background[1], amount),
			toward(color[2], background[2], amount),
			toward(color[3], background[3], amount)
		)
	end

	return { ui = base16, code = GITHUB_DARK_CODE, faded = faded }
end

return Palette
