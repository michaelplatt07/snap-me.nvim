local windower = {
	bufListBufHandle = nil,
	bufListWindowHandle = nil,
}

local function get_full_window_dimensions()
	-- Gets the UI which should always actually be available. The else block is strictly for handling integrations as
	-- they are being ran through the --headless switch.
	local uis = vim.api.nvim_list_uis()
	if uis and uis[1] then
		return uis[1]
	else
		return {
			height = 100,
			width = 100,
		}
	end
end

function windower.init_required_buffers()
	windower.bufListBufHandle = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_buf_set_option(windower.bufListBuf, "buftype", "nofile")
	vim.api.nvim_buf_set_option(windower.bufListBufHandle, "modifiable", false)
end

function windower.create_buffer_list_window()
	local windowInfo = get_full_window_dimensions()
	windower.searchResultsWindowHandle = vim.api.nvim_open_win(windower.bufListBufHandle, false, {
		relative = "editor",
		row = math.floor((windowInfo.height - 52) / 2),
		col = math.floor((windowInfo.width - 100) / 2),
		width = 100,
		height = 25,
		border = "double",
		style = "minimal",
		title = "Open Buffers",
	})
end

function windower.close_and_cleanup()
	vim.api.nvim_buf_delete(windower.bufListBufHandle, { force = true })
	windower.bufListBufHandle = nil
	vim.api.nvim_win_close(windower.searchResultsWindowHandle, true)
	windower.searchResultsWindowHandle = nil
end

return windower
