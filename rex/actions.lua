-- small standalone palette actions: floats, forking claude and finder
local util = require("util")

-- a palette action that opens a floating pane in the focused pane's directory, running command or a shell
-- bounds is x, y, w, h as fractions of the window, nearly full-window by default
local function float(spec)
	rex.action({
		name = spec.name,
		title = spec.title,
		keywords = spec.keywords,
		run = function(ctx)
			local _, err = rex.session.new_layer({
				bounds = spec.bounds or { 0.05, 0.05, 0.9, 0.9 },
				layout = util.shell(spec.command, util.focused_cwd(ctx)),
				focus = true,
			})
			if err then
				error(err, 0)
			end
		end,
	})
end

float({
	name = "scratch_float",
	title = "Scratch Terminal",
	keywords = "scratch terminal float",
})

float({
	name = "lazygit_float",
	title = "Lazygit",
	keywords = "git lazygit float",
	command = { "lazygit" },
})

float({
	name = "superfile_float",
	title = "Superfile",
	keywords = "superfile file float",
	command = { "spf" },
})
