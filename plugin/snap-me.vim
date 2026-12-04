if exists("g:loaded_snap-me")
    finish
endif
let g:loaded_bufferme = 1

let s:lua_rocks_deps_loc =  expand("<sfile>:h:r") . "/../lua/snap-me/deps"
exe "lua package.path = package.path .. ';" . s:lua_rocks_deps_loc . "/lua-?/init.lua'"

command! -nargs=0 SnapMe lua require("snap-me").open()
command! -nargs=0 SnapMeSearch lua require("snap-me").open_search()
command! -nargs=0 SnapMeClose lua require("snap-me").close()

