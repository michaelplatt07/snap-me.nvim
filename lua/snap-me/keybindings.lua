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
	vim.keymap.set("n", "h", function()
	end, { buffer = buf })
	vim.keymap.set("n", "l", function()
	end, { buffer = buf })

end

return keybindings
