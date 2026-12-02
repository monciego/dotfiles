-- Multiple cursors, with the same keys as Zed (~/dotfiles/zed/keymap.json)
--   gl   add a cursor at the next match of the word under the cursor (or the selection)
--   gL   add a cursor at the previous match
--   ga   add a cursor at every match in the file
-- While cursors exist:
--   gs        skip this match (remove its cursor, go on with gl)
--   <Esc>     back to one cursor
-- Then type as usual: i, a, c, d, motions... all run at every cursor.
return {
	"jake-stewart/multicursor.nvim",
	branch = "1.0",
	event = { "BufReadPost", "BufNewFile" },
	config = function()
		local mc = require("multicursor-nvim")
		mc.setup()

		local set = vim.keymap.set
		set({ "n", "x" }, "gl", function()
			mc.matchAddCursor(1)
		end, { desc = "Add cursor at next match (Zed g l)" })
		set({ "n", "x" }, "gL", function()
			mc.matchAddCursor(-1)
		end, { desc = "Add cursor at previous match (Zed g L)" })
		set({ "n", "x" }, "ga", mc.matchAllAddCursors, { desc = "Add cursor at every match (Zed g a)" })

		-- Only active while there is more than one cursor
		mc.addKeymapLayer(function(layer)
			layer("n", "gs", function()
				mc.matchSkipCursor(1)
			end, { desc = "Skip this match" })
			layer("n", "<Esc>", function()
				if not mc.cursorsEnabled() then
					mc.enableCursors()
				else
					mc.clearCursors()
				end
			end, { desc = "Clear cursors" })
		end)

		-- Extra cursors use the selection color; the main cursor keeps your yellow one
		vim.api.nvim_set_hl(0, "MultiCursorCursor", { reverse = true })
		vim.api.nvim_set_hl(0, "MultiCursorVisual", { link = "Visual" })
		vim.api.nvim_set_hl(0, "MultiCursorDisabledCursor", { reverse = true })
		vim.api.nvim_set_hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
	end,
}
