script.on_init(function()
  local f = game.forces.player
  f.research_all_technologies()
  local s = game.surfaces.nauvis
  local platform = f.create_space_platform{name="Test",planet="nauvis",starter_pack="space-platform-starter-pack"}
  platform.apply_starter_pack()
  local silo = s.create_entity{name="rocket-silo",position={0,0},force=f}
  silo.rocket_parts=50
  local c=s.create_entity{name="character",position={0,6},force=f}
  storage.c,storage.silo,storage.platform=c,silo,platform
  local inv=defines.inventory
  c.get_inventory(inv.character_armor)[1].set_stack{name="light-armor"}
  c.get_inventory(inv.character_guns)[1].set_stack{name="pistol"}
  c.get_inventory(inv.character_ammo)[1].set_stack{name="firearm-magazine",count=9}
  local main=c.get_inventory(inv.character_main)
  for i=1,#main do main[i].set_stack{name="iron-plate",count=100} end
  storage.n=#main*100+9
  storage.count=0

  local trash=silo.get_inventory(inv.rocket_silo_trash)
  log("FRS trash slots "..#trash)
  assert(#trash==(settings.startup["frs-compact-trash"].value and 20 or 300))
  c.get_inventory(inv.character_trash)[1].set_stack{name="stone",count=7}
  storage.n=storage.n+7
  assert(prototypes.item["iron-plate"].has_flag("excluded-from-character-lift-weight"))
  assert(prototypes.item["firearm-magazine"].has_flag("excluded-from-character-lift-weight"))
  for i=1,#trash-1 do trash[i].set_stack{name="copper-plate",count=100} end
end)

script.on_nth_tick(1,function()
  local s,p,c=storage.silo,storage.platform,storage.c
  local inv=defines.inventory
  local trash=s.get_inventory(inv.rocket_silo_trash)
  if not storage.launched then
    s.energy=100000000
    assert(c.get_inventory(inv.character_main).get_item_count()==storage.n-16)
    assert(c.get_inventory(inv.character_ammo)[1].count==9)
    assert(c.get_inventory(inv.character_trash)[1].count==7)
    if s.rocket_silo_status~=defines.rocket_silo_status.rocket_ready then return end
    assert(s.launch_rocket({type=defines.cargo_destination.station,station=p.hub},c))
    storage.launched=game.tick
    return
  end
  if game.tick-storage.launched<2 then return end
  if not storage.checked then
    assert(trash.get_item_count()>(#trash-1)*100)
    assert(trash.remove{name="copper-plate",count=(#trash-1)*100}==(#trash-1)*100)
    storage.checked=true
  end
  storage.count=storage.count+trash.get_item_count()
  trash.clear()
  if c.surface==p.surface and not storage.arrived then
    assert(c.get_inventory(inv.character_guns)[1].name=="pistol")
    assert(c.get_inventory(inv.character_armor)[1].name=="light-armor")
    assert(c.get_inventory(inv.character_main).is_empty() and c.get_inventory(inv.character_ammo).is_empty() and c.get_inventory(inv.character_trash).is_empty())
    assert(storage.count==storage.n)
    storage.arrived=true
    log("Transferred "..storage.count.." items")
    log("Launch checks PASS")
  end
end)
