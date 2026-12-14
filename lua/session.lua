local wezterm = require("wezterm")
local session_manager = require("wezterm-session-manager/session-manager")
local M = {}

local events = {
  save_session = session_manager.save_state,
  restore_session = session_manager.restore_state,
  ["show-workspace-selector"] = session_manager.load_state,
  rename_session = session_manager.rename_state,
  delete_session = session_manager.delete_state,
  quit_session = session_manager.quit_state,
}

function M.register()
  wezterm.on("gui-startup", function()
    session_manager.initialize_workspaces()
  end)

  for event, handler in pairs(events) do
    wezterm.on(event, handler)
  end
end

return M
