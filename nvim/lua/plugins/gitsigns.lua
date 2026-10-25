local gitsigns_config = function()
    require("gitsigns").setup({
        signs                = {
            add          = { text = '│' },
            change       = { text = '│' },
            delete       = { text = '_' },
            topdelete    = { text = '‾' },
            changedelete = { text = '~' },
            untracked    = { text = '┆' },
        },
        -- Toggle with ':Gitsigns toggle_signs'
        signcolumn           = true,
        signs_staged_enable = true,
        watch_gitdir         = {
            follow_files = true
        },
        attach_to_untracked  = true,
        sign_priority        = 6,
        update_debounce      = 100,
        status_formatter     = nil,   -- Use default
        max_file_length      = 40000, -- Disable if file is longer than this (in lines)

        on_attach            = function(bufnr)
            local git_signs = package.loaded.gitsigns

            local function map(mode, l, r, opts)
                opts = opts or {}
                opts.buffer = bufnr
                vim.keymap.set(mode, l, r, opts)
            end

            -- Actions
            map('n', '<leader>hs', function() git_signs.stage_hunk() end)
            map('n', '<leader>hr', function() git_signs.reset_hunk() end)
            map('v', '<leader>hs', function() git_signs.stage_hunk(vim.fn.line('.'), vim.fn.line('v')) end)
            map('v', '<leader>hr', function() git_signs.reset_hunk(vim.fn.line('.'), vim.fn.line('v')) end)
            map('n', '<leader>hS', function() git_signs.stage_buffer() end)
            map('n', '<leader>hu', function() git_signs.undo_stage_hunk() end)
            map('n', '<leader>hR', function() git_signs.reset_buffer() end)
            map('n', '<leader>hp', function() git_signs.preview_hunk() end)
            map('n', '<leader>hb', function() git_signs.blame_line({ full = true }) end)
            map('n', '<leader>tb', function() git_signs.toggle_current_line_blame() end)
            map('n', '<leader>hd', function() git_signs.diffthis() end)
            map('n', '<leader>hD', function() git_signs.diffthis('~') end)
            map('n', '<leader>td', function() git_signs.toggle_deleted() end)

            -- Text object
            map({ 'o', 'x' }, 'ih', '<cmd><C-U>Gitsigns select_hunk<CR>')
        end
    })

    -- Hunk navigation (repeatable with ; and ,). Set globally, so it also works
    -- in diff windows that gitsigns does not attach to (e.g. fugitive buffers).
    local repeat_move = require("nvim-treesitter-textobjects.repeatable_move")
    local hunk_move = repeat_move.make_repeatable_move(function(opts)
        if vim.wo.diff then
            vim.cmd.normal({ vim.v.count1 .. (opts.forward and "]c" or "[c"), bang = true })
        else
            require("gitsigns").nav_hunk(opts.forward and "next" or "prev", { count = vim.v.count1 })
        end
    end)
    vim.keymap.set("n", "]c", function() hunk_move({ forward = true }) end, { desc = "Next code hunk" })
    vim.keymap.set("n", "[c", function() hunk_move({ forward = false }) end, { desc = "Previous code hunk" })
end

return {
    "lewis6991/gitsigns.nvim",
    dependencies = {
        "nvim-treesitter/nvim-treesitter-textobjects",
    },
    config = gitsigns_config,
}
