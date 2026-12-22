local inv = defines.inventory
local sources = {inv.character_main, inv.character_ammo, inv.character_trash}
local flight = {}

-- Executed only after a passenger launch is ordered. Preserve actual stacks and quality.
function flight.collect(character, silo)
  local job = {silo=silo, surface=silo.surface, position=silo.position, bags={}}
  for _, id in ipairs(sources) do
    local src = character.get_inventory(id)
    if src and not src.is_empty() then
      local bag = game.create_inventory(#src)
      job.bags[#job.bags+1] = {id=id, items=bag}
      for i=1,#src do
        if src[i].valid_for_read then bag[i].swap_stack(src[i]) end
      end
    end
  end
  return job
end

-- Restore old preview saves only. New launches never pause logistics.
function flight.resume(job)
  if job.point and job.point.valid then job.point.enabled = true end
  job.point = nil
end

local function spill(job, bag)
  if bag.is_empty() then return end
  local surface = job.surface.valid and job.surface or game.surfaces[1]
  local position = job.surface.valid and job.position or {0,0}
  for i=1,#bag do
    if bag[i].valid_for_read then
      surface.spill_item_stack{position=position, stack=bag[i], allow_belts=false,
        drop_full_stack=true, use_start_position_on_failure=true}
    end
  end
end

function flight.cancel(job)
  local c = job.character
  for _, entry in ipairs(job.bags) do
    local bag = entry.items
    local dest = c.valid and c.get_inventory(entry.id)
    if dest then
      for i=1,math.min(#dest,#bag) do
        if bag[i].valid_for_read and not dest[i].valid_for_read then dest[i].swap_stack(bag[i]) end
      end
      if not bag.is_empty() then dest.transfer_from_inventory(bag) end
      if not bag.is_empty() then c.get_inventory(inv.character_main).transfer_from_inventory(bag) end
    end
    spill(job,bag)
    bag.destroy()
  end
  flight.resume(job)
end

-- Return the number of items still waiting for space in this silo.
function flight.unload(job)
  local trash = job.silo.valid and job.silo.get_inventory(inv.rocket_silo_trash)
  local pending = 0
  for i=#job.bags,1,-1 do
    local bag = job.bags[i].items
    if trash then trash.transfer_from_inventory(bag) else spill(job, bag) end
    if not trash or bag.is_empty() then
      bag.destroy()
      table.remove(job.bags,i)
    else
      pending = pending + bag.get_item_count()
    end
  end
  return pending
end

return flight
