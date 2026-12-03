vim.pack.add({
	"https://github.com/catppuccin/nvim",
})

require("catppuccin").setup({
	flavour = "mocha",
	custom_highlights = function(c)
		return {
			-- which-key links both orange and yellow to DiagnosticWarn (yellow)
			WhichKeyIconOrange = { fg = c.peach },

			-- which-key icons (see plugins/whichkey.lua). Its 9 built-in
			-- color names collapse onto ~5 Catppuccin colors (purple ->
			-- Constant = peach, orange/yellow -> DiagnosticWarn), so icons
			-- point at these instead.
			-- Groups: one color per app.
			WkAppClaude = { fg = c.peach },
			WkAppGit = { fg = c.red },
			WkAppGithub = { fg = c.lavender },
			WkAppLsp = { fg = c.mauve },
			WkAppPackages = { fg = c.green },
			WkAppFinder = { fg = c.sapphire },
			WkAppSearch = { fg = c.sky },
			WkAppHelper = { fg = c.blue },
			WkAppToggle = { fg = c.teal },
			WkAppRun = { fg = c.pink },
			WkAppGoto = { fg = c.flamingo },
			-- Entries: one color per action type.
			WkActAdd = { fg = c.green }, -- accept / add / new / stage / save / run
			WkActChange = { fg = c.peach }, -- edit / rename / refactor / code actions
			WkActUpdate = { fg = c.teal }, -- update / sync / send
			WkActToggle = { fg = c.yellow },
			WkActReject = { fg = c.red }, -- reject / reset / delete
			WkActOpen = { fg = c.blue }, -- open / show / preview
			WkActList = { fg = c.sapphire }, -- find / list / pick
			WkActNav = { fg = c.mauve }, -- navigate / goto / split
			WkActInfo = { fg = c.lavender }, -- help / log / blame
		}
	end,
})

vim.cmd.colorscheme("catppuccin")
