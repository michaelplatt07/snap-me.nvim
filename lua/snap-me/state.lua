local state = {
	buffer_list = {},
	current_selected_idx = nil,
}

function state.build_buffer_list()
	local buffs = vim.api.nvim_list_bufs()
	for _, buf in ipairs(buffs) do
		if vim.api.nvim_buf_is_loaded(buf) and vim.api.nvim_buf_get_option(buf, "buflisted") then
			table.insert(state.buffer_list, { bufNum = buf, bufName = vim.api.nvim_buf_get_name(buf) })
		end
	end
end

function state.init_required_data()
	state.current_selected_idx = 1
end

function state.move_selection_down()
	if state.current_selected_idx + 1 > #state.buffer_list then
		return
	end
	state.current_selected_idx = state.current_selected_idx + 1
end

function state.move_selection_up()
	if state.current_selected_idx - 1 <= 0 then
		return
	end
	state.current_selected_idx = state.current_selected_idx - 1
end

function state.clear_buffer_list()
	state.buffer_list = {}
end

function state.clear_selected_idx()
	state.current_selected_idx = nil
end

function state.clean_up()
	state.clear_buffer_list()
	state.clear_selected_idx()
end

return state
