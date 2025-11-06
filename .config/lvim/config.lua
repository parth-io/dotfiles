-- Read the docs: https://www.lunarvim.org/docs/configuration
-- Example configs: https://github.com/LunarVim/starter.lvim
-- Video Tutorials: https://www.youtube.com/watch?v=sFA9kX-Ud_c&list=PLhoH5vyxr6QqGu0i7tt_XoVK9v-KvZ3m6
-- Forum: https://www.reddit.com/r/lunarvim/
-- Discord: https://discord.com/invite/Xb9B4Ny

-- Add Mason binaries to PATH
vim.env.PATH = vim.env.PATH .. ":" .. vim.fn.expand("~/.local/share/lvim/mason/bin")
require("lvim.lsp.manager").setup("clojure_lsp")

-- set up for Conjure
vim.g.maplocalleader = ","

-- lvim.lsp.automatic_servers_installation = true
lvim.lsp.installer.setup.automatic_installation = true 
-- Use clang-format explicitly
lvim.format_on_save.enabled = true

-- Use spaces instead of tabs
vim.opt.expandtab = true

-- Number of spaces per tab
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4

-- Auto-indent new lines
vim.opt.autoindent = true
vim.opt.smartindent = true

local formatters = require "lvim.lsp.null-ls.formatters"
local linters = require "lvim.lsp.null-ls.linters"

-- ===========================================
--  LSP: Use clangd, but disable its formatting
-- ===========================================
-- require("lvim.lsp.manager").setup("clangd", {
--     cmd = {
--         "clangd",
--         "--background-index",
--         "--clang-tidy",
--         "--fallback-style=none",
--         "--offset-encoding=utf-8", -- ✅ force consistent encoding with clang-format
--     },
--     on_attach = function(client, bufnr)
--         -- disable clangd formatting
--         client.server_capabilities.documentFormattingProvider = false
--         client.server_capabilities.documentRangeFormattingProvider = false
--     end,
-- })

-- =====================================================
--  Formatter: Use clang-format via null-ls (respects .clang-format)
-- =====================================================
formatters.setup {
    {
        command = "clang-format",
        filetypes = { "c", "cpp", "objc", "objcpp" },
        extra_args = { "--style=file" }, -- ensures it reads your .clang-format
    },
}

-- ======================
--  Optional quality-of-life tweaks
-- ======================
-- Show formatting feedback
vim.api.nvim_create_autocmd("BufWritePost", {
    pattern = { "*.cpp", "*.c", "*.h" },
    callback = function()
        vim.notify("Formatted with clang-format", vim.log.levels.INFO)
    end,
})

-- Optional: add keybind for manual format
-- lvim.keys.normal_mode["<leader>cf"] = ":lua vim.lsp.buf.format({ async = true })<CR>"

-- Setup the Markdown LSP
-- require("lvim.lsp.manager").setup("marksman", {
--     filetypes = { "markdown" },
--     settings = {
--         -- Marksman-specific settings, if desired.
--         -- For example, you might pass something like:
--         --   marksman = { -- … your settings }
--     },
-- })

-- formatters.setup {
--     {
--         command = "prettier",
--         filetypes = { "markdown" },
--         extra_args = { "--prose-wrap", "always", "--print-width", "80" },
--     },
-- }

linters.setup {
    {
        command = "markdownlint-cli2",
        filetypes = { "markdown" },
        args = { "--stdin" },
    },
}

-- formatters.setup {
--     {
--         command = "yamlfmt",
--         filetypes = { "yaml" },
--     },
-- }

-- linters.setup {
--     {
--         command = "yamllint",
--         filetypes = { "yaml" },
--     },
-- }

lvim.plugins = {
    -- Other plugins you might have
    --     {
    --         "rcarriga/nvim-dap-ui",
    --         dependencies = {
    --             "mfussenegger/nvim-dap",
    --             "nvim-neotest/nvim-nio",
    --         },
    --         config = function()
    --         require("dapui").setup()
    --         end
    --     },
    --     {
    --         "leoluz/nvim-dap-go",
    --         config = function()
    --         require("dap-go").setup()
    --         end,
    --         dependencies = {
    --             "rcarriga/nvim-dap-ui",
    --         }
    --     },
    {
        'rmagatti/auto-session',
        lazy = false,

        ---enables autocomplete for opts
        ---@module "auto-session"
        ---@type AutoSession.Config
        opts = {
            suppressed_dirs = { '~/', '~/Projects', '~/Downloads', '/' },
            -- log_level = 'debug',
        }
    },
    {
        "iamcco/markdown-preview.nvim",
        cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
        build = "cd app && npm install",
        init = function()
            vim.g.mkdp_filetypes = { "markdown" }
        end,
        ft = { "markdown" },
    },
    {
        "radenling/vim-dispatch-neovim",
        ft = { "clojure", "fennel", "python" }, -- etc
        lazy = true,
        dependencies = { "tpope/vim-dispatch" },
    },
    {
        "clojure-vim/vim-jack-in",
        ft = { "clojure", "fennel", "python" }, -- etc
        lazy = true,
        dependencies = { "radenling/vim-dispatch-neovim" },
    },
    {
        "Olical/conjure",
        ft = { "clojure", "fennel", "python" }, -- etc
        lazy = true,
        init = function()
            -- Set configuration options here
            -- Uncomment this to get verbose logging to help diagnose internal Conjure issues
            -- This is VERY helpful when reporting an issue with the project
            -- vim.g["conjure#debug"] = true
        end,

        -- Optional cmp-conjure integration
        dependencies = { "PaterJason/cmp-conjure" },
    },
    {
        "PaterJason/cmp-conjure",
        lazy = true,
        config = function()
            local cmp = require("cmp")
            local config = cmp.get_config()
            table.insert(config.sources, { name = "conjure" })
            return cmp.setup(config)
        end,
    },
    {
        "nvim-pack/nvim-spectre",
        config = function()
            require("spectre").setup()
        end,
        -- },
        --     {
        --         'mechatroner/rainbow_csv',
        --     }
        -- {
        --     "lukas-reineke/indent-blankline.nvim",
        --     enabled = false,
    }
}

vim.keymap.set('n', '<leader>S', '<cmd>lua require("spectre").toggle()<CR>', {
    desc = "Toggle Spectre"
})
vim.keymap.set('n', '<leader>sw', '<cmd>lua require("spectre").open_visual({select_word=true})<CR>', {
    desc = "Search current word"
})
vim.keymap.set('v', '<leader>sw', '<esc><cmd>lua require("spectre").open_visual()<CR>', {
    desc = "Search current word"
})
vim.keymap.set('n', '<leader>sp', '<cmd>lua require("spectre").open_file_search({select_word=true})<CR>', {
    desc = "Search on current file"
})

-- Reload current Clojure namespace + run rich-comment-tests
vim.keymap.set("n", "<leader>rt", function()
  local conjure = require("conjure")
  local cmd = "(do (require *ns* :reload) (com.mjdowney.rich-comment-tests/run-ns-tests! *ns*))"
  conjure.eval({ code = cmd })
end, { desc = "Reload namespace and run rich-comment-tests" })

vim.keymap.set("n", "<leader>wt", function()
  local cmd = "(do (require (symbol (name *ns*)) :reload) " ..
              "(com.mjdowney.rich-comment-tests/run-ns-tests! *ns*))"
  vim.fn["conjure#eval"](cmd)
end, { desc = "Reload namespace and run rich-comment-tests" })

vim.keymap.set("n", "<leader>qt", function()
  local conjure = require("conjure")
  local cmd = "(do (require (symbol (name *ns*)) :reload) " ..
              "(com.mjdowney.rich-comment-tests/run-ns-tests! *ns*))"
  conjure.eval({ code = cmd })
end, { desc = "Reload namespace and run rich-comment-tests" })
-- local luasnip = require("luasnip")
--
-- -- Load friendly-snippets
-- require("luasnip.loaders.from_vscode").lazy_load()
--
-- local cmp = require("cmp")
-- local luasnip = require("luasnip")

-- cmp.setup({
--     snippet = {
--         -- Specify LuaSnip as the snippet engine
--         expand = function(args)
--         require("luasnip").lsp_expand(args.body)
--         end,
--     },
--     mapping = {
--         ["<Tab>"] = cmp.mapping(function(fallback)
--         if cmp.visible() then
--             cmp.select_next_item()
--             elseif luasnip.expand_or_jumpable() then
--                 luasnip.expand_or_jump()
--                 else
--                     fallback()
--                     end
--                     end, { "i", "s" }),
--
--                     ["<S-Tab>"] = cmp.mapping(function(fallback)
--                     if cmp.visible() then
--                         cmp.select_prev_item()
--                         elseif luasnip.jumpable(-1) then
--                             luasnip.jump(-1)
--                             else
--                                 fallback()
--                                 end
--                                 end, { "i", "s" }),
--     },
--     sources = cmp.config.sources({
--         { name = "nvim_lsp" }, -- LSP completion
--         { name = "luasnip" },  -- Snippet completion
--         { name = "buffer" },   -- Buffer completion
--         { name = "path" },     -- File path completion
--     }),
-- })

-- vim.api.nvim_set_keymap(
--     "i",
--     "<C-k>",
--     "<cmd>lua require'luasnip'.jump(1)<CR>",
--                         { noremap = true, silent = true }
-- )
-- vim.api.nvim_set_keymap(
--     "i",
--     "<C-j>",
--     "<cmd>lua require'luasnip'.jump(-1)<CR>",
--                         { noremap = true, silent = true }
-- )
-- vim.api.nvim_set_keymap(
--     "s",
--     "<C-k>",
--     "<cmd>lua require'luasnip'.jump(1)<CR>",
--                         { noremap = true, silent = true }
-- )
-- vim.api.nvim_set_keymap(
--     "s",
--     "<C-j>",
--     "<cmd>lua require'luasnip'.jump(-1)<CR>",
--                         { noremap = true, silent = true }
-- )



-- For the commented out plugins above, see the respective plugin's page to set up. The old config is below



-- local dap = require("dap")
-- require("dap-go").setup()
--
-- -- Keybindings for Debugging
-- lvim.builtin.which_key.mappings["d"] = {
--     name = "Debug",
--     b = { "<cmd>lua require'dap'.toggle_breakpoint()<CR>", "Toggle Breakpoint" },
--     c = { "<cmd>lua require'dap'.continue()<CR>", "Continue" },
--     i = { "<cmd>lua require'dap'.step_into()<CR>", "Step Into" },
--     o = { "<cmd>lua require'dap'.step_over()<CR>", "Step Over" },
--     r = { "<cmd>lua require'dap'.repl.open()<CR>", "Open REPL" },
--     q = { "<cmd>lua require'dap'.terminate()<CR>", "Terminate" },
-- }
--
-- local dapui = require("dapui")
-- dapui.setup()
--
-- -- Auto-open UI on debug start
-- require("dap").listeners.after.event_initialized["dapui_config"] = function()
-- dapui.open()
-- end
--
-- require("dap").listeners.before.event_terminated["dapui_config"] = function()
-- dapui.close()
-- end
--
-- require("dap").listeners.before.event_exited["dapui_config"] = function()
-- dapui.close()
-- end'
