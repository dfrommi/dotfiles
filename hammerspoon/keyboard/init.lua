local apps = require("keyboard.apps")
local spotlight = require("keyboard.spotlight")

local M = {}

function M.init()
	apps.init()
	spotlight.init()
end
return M
