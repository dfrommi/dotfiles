-- small standalone palette actions: floats, forking claude and finder
local util = require("util")

rex.action({
	name = "new_session",
	title = "New Session",
	keywords = "session create new",
	run = function()
		local label = util.ask(rex.ui.input, { title = "Session name", placeholder = "Leave empty for a random name" })
		if label == nil then
			return
		end
		label = label:match("^%s*(.-)%s*$")

		local args = {
			initial_windows = {
				{ layout = util.shell() },
			},
		}
		if label ~= "" then
			args.label = label
		end

		local created, err = rex.call("session.create", args)
		if err then
			error(err, 0)
		end

		rex.client.queue("session.select", { session_id = created.session_id })
	end,
})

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
