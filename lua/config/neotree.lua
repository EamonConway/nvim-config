require("neo-tree").setup({
	filesystem = {
		filtered_items = {
			visible = true,
			show_hidden_count = false,
			hide_dotfiles = false,
			hide_gitignored = false,
			hide_by_name = {
				'.git',
			},
			never_show = {},
		}
	},
	event_handlers = {
		{
			event = "file_opened",
			handler = function(file_path)
				require("neo-tree.command").execute({ action = "close" })
			end
		}
	}
})

vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", {
	silent = true,
	desc = "Toggle file tree",
})
