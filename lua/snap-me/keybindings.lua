local keybindings = {}
local mapping = {
	quit = {
		mode = "n",
		key = "q",
	},
	quit_esc = {
		mode = "n",
		key = "<Esc>",
	},
	open = { mode = "n", key = "o" },
	snap = { mode = "n", key = "s" },
	go = { mode = "n", key = "g" },
	down = { mode = "n", key = "j" },
	up = { mode = "n", key = "k" },
}

local searchMappings = {
	move_up_normal = {
		mode = "n",
		key = "k",
	},
	move_down_normal = {
		mode = "n",
		key = "j",
	},
	move_up = {
		mode = "i",
		key = "<C-p>",
	},
	move_down = {
		mode = "i",
		key = "<C-n>",
	},
	arrow_move_up = {
		mode = "i",
		key = "<Up>",
	},
	arrow_move_down = {
		mode = "i",
		key = "<Down>",
	},
	snap_normal = {
		mode = "n",
		key = "<CR>",
	},
	snap = {
		mode = "i",
		key = "<CR>",
	},
	close = {
		mode = "n",
		key = "q",
	},
	close_esc = {
		mode = "n",
		key = "<Esc>",
	},
}

function keybindings.map_keys(buf, callbacks)
	vim.keymap.set(mapping.quit.mode, mapping.quit.key, function()
		callbacks.close()
	end, { buffer = buf })
	vim.keymap.set(mapping.quit_esc.mode, mapping.quit_esc.key, function()
		callbacks.close()
	end, { buffer = buf })
	vim.keymap.set(mapping.open.mode, mapping.open.key, function()
		callbacks.snap()
	end, { buffer = buf })
	vim.keymap.set(mapping.snap.mode, mapping.snap.key, function()
		callbacks.snap()
	end, { buffer = buf })
	vim.keymap.set(mapping.go.mode, mapping.go.key, function()
		callbacks.snap()
	end, { buffer = buf })
	vim.keymap.set(mapping.down.mode, mapping.down.key, function()
		callbacks.down()
	end, { buffer = buf })
	vim.keymap.set(mapping.up.mode, mapping.up.key, function()
		callbacks.up()
	end, { buffer = buf })

	-- Disable a few keys to prevent movement in directions that might be pressed normally.
	vim.keymap.set("n", "h", function() end, { buffer = buf })
	vim.keymap.set("n", "l", function() end, { buffer = buf })
end

function keybindings.map_search_keys(buf, callbacks)
	vim.keymap.set(searchMappings.move_up.mode, searchMappings.move_up.key, function()
		callbacks.up()
	end, { buffer = buf })
	vim.keymap.set(searchMappings.move_up_normal.mode, searchMappings.move_up_normal.key, function()
		callbacks.up()
	end, { buffer = buf })
	vim.keymap.set(searchMappings.move_down.mode, searchMappings.move_down.key, function()
		callbacks.down()
	end, { buffer = buf })
	vim.keymap.set(searchMappings.move_down_normal.mode, searchMappings.move_down_normal.key, function()
		callbacks.down()
	end, { buffer = buf })
	vim.keymap.set(searchMappings.arrow_move_up.mode, searchMappings.arrow_move_up.key, function()
		callbacks.up()
	end, { buffer = buf })
	vim.keymap.set(searchMappings.arrow_move_down.mode, searchMappings.arrow_move_down.key, function()
		callbacks.down()
	end, { buffer = buf })
	vim.keymap.set(searchMappings.snap.mode, searchMappings.snap.key, function()
		callbacks.snap()
	end, { buffer = buf })
	vim.keymap.set(searchMappings.snap_normal.mode, searchMappings.snap_normal.key, function()
		callbacks.snap()
	end, { buffer = buf })
	vim.keymap.set(searchMappings.close.mode, searchMappings.close.key, function()
		callbacks.close()
	end, { buffer = buf })
	vim.keymap.set(searchMappings.close_esc.mode, searchMappings.close_esc.key, function()
		callbacks.close()
	end, { buffer = buf })
end

return keybindings
