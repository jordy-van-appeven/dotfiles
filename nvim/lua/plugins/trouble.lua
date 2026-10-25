local config_function = function()
	-- vim.keymap.set("n", "<leader>D", function() require("trouble").toggle() end)
	require("trouble").setup({ height = 20 })

	vim.keymap.set("n", "<leader>dD", function()
		require("trouble").toggle("diagnostics")
	end)

	vim.keymap.set("n", "<leader>dd", function()
		require("trouble").toggle({
			mode = "diagnostics",
			filter = { buf = 0 },
		})
	end)

	vim.keymap.set("n", "<leader>dq", function()
		vim.cmd("cclose")
		require("trouble").toggle("qflist")
	end)

	vim.keymap.set("n", "<leader>dl", function()
		vim.cmd("lclose")
		require("trouble").toggle("loclist")
	end)

	vim.keymap.set("n", "<leader>dr", function()
		require("trouble").toggle("lsp")
	end)
end

return {
	"folke/trouble.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = config_function,
}
