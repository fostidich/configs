return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local ts = require("nvim-treesitter")

        local languages = {
            "javascript",
            "typescript",
            "html",
            "css",
            "python",
            "c",
            "cpp",
            "cmake",
            "rust",
            "zig",
            "go",
            "swift"
        }

        ts.setup()
        ts.install(languages)

        vim.api.nvim_create_autocmd("FileType", {
            pattern = languages,
            callback = function()
                vim.treesitter.start()
            end,
        })
    end
}
