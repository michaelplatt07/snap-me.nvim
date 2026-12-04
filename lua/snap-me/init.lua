local snapme = require("snap-me.snapme")

local M = {}

function M.open()
	-- Opens the list of buffers
	snapme.open_snap_menu()
end

function M.open_search()
	-- Opens the list of buffers
	snapme.open_snap_search_menu()
end

function M.close()
	-- Opens the list of buffers
	snapme.close()
end

return M
