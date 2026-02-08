require("bookmarks"):setup({
	last_directory = { enable = true, persist = true },
	persist = "all",
	desc_format = "full",
	file_pick_mode = "hover",
	notify = {
		enable = true,
		timeout = 1,
		message = {
			new = "New bookmark '<key>' -> '<folder>'",
			delete = "Deleted bookmark in '<key>'",
			delete_all = "Deleted all bookmarks",
		},
	},
})

require("git"):setup {
	-- Order of status signs showing in the linemode
	order = 1500,
}

-- require("relative-motions"):setup({ show_numbers="relative", show_motion = true })
