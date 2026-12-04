local state = {
	buffer_list = {},
	current_selected_idx = nil,
}

local function fuzzy_path_score(query, path)
	query = query:lower()
	path = path:lower()

	local last = path:match("([^/]+)$") or path
	local score = 0

	-- Rule 1: exact substring in last segment
	if last:find(query, 1, true) then
		score = score + 1
	end

	-- Rule 2: fuzzy match in last segment
	do
		local pos = 0
		local ok = true
		for c in query:gmatch(".") do
			local s, e = last:find(c, pos + 1, true)
			if not s then
				ok = false
				break
			end
			pos = e
		end
		if ok then
			score = score + 1
		end
	end

	-- Rule 3: fuzzy match anywhere
	do
		local pos = 0
		local ok = true
		for c in query:gmatch(".") do
			local s, e = path:find(c, pos + 1, true)
			if not s then
				ok = false
				break
			end
			pos = e
		end
		if ok then
			score = score + 1
		end
	end

	return score
end

local function fuzzy_substr(query, items)
	local results = {}
	query = query:lower()
	for _, item in ipairs(items) do
		local score = fuzzy_path_score(query, item.bufName)
		if score > 0 then
			table.insert(results, { item = item, score = score })
		end
	end

	if #results > 0 then
		table.sort(results, function(a, b)
			return a.score > b.score
		end)
	end

	return results
end

function state.search_buffers(search_term)
	return fuzzy_substr(search_term, state.buffer_list)
end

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
