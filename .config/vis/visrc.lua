-- load standard vis module, providing parts of the Lua API
require('vis')


local plug = require('plugins/vis-plug')
plug.init({
    { 'lutobler/vis-commentary' },
    { 'https://gitlab.com/muhq/vis-lspc.git' },
    { 'milhnl/vis-editorconfig-options' },
    { 'erf/vis-cursors' },
    -- Add more plugins here, one per line:
    -- { 'owner/repo' },
}, true)


vis.events.subscribe(vis.events.INIT, function()
	-- Your global configuration options
end)

vis.events.subscribe(vis.events.WIN_OPEN, function(win) -- luacheck: no unused args
	-- Your per window configuration options e.g.
	-- vis:command('set number')
end)
