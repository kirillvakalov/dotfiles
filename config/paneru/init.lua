paneru.setup({
  options = {
    preset_column_widths = { 0.33, 0.5, 1.0 },
  },
  bindings = {
    ['window focus west'] = 'alt - h',
    ['window focus east'] = 'alt - l',
    ['window swap west'] = 'alt + shift - h',
    ['window swap east'] = 'alt + shift - l',
    ['window resize'] = 'alt - r',
    ['window manage'] = 'alt - f', -- Toggle floating mode
    ['window virtualnum 1'] = 'alt - 1',
    ['window virtualnum 2'] = 'alt - 2',
    ['window virtualnum 3'] = 'alt - 3',
    ['window virtualnum 4'] = 'alt - 4',
  },
  decorations = { workspace_popup_status = false },
  -- Do not manage any windows by default
  windows = { all = { title = '.*', floating = true } },
})

-- Add bundle IDs here for apps whose windows should tile
local tiled_apps = {
  ['com.google.Chrome'] = true,
  ['com.tinyspeck.slackmacgap'] = true,
  ['com.superlogical.rex'] = true,
}

-- Keep work Chrome window to the left of personal Chrome
local function order_chrome(ws)
  local function profile(name)
    return ws:find(function(w)
      return w.bundle_id == 'com.google.Chrome'
        and not w.floating
        and (w.title or ''):sub(-#name) == name
    end)
  end

  local work = profile('Kirill (realadvisor.com)')
  local personal = profile('Kirill (kirill.website)')

  if work and personal and ws:workspace_of(work.id) == ws:workspace_of(personal.id) then
    local left, right = ws:column_of(work.id), ws:column_of(personal.id)
    if left and right and left > right then return ws:swap(work.id, personal.id) end
  end

  return ws
end

paneru.on('window_spawned', function(event, ws)
  if tiled_apps[event.bundle_id] then
    return order_chrome(ws:sink(event.window_id))
  end
end)

paneru.on('window_title_changed', function(_, ws) return order_chrome(ws) end)
paneru.on('window_focused', function(_, ws) return order_chrome(ws) end)
