local wezterm = require("wezterm")
local act = wezterm.action
local workspaces = require("lua.workspaces")
local smart_splits = wezterm.plugin.require("https://github.com/smart-splits-nvim/backend-wezterm")

local M = {}

local keys = {
  -- tabs
  {
    key = "t",
    mods = "ALT",
    action = act.PromptInputLine({
      description = "rename tab",
      action = wezterm.action_callback(function(window, pane, line)
        if line then
          window:active_tab():set_title(line)
        end
      end),
    }),
  },

  -- splits
  {
    key = "n",
    mods = "ALT",
    action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
  },
  {
    key = "N",
    mods = "ALT",
    action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
  },

  -- zoom
  {
    key = "m",
    mods = "ALT",
    action = act.TogglePaneZoomState,
  },

  -- copy mode, or passthrough to nvim
  {
    key = "v",
    mods = "ALT|SHIFT",
    action = wezterm.action_callback(function(window, pane)
      local function is_vim()
        return pane:get_user_vars().IS_NVIM == "true"
      end

      if is_vim() then
        window:perform_action(wezterm.action.SendKey({ key = "v", mods = "ALT|SHIFT" }), pane)
      else
        window:perform_action(wezterm.action.ActivateCopyMode, pane)
      end
    end),
  },

  -- sessions
  {
    key = "a",
    mods = "ALT",
    action = act.AttachDomain("unix"),
  },
  {
    key = "d",
    mods = "ALT",
    action = act.DetachDomain({ DomainName = "unix" }),
  },
  {
    key = "r",
    mods = "ALT|SHIFT",
    action = act({ EmitEvent = "rename_session" }),
  },
  {
    key = "s",
    mods = "ALT|SHIFT",
    action = act({ EmitEvent = "save_session" }),
  },
  {
    key = "c",
    mods = "ALT",
    action = act({ EmitEvent = "show-workspace-selector" }),
  },
  {
    key = "r",
    mods = "ALT",
    action = act({ EmitEvent = "restore_session" }),
  },
  {
    key = "d",
    mods = "ALT|SHIFT",
    action = act({ EmitEvent = "delete_session" }),
  },
  {
    key = "q",
    mods = "ALT|SHIFT",
    action = act({ EmitEvent = "quit_session" }),
  },

  -- workspaces
  {
    key = "Tab",
    mods = "ALT",
    action = wezterm.action_callback(function(window)
      workspaces.cycle(window, 1)
    end),
  },
  {
    key = "Tab",
    mods = "ALT|SHIFT",
    action = wezterm.action_callback(function(window)
      workspaces.cycle(window, -1)
    end),
  },
}

for i = 1, 9 do
  table.insert(keys, {
    key = tostring(i),
    mods = "ALT",
    action = wezterm.action_callback(function(window)
      workspaces.switch_by_index(window, i)
    end),
  })
end

function M.apply(config)
  config.keys = keys
  smart_splits.apply_to_config(config, {
    direction_keys = { "h", "j", "k", "l" },
    modifiers = {
      move = "ALT",
      resize = "ALT|SHIFT",
    },
  })
end

return M
