local BUFF_LIST_WINDOW_HEIGHT = 25
local BUFF_LIST_WINDOW_WIDTH = 100
local BORDER_SIZE = 2
local SEARCH_BAR_WINDOW_HEIGHT = 1
local SEARCH_BAR_WINDOW_WIDTH = 100
local SEARCH_RESULTS_WINDOW_HEIGHT = 25
local SEARCH_RESULTS_WINDOW_WIDTH = 100

local windower = {
	-- Strictly listing handles
	bufListBufHandle = nil,
	bufListWindowHandle = nil,

	-- Searching buffers and windows
	bufSearchBufHandle = nil,
	bufSearchWindowHandle = nil,
	bufSearchBarBufHandle = nil,
	bufSearchBarWindowHandle = nil,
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
	vim.api.nvim_buf_set_option(windower.bufListBufHandle, "buftype", "nofile")
	vim.api.nvim_buf_set_option(windower.bufListBufHandle, "modifiable", false)

	windower.bufSearchBufHandle = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_buf_set_option(windower.bufSearchBufHandle, "buftype", "nofile")
	vim.api.nvim_buf_set_option(windower.bufSearchBufHandle, "modifiable", false)

	windower.bufSearchBarBufHandle = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_buf_set_option(windower.bufSearchBarBufHandle, "buftype", "prompt")
	vim.fn.prompt_setprompt(windower.bufSearchBarBufHandle, "> ")
end

function windower.create_buffer_list_window()
	local windowInfo = get_full_window_dimensions()
	windower.bufListWindowHandle = vim.api.nvim_open_win(windower.bufListBufHandle, false, {
		relative = "editor",
		row = math.floor((windowInfo.height - BUFF_LIST_WINDOW_HEIGHT) / 2),
		col = math.floor((windowInfo.width - BUFF_LIST_WINDOW_WIDTH) / 2),
		width = BUFF_LIST_WINDOW_WIDTH,
		height = BUFF_LIST_WINDOW_HEIGHT,
		border = "double",
		style = "minimal",
		title = "Open Buffers",
	})
end

function windower.create_buffer_search_window()
	local windowInfo = get_full_window_dimensions()
	windower.bufSearchWindowHandle = vim.api.nvim_open_win(windower.bufSearchBufHandle, false, {
		relative = "editor",
		row = math.floor((windowInfo.height - math.floor((SEARCH_RESULTS_WINDOW_HEIGHT + BORDER_SIZE) * 2)) / 2),
		col = math.floor((windowInfo.width - SEARCH_RESULTS_WINDOW_WIDTH) / 2),
		width = SEARCH_RESULTS_WINDOW_WIDTH,
		height = SEARCH_RESULTS_WINDOW_HEIGHT,
		border = "double",
		style = "minimal",
		title = "Search Buffers",
	})
end

function windower.create_buffer_search_bar_window()
	local windowInfo = get_full_window_dimensions()
	windower.bufSearchBarWindowHandle = vim.api.nvim_open_win(windower.bufSearchBarBufHandle, false, {
		relative = "editor",
		row = math.floor((windowInfo.height - math.floor(SEARCH_BAR_WINDOW_HEIGHT + BORDER_SIZE / 2)) / 2),
		col = math.floor((windowInfo.width - SEARCH_BAR_WINDOW_WIDTH) / 2),
		width = SEARCH_BAR_WINDOW_WIDTH,
		height = SEARCH_BAR_WINDOW_HEIGHT,
		border = "double",
		style = "minimal",
		title = "Search Term",
	})
end

function windower.close_and_cleanup()
	if windower.bufListWindowHandle then
		vim.api.nvim_win_close(windower.bufListWindowHandle, true)
	end
	if windower.bufListBufHandle then
		vim.api.nvim_buf_delete(windower.bufListBufHandle, { force = true })
	end
	if windower.bufSearchBarWindowHandle then
		vim.api.nvim_win_close(windower.bufSearchBarWindowHandle, true)
		vim.api.nvim_buf_delete(windower.bufSearchBarBufHandle, { force = true })
	end
	if windower.bufSearchWindowHandle then
		vim.api.nvim_win_close(windower.bufSearchWindowHandle, true)
		vim.api.nvim_buf_delete(windower.bufSearchBufHandle, { force = true })
	end
	windower.bufListWindowHandle = nil
	windower.bufListBufHandle = nil
	windower.bufSearchBarWindowHandle = nil
	windower.bufSearchBarBufHandle = nil
	windower.bufSearchWindowHandle = nil
	windower.bufSearchBufHandle = nil
end

return windower
