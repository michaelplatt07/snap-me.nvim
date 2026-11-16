local windower = require("snap-me.windower")
local state = require("snap-me.state")
local renderer = require("snap-me.renderer")

local snapme = {}

function snapme.open_snap_menu()
	windower.init_required_buffers()
	renderer.render_lines(windower.bufListBufHandle, state.buffer_list)
end

function snapme.clos()
	windower.close_and_cleanup()
end

return snapme
