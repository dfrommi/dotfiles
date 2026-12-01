local SPOTLIGHT_BUNDLE_ID = "com.apple.Spotlight"
local SPOTLIGHT_TRIGGER_MODIFIERS = { "alt", "ctrl", "cmd", "shift" }
local SPOTLIGHT_POLL_INTERVAL = 0.025
local SPOTLIGHT_ACTIVATION_TIMEOUT = 0.5
local SPOTLIGHT_SHOW_DELAY = 0.05
local KEYSTROKE_DELAY_US = 50000
local M = {}
local clipboardHistoryTimer

local function isSpotlightFrontmost()
	local frontmostApp = hs.application.frontmostApplication()
	return frontmostApp and frontmostApp:bundleID() == SPOTLIGHT_BUNDLE_ID
end

local function selectClipboardHistory()
	clipboardHistoryTimer = hs.timer.doAfter(SPOTLIGHT_SHOW_DELAY, function()
		clipboardHistoryTimer = nil
		hs.eventtap.keyStroke({ "cmd" }, "4", KEYSTROKE_DELAY_US)
	end)
end

local function waitForSpotlight(deadline)
	if isSpotlightFrontmost() or hs.timer.secondsSinceEpoch() >= deadline then
		selectClipboardHistory()
		return
	end

	clipboardHistoryTimer = hs.timer.doAfter(SPOTLIGHT_POLL_INTERVAL, function()
		waitForSpotlight(deadline)
	end)
end

local function openClipboardHistory()
	hs.eventtap.keyStroke(SPOTLIGHT_TRIGGER_MODIFIERS, "r", KEYSTROKE_DELAY_US)
	waitForSpotlight(hs.timer.secondsSinceEpoch() + SPOTLIGHT_ACTIVATION_TIMEOUT)
end

function M.init()
	hs.hotkey.bind({ "cmd", "shift" }, "v", function()
		if isSpotlightFrontmost() then
			hs.eventtap.keyStroke({ "cmd" }, "4", KEYSTROKE_DELAY_US)
			return
		end

		openClipboardHistory()
	end)
end

return M
