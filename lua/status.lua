local wezterm = require("wezterm")
local M = {}

local function active_workspace(window)
  local ok, workspace = pcall(function()
    return window:mux_window():get_workspace()
  end)
  if ok then
    return workspace
  end
  return "Unknown"
end

local function tab_is_zoomed(pane)
  local tab = pane:tab()
  if not tab then
    return false
  end
  for _, pane_info in ipairs(tab:panes_with_info()) do
    if pane_info.is_zoomed then
      return true
    end
  end
  return false
end

function M.register()
  wezterm.on("update-status", function(window, pane)
    local zoom_indicator = ""
    if tab_is_zoomed(pane) then
      zoom_indicator = "[MAX]"
    end

    local label = string.format("%s [%s]", zoom_indicator, active_workspace(window))
    window:set_right_status(wezterm.format({
      { Text = " " .. label .. " " },
    }))
  end)
end

return M
