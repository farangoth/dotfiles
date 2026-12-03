vim.pack.add({
    "https://github.com/folke/which-key.nvim",
})

-- Icons: groups are colored by app (WkApp*), entries by action type
-- (WkAct*) -- both highlight sets are defined in plugins/catppuccin.lua.
-- Specs with no rhs only attach metadata to mappings defined elsewhere.
-- Glyphs are Nerd Font codepoints checked against nerd-fonts glyphnames.json.
local function ic(glyph, hl)
    return { icon = glyph, hl = hl }
end

local add, change, update, toggle = "WkActAdd", "WkActChange", "WkActUpdate", "WkActToggle"
local reject, open, list, nav, info = "WkActReject", "WkActOpen", "WkActList", "WkActNav", "WkActInfo"

require("which-key").add({
    -- groups
    { "<leader>a", group = "claude", icon = ic("󰚩", "WkAppClaude") }, -- md-robot
    { "<leader>g", group = "git", icon = ic("󰊢", "WkAppGit") }, -- md-git
    { "<leader>gh", group = "GitHub", icon = ic("", "WkAppGithub") }, -- oct-mark_github
    { "<leader>l", group = "lsp", icon = ic("󰅩", "WkAppLsp") }, -- md-code_braces
    { "<leader>p", group = "packages", icon = ic("", "WkAppPackages") }, -- custom-neovim
    { "<leader>f", group = "finder", icon = ic("󰱽", "WkAppFinder") }, -- md-file_search_outline
    { "<leader>s", group = "search", icon = ic("󱎸", "WkAppSearch") }, -- md-text_search
    { "<leader>h", group = "helper", icon = ic("󰘥", "WkAppHelper") }, -- md-help_circle_outline
    { "<leader>t", group = "toggle", icon = ic("󰨚", "WkAppToggle") }, -- md-toggle_switch_outline
    { "<leader>r", group = "run", icon = ic("󰐍", "WkAppRun") }, -- md-play_circle_outline
    { "g", group = "goto", icon = ic("󰆌", "WkAppGoto") }, -- md-compass_outline

    -- claude
    { "<leader>ac", icon = ic("󰔡", toggle) },
    { "<leader>as", icon = ic("󰒊", update), mode = "v" },
    { "<leader>aa", icon = ic("󰸞", add) },
    { "<leader>ad", icon = ic("󰅚", reject) },

    -- git
    { "<leader>gg", icon = ic("󰆍", open) },
    { "<leader>gb", icon = ic("󰘬", list) },
    { "<leader>gs", icon = ic("󰝖", list) },
    { "<leader>gd", icon = ic("󰢪", list) },
    { "<leader>gl", icon = ic("󰋚", info) },
    { "<leader>gL", icon = ic("󱉻", info) },
    { "<leader>gO", icon = ic("󰏌", open) },
    { "<leader>gp", icon = ic("󰛐", open) },
    { "<leader>ga", icon = ic("󰐙", add) },
    { "<leader>gr", icon = ic("󰦛", reject) },
    { "]h", icon = ic("󰅂", nav) },
    { "[h", icon = ic("󰅁", nav) },

    -- github
    { "<leader>ghi", icon = ic("󰤓", list) },
    { "<leader>ghI", icon = ic("󰔖", list) },
    { "<leader>ghp", icon = ic("󰓂", list) },
    { "<leader>ghP", icon = ic("󰓂", list) },

    -- lsp
    { "<leader>la", icon = ic("󱐋", change) },
    { "<leader>lr", icon = ic("󰑕", change) },
    { "<leader>ld", icon = ic("󰗖", list) },
    { "<leader>lD", icon = ic("󰀩", list) },
    { "<leader>ls", icon = ic("󰡱", list) },
    { "<leader>lS", icon = ic("󰠲", list) },
    { "<leader>lC", icon = ic("󰢻", open) },

    -- packages
    { "<leader>pu", icon = ic("󰚰", update) },
    { "<leader>pm", icon = ic("󰓦", update) },
    { "<leader>pc", icon = ic("󱁼", open) },

    -- finder
    { "<leader>ff", icon = ic("󰈤", list) },
    { "<leader>fc", icon = ic("󱂀", list) },
    { "<leader>fr", icon = ic("󱋢", list) },
    { "<leader>fb", icon = ic("󰓩", list) },
    { "<leader>fp", icon = ic("󰮟", list) },

    -- search
    { "<leader>sl", icon = ic("󰺯", list) },
    { "<leader>sb", icon = ic("󰮗", list) },
    { "<leader>sf", icon = ic("󰥩", list) },
    { "<leader>st", icon = ic("󰥪", list) },

    -- toggle
    { "<leader>tz", icon = ic("󱅻", toggle) },
    { "<leader>ti", icon = ic("󰉶", toggle) },
    { "<leader>td", icon = ic("󰃟", toggle) },
    { "<leader>tb", icon = ic("󱉻", toggle) },
    { "<leader>tf", icon = ic("󰉼", toggle) },
    { "<leader>to", icon = ic("󰙅", toggle) },

    -- helper
    { "<leader>hh", icon = ic("󰗚", info) },
    { "<leader>hm", icon = ic("󰺅", info) },
    { "<leader>hk", icon = ic("󰥻", info) },

    -- run
    { "<leader>rp", icon = ic("󰌠", add) },
    { "<leader>rt", icon = ic("󰆃", add) },

    -- goto
    { "gd", icon = ic("󰓾", nav) },
    { "gD", icon = ic("󰿨", nav) },
    { "gI", icon = ic("󰊕", nav) },
    { "gy", icon = ic("󰆧", nav) },
    { "gr", icon = ic("󰌹", list) },

    -- top-level
    { "<leader>e", icon = ic("󱏒", open) },
    { "<leader>w", icon = ic("󰠘", add) },
    { "<leader>v", icon = ic("󰯌", nav) },
    { "<leader>c", icon = ic("󰯋", nav) },
    { "H", icon = ic("󰜱", nav) },
    { "L", icon = ic("󰜴", nav) },
})
