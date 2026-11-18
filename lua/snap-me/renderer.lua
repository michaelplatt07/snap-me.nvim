local renderer = {}

-- The highlight group needs to be global in the tool so it can be used anywhere
renderer.ns_search_cursor = vim.api.nvim_create_namespace("snapme_search_cursor")

function renderer.highlight_current_idx(buf, line_num)
	-- Subtract one from the line_num value because lua is 1 indexed
	local line = vim.api.nvim_buf_get_lines(buf, line_num - 1, line_num, false)[1]
	vim.api.nvim_buf_set_extmark(buf, renderer.ns_search_cursor, line_num - 1, 0, {
		hl_group = "CursorLine",
		end_col = #line,
	})
	vim.api.nvim_win_set_cursor(0, { line_num, 0 })
end

function renderer.remove_highlight(buf, line_num)
	vim.api.nvim_buf_clear_namespace(buf, renderer.ns_search_cursor, line_num - 1, -1)
end

function renderer.render_lines(buf, lines)
	-- Enable modifiable so the buffer can be updated
	vim.api.nvim_buf_set_option(buf, "modifiable", true)

	local bufNames = {}
	for _, aBuf in ipairs(lines) do
		table.insert(bufNames, aBuf.bufName)
	end
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, bufNames)

	-- Disable modifications because it's rendered
	vim.api.nvim_buf_set_option(buf, "modifiable", false)
end

return renderer
