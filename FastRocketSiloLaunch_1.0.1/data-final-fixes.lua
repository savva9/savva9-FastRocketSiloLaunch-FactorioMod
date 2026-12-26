local compact = settings.startup["frs-compact-trash"].value
for _, silo in pairs(data.raw["rocket-silo"]) do
  if silo.launch_to_space_platforms then
    if compact then
      silo.logistic_trash_inventory_size = 20
    else
      silo.logistic_trash_inventory_size = math.max(300, silo.logistic_trash_inventory_size or 0)
    end
  end
end

-- Let the native passenger selector accept carried items. Cargo weights stay unchanged.
local passenger_flag = "excluded-from-character-lift-weight"
for kind in pairs(defines.prototypes.item) do
  for _, item in pairs(data.raw[kind] or {}) do
    local flags = item.flags or {}
    local present = false
    for _, value in pairs(flags) do
      if value == passenger_flag then present = true break end
    end
    if not present then
      item.flags = flags
      flags[#flags + 1] = passenger_flag
    end
  end
end
