local filetypes = {
	"elixir",
	"heex",
	"eex",
	"javascript",
	"typescript",
	"tsx",
	"python",
}

require("nvim-treesitter").install(filetypes)

vim.api.nvim_create_autocmd("FileType", {
	pattern = vim.list_extend({
		"typescriptreact",
	}, filetypes),
	callback = function()
		vim.treesitter.start()
	end,
})
