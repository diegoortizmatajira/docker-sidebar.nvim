local config = require("docker-sidebar.config")

describe("config", function()
	describe("default", function()
		it("has runner unset by default", function()
			assert.is_nil(config.default.runner)
		end)

		it("has compose scan configuration", function()
			assert.is_function(config.default.compose.project_dirs)
			assert.is_table(config.default.compose.project_dirs())
			assert.is_table(config.default.compose.file_patterns)
			assert.is_true(#config.default.compose.file_patterns > 0)
			assert.is_number(config.default.compose.scan_depth)
			assert.is_true(config.default.compose.scan_depth > 0)
		end)

		it("has all sidebar navigation keybindings", function()
			local kb = config.default.sidebar.keybindings
			local actions = { "toggle_expand", "expand", "collapse", "quit", "refresh", "refresh_all", "help" }
			for _, action in ipairs(actions) do
				assert.is_table(kb[action], "missing keybinding for: " .. action)
			end
		end)

		it("maps keys to action names for every node kind", function()
			local node_actions = config.default.sidebar.node_actions
			for _, kind in ipairs({ "deployment", "service", "container", "network", "volume" }) do
				assert.is_table(node_actions[kind], "missing node_actions for: " .. kind)
			end
			assert.are.equal("up", node_actions.deployment.u)
			assert.are.equal("edit", node_actions.deployment.E)
			assert.are.equal("exec", node_actions.service.e)
			assert.are.equal("inspect", node_actions.network.i)
			assert.are.equal("inspect", node_actions.volume.i)
		end)

		it("defaults sidebar.confirm_destructive to true", function()
			assert.is_true(config.default.sidebar.confirm_destructive)
		end)

		it("defaults sidebar.hide_panel_on_run to false for every action", function()
			local expected = {
				"start",
				"stop",
				"restart",
				"pause",
				"unpause",
				"remove",
				"logs",
				"exec",
				"up",
				"down",
				"edit",
				"inspect",
			}
			for _, action in ipairs(expected) do
				assert.is_false(config.default.sidebar.hide_panel_on_run[action])
			end
		end)

		it("has icon and status icon configurations", function()
			assert.is_table(config.default.icons.tree)
			assert.is_table(config.default.icons.status)
			assert.is_string(config.default.icons.status.running)
			assert.is_string(config.default.icons.status.stopped)
			assert.is_string(config.default.icons.status.paused)
		end)

		it("has highlight configurations", function()
			assert.is_table(config.default.highlight.tree)
			assert.is_table(config.default.highlight.status)
		end)
	end)

	describe("update", function()
		after_each(function()
			config.current = nil
		end)

		it("sets current config", function()
			config.update({ test = true })
			assert.is_true(config.current.test)
		end)

		it("ignores nil input", function()
			config.update(nil)
			assert.is_nil(config.current)
		end)
	end)
end)
