return {
    'nvim-telescope/telescope.nvim',
    version = "*",
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
        local fd_bin = vim.fn.executable("fd") == 1 and "fd" or "fdfind"
        require("telescope").setup({
            pickers = {
                find_files = {
                    find_command = { fd_bin, "--type", "f", "--hidden", "--exclude", ".git" },
                },
            },
        })
        local builtin = require "telescope.builtin"

        local function project_files()
            local is_git_repo = vim.fn.systemlist("git rev-parse --is-inside-work-tree")[1] == "true"
            if is_git_repo then
                builtin.git_files({ hidden = true })
            else
                builtin.find_files({ hidden = true })
            end
        end

        vim.keymap.set("n", "<leader>F", project_files, { desc = "Search project files" })
        vim.keymap.set("n", "<leader>f", builtin.find_files, { desc = "Search files" })
        vim.keymap.set("n", "<leader>g", builtin.current_buffer_fuzzy_find,
            { desc = "List highlights in current file" })
        vim.keymap.set("n", "<leader>G", builtin.live_grep, { desc = "Live grep" })
        vim.keymap.set("n", "<leader>h", builtin.diagnostics, { desc = "List diagnostics" })
        vim.keymap.set("n", "<leader>H", function()
            builtin.diagnostics { bufnr = 0 }
        end, { desc = "List diagnostics in current file" })
        vim.keymap.set("n", "<leader>k", builtin.keymaps, { desc = "List keymaps" })
    end
}

