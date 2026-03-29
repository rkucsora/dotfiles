local wezterm = require 'wezterm'
local config = {}

config.default_prog = { '/usr/bin/fish', '-l' }

config.color_scheme = 'OceanicNext (base16)'

local act = wezterm.action

config.keys = {
  { key = 'h', mods = 'CTRL|SHIFT', action = act.MoveTabRelative(-1) },
  { key = 'l', mods = 'CTRL|SHIFT', action = act.MoveTabRelative(1) },
  {
      key = 'W',
      mods = 'CTRL|SHIFT',
      action = wezterm.action_callback(function(window, pane)
        wezterm.run_child_process({
          'wezterm', 'cli', 'move-pane-to-new-tab', '--new-window'
        })
      end),
  },
  {
	  key = '9',
	  mods = 'CTRL',
	  action = act.ActivateLastTab,
  },
  {
	  key = 'UpArrow',
	  mods = 'SHIFT',
	  action = act.ScrollByLine(-1) 
  },
  {
	  key = 'DownArrow',
	  mods = 'SHIFT',
	  action = act.ScrollByLine(1) 
  },
  {
    key = 'F',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.Search({ CaseInSensitiveString = '' })
  }

}

for i = 1, 8 do
  -- CTRL + number to activate that tab
  table.insert(config.keys, {
    key = tostring(i),
    mods = 'CTRL',
    action = act.ActivateTab(i - 1),
  })
end

-- Disable font ligatures
config.harfbuzz_features = { 'calt=0', 'clig=0', 'liga=0' }

return config

