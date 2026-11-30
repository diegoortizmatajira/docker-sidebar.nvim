local C = {
	--- @type DockerSidebar.Config
	default = {
		-- nil (default)  -> built-in jobstart runner (background) / built-in terminal split (interactive)
		-- "overseer"     -> route both modes through overseer.nvim (terminal strategy)
		-- function(spec, callback) ... end -> fully custom runner
		runner = nil,

		compose = {
			project_dirs = function()
				return { vim.fn.getcwd() }
			end,
			file_patterns = { "docker-compose.yml", "docker-compose.yaml", "compose.yml", "compose.yaml" },
			scan_depth = 3,
		},

		sidebar = {
			keybindings = {
				toggle_expand = { "t", "<CR>" },
				expand = { "o" },
				collapse = { "c" },
				quit = { "q" },
				refresh = { "r" },
				refresh_all = { "R" },
				help = { "?" },
			},
			-- Per node kind: a map of `key = action name`. The same key can mean different things
			-- on different kinds. Set a key to `false` to disable a default binding.
			-- Actions: start, stop, restart, pause, unpause, remove, logs, exec, up, down (runner
			-- actions), edit (open compose file), inspect (view `docker inspect` JSON)
			node_actions = {
				deployment = {
					u = "up",
					U = "down",
					s = "start",
					S = "stop",
					x = "restart",
					p = "pause",
					P = "unpause",
					L = "logs",
					E = "edit",
				},
				service = {
					s = "start",
					S = "stop",
					x = "restart",
					p = "pause",
					P = "unpause",
					d = "remove",
					L = "logs",
					e = "exec",
				},
				container = {
					s = "start",
					S = "stop",
					x = "restart",
					p = "pause",
					P = "unpause",
					d = "remove",
					L = "logs",
					e = "exec",
				},
				network = { i = "inspect" },
				volume = { i = "inspect" },
			},
			-- Gate deployment `down` and service/container `remove` behind a vim.fn.confirm prompt
			confirm_destructive = true,
			-- Hide the sidebar when an action runs. Either a boolean (true -> every action) or a
			-- per-action table; set an action to true to hide the panel when it runs
			hide_panel_on_run = {
				start = false,
				stop = false,
				restart = false,
				pause = false,
				unpause = false,
				remove = false,
				logs = false,
				exec = false,
				up = false,
				down = false,
				edit = false,
				inspect = false,
			},
		},

		icons = {
			tree = {
				chevron_open = " ",
				chevron_closed = " ",
				deployments_group = " ",
				standalone_group = " ",
				deployment = "󰡨 ",
				services_group = " ",
				networks_group = "󰛳 ",
				volumes_group = "󰆺 ",
				network = "󰛳 ",
				volume = "󰆺 ",
			},
			status = {
				running = "● ",
				stopped = "○ ",
				paused = "⏸ ",
				restarting = "↻ ",
				other = "? ",
			},
		},

		highlight = {
			tree = {
				chevron = "@constant",
				default_icon = "@symbol",
				folder = "@symbol",
				deployment = "@type",
				network = "@macro",
				volume = "@macro",
			},
			status = {
				running = "DiagnosticOk",
				stopped = "Comment",
				paused = "DiagnosticWarn",
				restarting = "DiagnosticWarn",
				other = "DiagnosticHint",
			},
		},
	},
	--- @type DockerSidebar.Config|nil
	current = nil,
}

--- Updates the current configuration with a new configuration.
--- If the provided configuration is not a table or is nil, the update is ignored.
--- @param new_config DockerSidebar.Config The new configuration to set as the current configuration.
function C.update(new_config)
	if not new_config then
		return
	end
	C.current = new_config
end

return C
