local wezterm = require("wezterm")
local M = {}

local COLOR_FILES = {
	"kanagawa-dragon.toml",
	"kanagawa-lotus.toml",
	"kanagawa-wave.toml",
}

local function load_schemes()
	local schemes = {}
	for _, file in ipairs(COLOR_FILES) do
		local colors, metadata = wezterm.color.load_scheme(wezterm.config_dir .. "/colors/" .. file)
		schemes[metadata.name] = colors
	end
	return schemes
end

local function font(weight, italic)
	local style = italic and "Italic" or "Normal"
	return wezterm.font_with_fallback({
		{ family = "OpenMono", weight = weight, stretch = "ExtraCondensed", style = style },
		{ family = "OpenMono Nerd", weight = weight, style = style },
	})
end

function M.apply(config)
	config.color_schemes = load_schemes()
	config.color_scheme = "Kanagawa Dragon"

	config.window_decorations = "RESIZE"
	config.font = font("Regular", false)
	config.font_rules = {
		{ intensity = "Bold", italic = false, font = font("Bold", false) },
		{ intensity = "Bold", italic = true, font = font("Bold", true) },
	}
	config.font_size = 15
	config.warn_about_missing_glyphs = false

	config.enable_tab_bar = true
	config.tab_bar_at_bottom = true
	config.use_fancy_tab_bar = false
	config.tab_max_width = 32
	config.scrollback_lines = 5000

	config.window_background_opacity = 0.99

	config.window_padding = {
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
	}

	config.status_update_interval = 2000
	config.window_close_confirmation = "NeverPrompt"

	config.unix_domains = {
		{
			name = "unix",
		},
	}
end

return M
