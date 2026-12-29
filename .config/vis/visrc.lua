-- load standard vis module, providing parts of the Lua API
require('vis')

local plug = require('plugins/vis-plug')
plug.init({
    { 'lutobler/vis-commentary' },
    { 'https://gitlab.com/muhq/vis-lspc.git' },
    { 'milhnl/vis-editorconfig-options' },
    { 'erf/vis-cursors' },
    { 'codeberg.org/luxanna/vis-autoclose' },
    { 'przmv/base16-vis', theme = 'themes/base16-gruvbox-dark-soft' },
    { 'w0x7y/vis-cmp' },
    -- Add more plugins here, one per line:
    -- { 'owner/repo' },
}, true)


vis.events.subscribe(vis.events.INIT, function()
	-- Your global configuration options
	vis.lexers.STYLE_CODE = 'fore:#83a598'
end)

vis.events.subscribe(vis.events.WIN_OPEN, function(win) -- luacheck: no unused args
	-- Your per window configuration options e.g.
	-- vis:command('set number')
	vis:command('set number')
	vis:command('set relativenumbers')
	vis:command('set tabwidth 4')
	vis:command('set autoindent on')
end)
