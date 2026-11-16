local state = {
	buffer_list = {},
}

function state.build_buffer_list()
	local buffs = vim.api.nvim_list_bufs()
	for buf, _ in ipairs(buffs) do
		if
			vim.inspect(vim.api.nvim_buf_is_loaded(buf)) and vim.inspect(vim.api.nvim_buf_get_option(buf, "buflisted"))
		then
			table.insert(state.buffer_list, { bufNum = buf, bufName = vim.api.nvim_buf_get_name(buf) })
		end
	end
end

function state.clear_buffer_list()
	state.buffer_list = {}
end

return state
