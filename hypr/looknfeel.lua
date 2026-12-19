-- Change the default Omarchy look'n'feel.

hl.config({
	general = {
		gaps_in = 1,
		gaps_out = 1,
		border_size = 1
	},
	decoration = {
		rounding = 6,
		fullscreen_opacity = 0.95,
		active_opacity = 0.95,
		inactive_opacity = 0.95
	}
})

local function get_color(key, fallback)
	local path = os.getenv("HOME") .. "/.local/state/omarchy/current/theme/colors.toml"
	local f = io.open(path, "r")
	if not f then return fallback end
	local content = f:read("*a")
	f:close()
	local hex = content:match(key .. '%s*=%s*"#?(%x%x%x%x%x%x)"')
	return hex and ("rgb(" .. hex .. ")") or fallback
end

hl.window_rule({
	name = "tiled-fullscreen-border",
	match = { fullscreen_state_client = 2 },
	border_color = get_color("red", "rgb(FF9999)"),
})

hl.window_rule({
	name = "cap-floating-windows",
	match = { float = true },
	max_size = { "monitor_w*0.85", "monitor_h*0.85" },
	center = true,
})

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
-- hl.config({
--   general = {
--     -- No gaps between windows or borders.
--     gaps_in = 0,
--     gaps_out = 0,
--     border_size = 0,
--
--     -- Change to niri-like side-scrolling layout.
--     layout = "scrolling",
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
-- hl.config({
--   decoration = {
--     -- Use round window corners.
--     rounding = 8,
--
--     -- Dim unfocused windows (0.0 = no dim, 1.0 = fully dimmed).
--     dim_inactive = true,
--     dim_strength = 0.15,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#animations
-- hl.config({
--   animations = {
--     -- Disable all animations.
--     enabled = false,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#layout
-- hl.config({
--   layout = {
--     -- Avoid overly wide single-window layouts on wide screens.
--     single_window_aspect_ratio = { 1, 1 },
--   },
-- })

-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/
-- hl.config({
--   scrolling = {
--     -- See only one column per screen instead of two.
--     column_width = 0.97,
--   },
-- })
