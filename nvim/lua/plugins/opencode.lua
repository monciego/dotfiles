return {
	"nickjvandyke/opencode.nvim",
	version = "*", -- Latest stable release
	config = function()
		-- OpenCode runs in a side panel on the left, like Zed's agent panel
		local opencode_cmd = "opencode --port"
		local panel_opts = { win = { position = "left", enter = false } }

		---@type opencode.Opts
		vim.g.opencode_opts = {
			server = {
				start = function()
					require("snacks.terminal").open(opencode_cmd, panel_opts)
				end,
			},
		}

		-- Alt-b: show/hide the OpenCode panel (Zed alt-b toggles the left dock)
		vim.keymap.set({ "n", "t" }, "<M-b>", function()
			require("snacks.terminal").toggle(opencode_cmd, panel_opts)
		end, { desc = "Toggle OpenCode panel (Zed alt-b)" })

		-- Recommended/example keymaps
		vim.keymap.set({ "n", "x" }, "<C-a>", function()
			require("opencode").ask("@this: ")
		end, { desc = "Ask OpenCode…" })
		vim.keymap.set({ "n", "x" }, "<C-x>", function()
			require("opencode").select()
		end, { desc = "Select OpenCode…" })
		vim.keymap.set({ "n", "x" }, "go", function()
			return require("opencode").operator("@this ")
		end, { desc = "Append range to OpenCode", expr = true })
		vim.keymap.set({ "n" }, "goo", function()
			return require("opencode").operator("@this ") .. "_"
		end, { desc = "Append line to OpenCode", expr = true })
		vim.keymap.set({ "n" }, "<S-C-u>", function()
			require("opencode").command("session.half.page.up")
		end, { desc = "Scroll OpenCode up" })
		vim.keymap.set({ "n" }, "<S-C-d>", function()
			require("opencode").command("session.half.page.down")
		end, { desc = "Scroll OpenCode down" })
	end,
}
