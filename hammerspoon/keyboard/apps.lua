local GHOSTTY_BUNDLE_ID = "com.mitchellh.ghostty"
local REX_BUNDLE_ID = "com.superlogical.rex"
local SAFARI_BUNDLE_ID = "com.apple.Safari"
local MODIFIERS = { "ctrl", "alt", "cmd" }

local M = {}

function M.init()
	hs.hotkey.bind(MODIFIERS, "t", function()
		local frontmostApp = hs.application.frontmostApplication()
		if frontmostApp and frontmostApp:bundleID() == REX_BUNDLE_ID then
			hs.eventtap.keyStroke({ "ctrl" }, "b")
			return
		end

		hs.application.launchOrFocusByBundleID(REX_BUNDLE_ID)
	end)

	hs.hotkey.bind(MODIFIERS, "s", function()
		hs.application.launchOrFocusByBundleID(SAFARI_BUNDLE_ID)
	end)
end

return M
