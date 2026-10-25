local textobjects_config = function()
	require("nvim-treesitter-textobjects").setup({
		select = {
			lookahead = true,
		},
		move = {
			set_jumps = true,
		},
	})

	local select = require("nvim-treesitter-textobjects.select")
	local select_mappings = {
		["a="] = {
			query = "@assignment.outer",
			desc = "Select outer part of an assignment",
		},
		["i="] = {
			query = "@assignment.inner",
			desc = "Select inner part of an assignment",
		},
		["l="] = {
			query = "@assignment.lhs",
			desc = "Select left-hand side of an assignment",
		},
		["r="] = {
			query = "@assignment.rhs",
			desc = "Select right-hand side of an assignment",
		},

		["aa"] = {
			query = "@parameter.outer",
			desc = "Select outer part of a parameter/argument",
		},
		["ia"] = {
			query = "@parameter.inner",
			desc = "Select inner part of a parameter/argument",
		},

		["ai"] = {
			query = "@conditional.outer",
			desc = "Select outer part of a conditional",
		},
		["ii"] = {
			query = "@conditional.inner",
			desc = "Select inner part of a conditional",
		},

		["al"] = {
			query = "@loop.outer",
			desc = "Select outer part of a loop",
		},
		["il"] = {
			query = "@loop.inner",
			desc = "Select inner part of a loop",
		},

		["af"] = {
			query = "@call.outer",
			desc = "Select outer part of a function call",
		},
		["if"] = {
			query = "@call.inner",
			desc = "Select inner part of a function call",
		},

		["am"] = {
			query = "@function.outer",
			desc = "Select outer part of a method/function definition",
		},
		["im"] = {
			query = "@function.inner",
			desc = "Select inner part of a method/function definition",
		},

		["ac"] = {
			query = "@class.outer",
			desc = "Select outer part of a class",
		},
		["ic"] = {
			query = "@class.inner",
			desc = "Select inner part of a class",
		},
	}

	for lhs, mapping in pairs(select_mappings) do
		vim.keymap.set({ "x", "o" }, lhs, function()
			select.select_textobject(mapping.query, "textobjects")
		end, {
			desc = mapping.desc,
		})
	end

	local swap = require("nvim-treesitter-textobjects.swap")
	local swap_next_mappings = {
		["<leader>na"] = {
			query = "@parameter.inner",
			desc = "Swap parameter/argument with next",
		},
		["<leader>n:"] = {
			query = "@property.outer",
			desc = "Swap object property with next",
		},
		["<leader>nm"] = {
			query = "@function.outer",
			desc = "Swap function with next",
		},
	}

	local swap_previous_mappings = {
		["<leader>pa"] = {
			query = "@parameter.inner",
			desc = "Swap parameter/argument with previous",
		},
		["<leader>p:"] = {
			query = "@property.outer",
			desc = "Swap object property with previous",
		},
		["<leader>pm"] = {
			query = "@function.outer",
			desc = "Swap function with previous",
		},
	}

	for lhs, mapping in pairs(swap_next_mappings) do
		vim.keymap.set("n", lhs, function()
			swap.swap_next(mapping.query)
		end, {
			desc = mapping.desc,
		})
	end

	for lhs, mapping in pairs(swap_previous_mappings) do
		vim.keymap.set("n", lhs, function()
			swap.swap_previous(mapping.query)
		end, {
			desc = mapping.desc,
		})
	end

	local move = require("nvim-treesitter-textobjects.move")
	local movement_mappings = {
		["]f"] = {
			action = move.goto_next_start,
			query = "@call.outer",
			desc = "Next function call start",
		},
		["]m"] = {
			action = move.goto_next_start,
			query = "@function.outer",
			desc = "Next method/function definition start",
		},
		["]k"] = {
			action = move.goto_next_start,
			query = "@class.outer",
			desc = "Next class start",
		},
		["]i"] = {
			action = move.goto_next_start,
			query = "@conditional.outer",
			desc = "Next conditional start",
		},
		["]l"] = {
			action = move.goto_next_start,
			query = "@loop.outer",
			desc = "Next loop start",
		},
		["]s"] = {
			action = move.goto_next_start,
			query = "@local.scope",
			query_group = "locals",
			desc = "Next scope",
		},
		["]z"] = {
			action = move.goto_next_start,
			query = "@fold",
			query_group = "folds",
			desc = "Next fold",
		},

		-- Next end
		["]F"] = {
			action = move.goto_next_end,
			query = "@call.outer",
			desc = "Next function call end",
		},
		["]M"] = {
			action = move.goto_next_end,
			query = "@function.outer",
			desc = "Next method/function definition end",
		},
		["]K"] = {
			action = move.goto_next_end,
			query = "@class.outer",
			desc = "Next class end",
		},
		["]I"] = {
			action = move.goto_next_end,
			query = "@conditional.outer",
			desc = "Next conditional end",
		},
		["]L"] = {
			action = move.goto_next_end,
			query = "@loop.outer",
			desc = "Next loop end",
		},

		-- Previous start
		["[f"] = {
			action = move.goto_previous_start,
			query = "@call.outer",
			desc = "Previous function call start",
		},
		["[m"] = {
			action = move.goto_previous_start,
			query = "@function.outer",
			desc = "Previous method/function definition start",
		},
		["[k"] = {
			action = move.goto_previous_start,
			query = "@class.outer",
			desc = "Previous class start",
		},
		["[i"] = {
			action = move.goto_previous_start,
			query = "@conditional.outer",
			desc = "Previous conditional start",
		},
		["[l"] = {
			action = move.goto_previous_start,
			query = "@loop.outer",
			desc = "Previous loop start",
		},
		["[s"] = {
			action = move.goto_previous_start,
			query = "@local.scope",
			query_group = "locals",
			desc = "Previous scope",
		},
		["[z"] = {
			action = move.goto_previous_start,
			query = "@fold",
			query_group = "folds",
			desc = "Previous fold",
		},

		-- Previous end
		["[F"] = {
			action = move.goto_previous_end,
			query = "@call.outer",
			desc = "Previous function call end",
		},
		["[M"] = {
			action = move.goto_previous_end,
			query = "@function.outer",
			desc = "Previous method/function definition end",
		},
		["[K"] = {
			action = move.goto_previous_end,
			query = "@class.outer",
			desc = "Previous class end",
		},
		["[I"] = {
			action = move.goto_previous_end,
			query = "@conditional.outer",
			desc = "Previous conditional end",
		},
		["[L"] = {
			action = move.goto_previous_end,
			query = "@loop.outer",
			desc = "Previous loop end",
		},
	}

	for lhs, mapping in pairs(movement_mappings) do
		vim.keymap.set({ "n", "x", "o" }, lhs, function()
			mapping.action(mapping.query, mapping.query_group or "textobjects")
		end, {
			desc = mapping.desc,
		})
	end

	local repeat_move = require("nvim-treesitter-textobjects.repeatable_move")
	vim.keymap.set({ "n", "x", "o" }, ";", repeat_move.repeat_last_move, { desc = "Repeat treesitter" })
	vim.keymap.set({ "n", "x", "o" }, ",", repeat_move.repeat_last_move_opposite, { desc = "Repeat treesitter back" })

	-- Make builtin f, F, t, T also repeatable with ; and ,
	vim.keymap.set({ "n", "x", "o" }, "f", repeat_move.builtin_f_expr, { expr = true })
	vim.keymap.set({ "n", "x", "o" }, "F", repeat_move.builtin_F_expr, { expr = true })
	vim.keymap.set({ "n", "x", "o" }, "t", repeat_move.builtin_t_expr, { expr = true })
	vim.keymap.set({ "n", "x", "o" }, "T", repeat_move.builtin_T_expr, { expr = true })

	-- Quickfix list
	local quickfix_move = repeat_move.make_repeatable_move(function(opts)
		local ok = pcall(vim.cmd, vim.v.count1 .. (opts.forward and "cnext" or "cprevious"))
		if not ok then
			vim.notify("No more items", vim.log.levels.INFO, { title = "Quickfix" })
		end
	end)
	vim.keymap.set("n", "]q", function()
		quickfix_move({ forward = true })
	end, { desc = "Next quickfix list item" })
	vim.keymap.set("n", "[q", function()
		quickfix_move({ forward = false })
	end, { desc = "Previous quickfix list item" })
end

return {
	"nvim-treesitter/nvim-treesitter-textobjects",
	branch = "main",
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
	},
	config = textobjects_config,
}
