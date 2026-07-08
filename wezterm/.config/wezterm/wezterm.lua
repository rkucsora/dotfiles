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
          'wezterm', 'cli', 'move-pane-to-new-tab',
          '--pane-id', tostring(pane:pane_id()),
          '--new-window',
        })
      end),
  },
  {
	  key = '9',
	  mods = 'CTRL',
	  action = act.ActivateTab(-1),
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
  },
  {
    -- Move tab to another existing window
    key = 'M',
    mods = 'CTRL|SHIFT',
    action = wezterm.action_callback(function(window, pane)
      local cur_win = pane:window():window_id()
      local function move_to(win_id)
        local ok, stdout = wezterm.run_child_process({
          'wezterm', 'cli', 'move-pane-to-new-tab',
          '--pane-id', tostring(pane:pane_id()),
          '--window-id', win_id,
        })
        if not ok then return end
        -- The move keeps the pane's id; the CLI also echoes it. Focus it so
        -- the destination window activates the moved pane, not its last tab.
        local moved_id = stdout and stdout:match('%d+') or tostring(pane:pane_id())
        wezterm.run_child_process({
          'wezterm', 'cli', 'activate-pane', '--pane-id', moved_id,
        })
      end
      local choices = {}
      for _, mux_win in ipairs(wezterm.mux.all_windows()) do
        local win_id = mux_win:window_id()
        if win_id ~= cur_win then
          local ntabs = #mux_win:tabs()
          table.insert(choices, {
            id = tostring(win_id),
            label = string.format('win %d / %d tab(s)',
              win_id, ntabs),
          })
        end
      end
      if #choices == 0 then
        -- No other windows: do nothing
        return
      end
      if #choices == 1 then
        move_to(choices[1].id)
        return
      end
      window:perform_action(
        act.InputSelector({
          title = 'Move this pane to a new tab in…',
          choices = choices,
          action = wezterm.action_callback(function(_, _, id, label)
            if not id then return end
            move_to(id)
          end),
        }),
        pane
      )
    end),
  },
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

