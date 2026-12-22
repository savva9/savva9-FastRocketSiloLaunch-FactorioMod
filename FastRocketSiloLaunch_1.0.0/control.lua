local flight = require("flight")

local function init()

  storage.overflow = storage.overflow or {}
  for _, p in pairs(game.players) do
    local button = p.gui.relative.frsl_destination
    if button then button.destroy() end
  end
  local old = storage._migrated and storage._migrated.FastRocketStart
  if old then
    for _, job in ipairs(old.overflow or {}) do
      storage.overflow[#storage.overflow+1] = job
    end
    for _, job in pairs(old.reserved or {}) do
      if job.character.valid and job.character.cargo_pod then
        flight.resume(job)
        storage.overflow[#storage.overflow+1] = job
      else
        flight.cancel(job)
      end
    end
    for _, job in pairs(old.jobs or {}) do
      if job.restore and job.point.valid then job.point.enabled = true end
    end
    storage._migrated.FastRocketStart = nil
    for _, p in pairs(game.players) do
      local panel = p.gui.relative.frs_panel
      if panel then panel.destroy() end
    end
  end
end
script.on_init(init)
script.on_configuration_changed(init)

-- A preview save may have been made with the silo open and stacks held in reserve.
local function finish_preview()
  for _, job in pairs(storage.reserved or {}) do
    if job.character.valid and job.character.cargo_pod then
      flight.resume(job)
      storage.overflow[#storage.overflow+1] = job
    else
      flight.cancel(job)
    end
  end
  storage.reserved = nil
end

script.on_event(defines.events.on_rocket_launch_ordered, function(e)
  local pod = e.rocket.attached_cargo_pod
  local passenger = pod and pod.get_passenger()
  local player = e.player_index and game.get_player(e.player_index)
  local character = passenger or (player and player.character)
  if not character or not character.valid or character.type ~= "character" then return end
  if storage.reserved then finish_preview() end
  local job = flight.collect(character, e.rocket_silo)
  local count = flight.unload(job)
  if count > 0 then
    storage.overflow[#storage.overflow+1] = job
    player = player or character.player
    if player then player.print({"frsl.pending",count}) end
  end
end)

script.on_nth_tick(30, function()
  if storage.reserved then finish_preview() end
  local i = 1
  while i <= #storage.overflow do
    if flight.unload(storage.overflow[i]) == 0 then table.remove(storage.overflow, i)
    else i = i + 1 end
  end
end)
