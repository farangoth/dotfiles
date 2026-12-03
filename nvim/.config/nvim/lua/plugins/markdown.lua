vim.pack.add({
    "https://github.com/MeanderingProgrammer/render-markdown.nvim",
})

require("render-markdown").setup({
    file_types = { "markdown" },
    heading = { enabled = false },
})
