-- manage all your code formatters from a single place, e.g prettier,black

return {
	"stevearc/conform.nvim",
	version = "9.0.0",
	-- enabled = false,
	opts = {
		formatters_by_ft = {
			-- essentials
			c = { "clangd" },
			cpp = { "clangd" },
			python = { "black" },
			lua = { "stylua" },
			kotlin = { "ktfmt" },
			typescript = { "prettierd", "prettier", stop_after_first = true },
			javascript = { "prettierd", "prettier", stop_after_first = true },
			-- markup
			html = { "prettierd", "prettier", stop_after_first = true },
			css = { "prettierd", "prettier", stop_after_first = true },
			markdown = { "prettier" },
			terraform = { "terraform_fmt" },
			tf = { "terraform_fmt" },
			["terraform-vars"] = { "terraform_fmt" },
			hcl = { "hclfmt" },
		},
		-- yes I finally caved! format on save isnt thaaaat bad
		format_on_save = {
			-- These options will be passed to conform.format()
			timeout_ms = 1000,
			lsp_format = "fallback",
		},
	},
	-- format using key bindings
	vim.keymap.set("n", "<leader>cf", function()
		require("conform").format({ lsp_format = "fallback", async = true })
		print("File formatted")
	end, { desc = "[c]ode [f]ormat" }),
}
