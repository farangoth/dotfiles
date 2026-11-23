vim.pack.add({
    "https://github.com/nvim-lualine/lualine.nvim",
})

require("lualine").setup({
    sections = {
        lualine_c = {
            {
                "filename",
                path = 1, -- 0 = name, 1 = relative, 2 = absolute, 3 = absolute with ~, 4 = name + parent dir
                shorting_target = 40, -- shorten parent dirs (e.g. l/p/lualine.lua) if the window gets narrow
                symbols = { modified = "●", readonly = "", unnamed = "[No Name]" },
            },
        },
    },
})
