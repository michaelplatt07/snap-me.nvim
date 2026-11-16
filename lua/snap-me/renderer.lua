local renderer = {}

function renderer.render_lines(buf, lines)
	-- Enable modifiable so the buffer can be updated
	vim.api.nvim_buf_set_option(buf, "modifiable", true)

	local bufNames = {}
	for aBuf, _ in ipairs(lines) do
		table.insert(bufNames, aBuf.bufName)
	end
	vim.api.nvim_buf_set_lines(buf, 0, -1, bufNames)

	-- Disable modifications because it's rendered
	vim.api.nvim_buf_set_option(buf, "modifiable", false)
end

return renderer
