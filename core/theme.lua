-- core/theme.lua
-- ONE place for every color / font the UI uses.
-- Change values here and the whole hub (all 3 games) restyles at once.
--
-- Values below are the ORIGINAL SecretHub palette, pulled from the library
-- and engine so you have a working starting point. Edit freely.
--
-- Runs inside Roblox (Color3 / Font / ColorSequence are available).

local function rgb(r, g, b)
	return Color3.fromRGB(r, g, b)
end

local Theme = {
	-- ── Accent (the brand color; originally green) ───────────────
	Accent        = rgb(58, 255, 55),   -- buttons, chevrons, highlights
	AccentDark    = rgb(20, 109, 0),    -- gradient end / pressed states

	-- ── Danger / destructive (originally reds) ───────────────────
	Danger        = rgb(175, 0, 0),
	DangerBright  = rgb(239, 28, 28),
	DangerSoft    = rgb(255, 132, 123),

	-- ── Surfaces & text (the black/white glass look) ─────────────
	Surface       = rgb(0, 0, 0),       -- panel backgrounds
	Text          = rgb(255, 255, 255), -- primary text / icons
	TextMuted      = rgb(198, 198, 198), -- placeholder / secondary text
	SearchClear   = rgb(255, 72, 72),   -- engine search "clear" button arms

	-- ── Typography ───────────────────────────────────────────────
	FontFamily    = "rbxasset://fonts/families/GothamSSm.json",
	FontWeight    = Enum.FontWeight.ExtraBold,
}

-- Convenience: the accent gradient the UI uses in several places.
Theme.AccentGradient = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Theme.Accent),
	ColorSequenceKeypoint.new(1, Theme.AccentDark),
})

-- Convenience: a ready-to-use Font object.
Theme.Font = Font.new(Theme.FontFamily, Theme.FontWeight)

return Theme
