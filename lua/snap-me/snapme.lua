local windower = require("snap-me.windower")
local state = require("snap-me.state")
local renderer = require("snap-me.renderer")
local keybindings = require("snap-me.keybindings")

local snapme = {}

function snapme.open_snap_menu()
	windower.init_required_buffers()
	state.build_buffer_list()
	state.init_required_data()
	renderer.render_lines(windower.bufListBufHandle, state.buffer_list)
	renderer.highlight_current_idx(windower.bufListBufHandle, state.current_selected_idx)
	windower.create_buffer_list_window()
	vim.api.nvim_set_current_win(windower.bufListWindowHandle)

	keybindings.map_keys(windower.bufListBufHandle, {
		close = snapme.close,
		snap = snapme.snap_to_selection,
		up = snapme.move_selection_up,
		down = snapme.move_selection_down,
	})
end

function snapme.close()
	renderer.remove_highlight(windower.bufListBufHandle, state.current_selected_idx)
	windower.close_and_cleanup()
	state.clean_up()
end

function snapme.move_selection_down()
	renderer.remove_highlight(windower.bufListBufHandle, state.current_selected_idx)
	state.move_selection_down()
	renderer.highlight_current_idx(windower.bufListBufHandle, state.current_selected_idx)
end

function snapme.move_selection_up()
	renderer.remove_highlight(windower.bufListBufHandle, state.current_selected_idx)
	state.move_selection_up()
	renderer.highlight_current_idx(windower.bufListBufHandle, state.current_selected_idx)
end

function snapme.snap_to_selection()
	local selectedBuffer = state.buffer_list[state.current_selected_idx]
	snapme.close()
	vim.api.nvim_set_current_win(vim.fn.bufwinid(selectedBuffer.bufNum))
end

return snapme
