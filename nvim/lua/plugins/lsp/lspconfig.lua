local config_function = function()
	local on_attach = function(_, bufnr)
		local opts = { noremap = true, silent = true }
		opts.buffer = bufnr

		-- Set keybinds
		opts.desc = "Show LSP references"
		vim.keymap.set("n", "gr", function()
			require("telescope.builtin").lsp_references({
				show_line = false,
			})
		end, opts)

		opts.desc = "Go to declaration"
		vim.keymap.set("n", "gd", vim.lsp.buf.declaration, opts)

		opts.desc = "Show LSP definitions"
		vim.keymap.set("n", "gD", "<cmd>Telescope lsp_definitions<CR>", opts)

		opts.desc = "Show LSP implementations"
		vim.keymap.set("n", "gI", "<cmd>Telescope lsp_implementations<CR>", opts)

		opts.desc = "Show LSP type definitions"
		vim.keymap.set("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", opts)

		opts.desc = "Smart rename"
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)

		-- opts.desc = "Show all diagnostics"
		-- vim.keymap.set("n", "<leader>D", "<cmd>Telescope diagnostics<CR>", opts)
		--
		-- opts.desc = "Show buffer diagnostics"
		-- vim.keymap.set("n", "<leader>d", "<cmd>Telescope diagnostics bufnr=0<CR>", opts)

		opts.desc = "Show line diagnostics"
		vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)

		-- Diagnostics (repeatable with ; and ,)
		local repeat_move = require("nvim-treesitter-textobjects.repeatable_move")
		local diagnostic_move = repeat_move.make_repeatable_move(function(move_opts)
			vim.diagnostic.jump({
				count = (move_opts.forward and 1 or -1) * vim.v.count1,
				severity = { min = vim.diagnostic.severity.HINT },
				on_jump = function(_, buf)
					vim.diagnostic.open_float({ bufnr = buf, scope = "cursor", focus = false })
				end,
			})
		end)

		opts.desc = "Previous diagnostic"
		vim.keymap.set("n", "[d", function()
			diagnostic_move({ forward = false })
		end, opts)

		opts.desc = "Next diagnostic"
		vim.keymap.set("n", "]d", function()
			diagnostic_move({ forward = true })
		end, opts)

		opts.desc = "See available code actions"
		vim.keymap.set({ "n", "v" }, "<leader>ga", vim.lsp.buf.code_action, opts)

		opts.desc = "Show signature info popup"
		vim.keymap.set({ "n", "i" }, "<M-Space>", vim.lsp.buf.signature_help, opts)

		opts.desc = "Show documentation for what is under cursor"
		vim.keymap.set({ "n" }, "gi", vim.lsp.buf.hover, opts)

		-- Formatting now done by 'conform.lua'
		-- opts.desc = "Format file"
		-- vim.keymap.set({ "n", "v" }, "<leader>gf", function()
		--     vim.lsp.buf.format { async = true }
		-- end, opts)

		opts.desc = "Restart LSP"
        vim.keymap.set("n", "<leader>rs", "<cmd>lsp restart<cr>", opts)
	end

	-- Diagnostics
	vim.diagnostic.config({
		float = {
			border = "rounded",
			source = "always",
		},
		severity_sort = true,
		signs = true,
		underline = true,
		update_in_insert = true,
		virtual_text = false,
	})

	-- Change the Diagnostic symbols in the sign column (gutter)
    vim.diagnostic.config({
        signs = {
            text = {
                [vim.diagnostic.severity.ERROR] = " ",
                [vim.diagnostic.severity.WARN]  = " ",
                [vim.diagnostic.severity.HINT]  = "󰠠 ",
                [vim.diagnostic.severity.INFO]  = " ",
            },
        },
    })

	-- Used to enable autocompletion (assign to every lsp server config)
	local cmp_nvim_lsp = require("cmp_nvim_lsp")
	local capabilities = cmp_nvim_lsp.default_capabilities()

	-- Set LSP servers
	vim.lsp.config("bashls", {
		capabilities = capabilities,
		on_attach = on_attach,
	})

	vim.lsp.config("clangd", {
		capabilities = capabilities,
		on_attach = on_attach,
		filetypes = { "c", "cpp", "tpp", "objc", "objcpp", "cuda", "proto" },

		-- Find 'compile_commands.json' within preset build directory
        before_init = function(params, _)
        local build_dir = require("cmake-tools").get_build_directory()
        if not build_dir then return end

        params.initializationOptions = vim.tbl_extend(
            "force",
            params.initializationOptions or {},
            { compilationDatabasePath = tostring(build_dir) }
        )
    end,
	})

	vim.lsp.config("cmake", {
		capabilities = capabilities,
		on_attach = on_attach,
	})

	vim.lsp.config("dockerls", {
		capabilities = capabilities,
		on_attach = on_attach,
	})

	vim.lsp.config("jsonls", {
		capabilities = capabilities,
		on_attach = on_attach,
	})

	vim.lsp.config("julials", {
		capabilities = capabilities,
		on_attach = on_attach,
		on_new_config = function(new_config, _)
			local julia = vim.fn.expand("~/.julia/environments/nvim-lspconfig/bin/julia")
			if require("lspconfig").util.path.is_file(julia) then
				new_config.cmd[1] = julia
			end
		end,
	})

	-- Configure lua server (with special settings)
	vim.lsp.config("lua_ls", {
		capabilities = capabilities,
		on_attach = on_attach,
		settings = { -- Custom settings for lua
			Lua = {
				-- Make the language server recognize "vim" global
				diagnostics = {
					globals = { "vim" },
				},
				workspace = {
					-- Make language server aware of runtime files
					library = {
						[vim.fn.expand("$VIMRUNTIME/lua")] = true,
						[vim.fn.stdpath("config") .. "/lua"] = true,
					},
				},
			},
		},
	})

	vim.lsp.config("basedpyright", {
		capabilities = capabilities,
		on_attach = on_attach,
		settings = {
			basedpyright = {
				-- Import sorting is done by ruff
				disableOrganizeImports = true,
				analysis = {
					reportPrivateUsage = false,
					typeCheckingMode = "basic", -- "basic", "strict", or "off"
				},
			},
		},
	})

	-- Python linting (formatting is done through 'conform.lua')
	vim.lsp.config("ruff", {
		capabilities = capabilities,
		on_attach = function(client, bufnr)
			-- Leave hover to basedpyright
			client.server_capabilities.hoverProvider = false
			on_attach(client, bufnr)
		end,
	})

	vim.lsp.config("yamlls", {
		capabilities = capabilities,
		on_attach = on_attach,
	})

	vim.lsp.enable({
		"basedpyright",
		"bashls",
		"clangd",
		"cmake",
		"dockerls",
		"julials",
		"jsonls",
		"lua_ls",
		"ruff",
		"yamlls",
	})
end
return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "nvim-treesitter/nvim-treesitter-textobjects",
        "hrsh7th/cmp-nvim-lsp",
        { "antosha417/nvim-lsp-file-operations", config = true },
    },
    config = config_function,
}
