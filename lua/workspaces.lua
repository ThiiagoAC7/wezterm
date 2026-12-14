local wezterm = require("wezterm")
local M = {}

local function switch_to(window, name)
  window:perform_action(
    wezterm.action.SwitchToWorkspace({
      name = name,
    }),
    window:active_pane()
  )
end

local function workspace_names()
  local names = wezterm.mux.get_workspace_names()
  -- keep default as workspace 1
  for i, name in ipairs(names) do
    if name == "default" then
      table.remove(names, i)
      table.insert(names, 1, name)
      break
    end
  end
  return names
end

function M.switch_by_index(window, index)
  local name = workspace_names()[index]
  if name then
    switch_to(window, name)
  end
end

function M.cycle(window, delta)
  local names = workspace_names()
  if #names < 2 then
    return
  end

  local current = window:active_workspace()
  local pos = 0
  for i, name in ipairs(names) do
    if name == current then
      pos = i
      break
    end
  end

  local next_index = ((pos - 1 + delta) % #names) + 1
  switch_to(window, names[next_index])
end

return M
