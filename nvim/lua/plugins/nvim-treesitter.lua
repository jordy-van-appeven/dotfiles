local nvim_treesitter_config = function()
	require("nvim-dap-repl-highlights").setup()

	require("nvim-treesitter").setup()
	require("nvim-treesitter").install({
			"bash",
			"c",
			"cmake",
			"cpp",
			"csv",
			"cuda",
			"dap_repl",
			"dockerfile",
			"json5",
			"latex",
			"lua",
			"markdown",
			"python",
			"query",
			"sql",
			"vim",
			"vimdoc",
			"yaml",
		})

    vim.api.nvim_create_autocmd("FileType", {
        callback = function()
            pcall(vim.treesitter.start)
        end,
    })
end

return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	dependencies = {
		"nvim-treesitter/nvim-treesitter-textobjects",
		"LiadOz/nvim-dap-repl-highlights",
	},
	lazy = false,
	config = nvim_treesitter_config,
}
