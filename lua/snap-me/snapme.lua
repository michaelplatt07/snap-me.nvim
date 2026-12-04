local windower = require("snap-me.windower")
local state = require("snap-me.state")
local renderer = require("snap-me.renderer")
local keybindings = require("snap-me.keybindings")

local snapme = {}

local function snap_to_selection()
	local selectedBuffer = state.buffer_list[state.current_selected_idx]
	snapme.close()
	vim.api.nvim_set_current_win(vim.fn.bufwinid(selectedBuffer.bufNum))
end

local function move_selection_down()
	if windower.bufListWindowHandle then
		renderer.remove_highlight(windower.bufListBufHandle, state.current_selected_idx)
		state.move_selection_down()
		renderer.highlight_current_idx(windower.bufListBufHandle, state.current_selected_idx)
	else
		renderer.remove_highlight(windower.bufSearchBufHandle, state.current_selected_idx)
		state.move_selection_down()
		renderer.highlight_current_idx(windower.bufSearchBufHandle, state.current_selected_idx)
	end
end

local function move_selection_up()
	if windower.bufListWindowHandle then
		renderer.remove_highlight(windower.bufListBufHandle, state.current_selected_idx)
		state.move_selection_up()
		renderer.highlight_current_idx(windower.bufListBufHandle, state.current_selected_idx)
	else
		renderer.remove_highlight(windower.bufSearchBufHandle, state.current_selected_idx)
		state.move_selection_up()
		renderer.highlight_current_idx(windower.bufSearchBufHandle, state.current_selected_idx)
	end
end

function snapme.open_snap_menu()
	windower.init_required_buffers()
	state.build_buffer_list()
	state.init_required_data()
	windower.create_buffer_list_window()
	vim.api.nvim_set_current_win(windower.bufListWindowHandle)
	renderer.render_lines(windower.bufListBufHandle, state.buffer_list)
	renderer.highlight_current_idx(windower.bufListBufHandle, state.current_selected_idx)

	keybindings.map_keys(windower.bufListBufHandle, {
		close = snapme.close,
		snap = snap_to_selection,
		up = move_selection_up,
		down = move_selection_down,
	})
end

function snapme.open_snap_search_menu()
	windower.init_required_buffers()
	state.build_buffer_list()
	state.init_required_data()
	windower.create_buffer_search_window()
	windower.create_buffer_search_bar_window()
	renderer.render_lines(windower.bufSearchBufHandle, state.buffer_list)
	renderer.highlight_current_idx(windower.bufSearchBufHandle, state.current_selected_idx)

	-- Set up the callback to handle key presses and update the search results
	vim.api.nvim_buf_attach(windower.bufSearchBarBufHandle, false, {
		on_lines = function(_, _, _, firstline, _, linedata)
			local input = vim.api.nvim_buf_get_lines(windower.bufSearchBarBufHandle, firstline, linedata, {})[1] or "> "
			vim.schedule(function()
				if not input then
					return
				end
				local search_term, _ = string.gsub(input, "> ", "")
				local results = state.search_buffers(search_term)
				local bufData = {}
				for _, buf in ipairs(results) do
					table.insert(bufData, buf.item)
				end
				renderer.re_render_lines(windower.bufSearchBufHandle, bufData, state.current_selected_idx)
			end)
		end,
	})

	-- Set the mode to inserto start typing right away
	vim.api.nvim_set_current_win(windower.bufSearchBarWindowHandle)
	vim.api.nvim_command("startinsert")

	keybindings.map_search_keys(windower.bufSearchBarBufHandle, {
		close = snapme.close,
		snap = snap_to_selection,
		up = move_selection_up,
		down = move_selection_down,
	})
end

function snapme.close()
	renderer.remove_highlight(windower.bufListBufHandle, state.current_selected_idx)
	windower.close_and_cleanup()
	state.clean_up()
end

return snapme
