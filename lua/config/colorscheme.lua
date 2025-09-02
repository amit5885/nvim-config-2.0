-- Colorscheme configuration

-- local colorscheme = "github_dark_default"
-- local colorscheme = "kanagawa-dragon"
-- local colorscheme = "kanagawa-wave"
-- local colorscheme = "synthweave"
-- local colorscheme = "tokyonight"
local colorscheme = "melange"

-- Function to safely set colorscheme
local function set_colorscheme(name)
	local status_ok, _ = pcall(vim.cmd.colorscheme, name)
	if not status_ok then
		vim.notify("Colorscheme '" .. name .. "' not found! Using default.")
		vim.cmd.colorscheme("default")
	end
end

-- Function to for transparency
-- local function apply_custom_highlights()
-- 	-- Keep transparency
-- 	vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
-- 	vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
-- 	vim.api.nvim_set_hl(0, "Pmenu", { bg = "NONE" })
-- 	vim.api.nvim_set_hl(0, "SignColumn", { bg = "NONE" })
-- 	vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "NONE" })
-- 	vim.api.nvim_set_hl(0, "NormalNC", { bg = "NONE" })

-- 	-- Ensure Tree-sitter highlights are not overridden
-- 	-- Force some basic syntax highlighting if Tree-sitter fails
-- 	if vim.fn.exists("syntax_on") == 0 then
-- 		vim.cmd("syntax enable")
-- 	end
-- end

-- -- Apply custom highlights immediately
-- apply_custom_highlights()

-- -- Reapply highlights on ColorScheme event only
-- vim.api.nvim_create_autocmd("ColorScheme", {
-- 	pattern = "*",
-- 	callback = apply_custom_highlights,
-- })

-- Set the colorscheme
set_colorscheme(colorscheme)
