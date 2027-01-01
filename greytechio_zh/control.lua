-- Existing chart tags contain saved strings. Only update original tags at
-- verified vein centres. Never recreate deleted tags or touch the ore itself.
local function migrate()
  if storage.vein_names_version == 1 then return end
  local old = prototypes.mod_data["gtio-cn-original-tags"]
  local md = prototypes.mod_data["fork-ore-veins"]
  if not (old and md and md.data.mode == "map-veins") then return end
  local candidates = {}
  for id, text in pairs(old.data) do candidates[text] = true end
  for _, surface in pairs(game.surfaces) do
    if surface.planet and md.data.planets[surface.planet.name] then
      local tags, positions = {}, {}
      for _, force in pairs(game.forces) do
        for _, tag in pairs(force.find_chart_tags(surface)) do
          if candidates[tag.text] and tag.icon and (tag.icon.type or "item") == "item" and not tag.last_user then
            tags[#tags+1] = tag
            positions[#positions+1] = tag.position
          end
        end
      end
      if #tags > 0 then
        local v = surface.calculate_tile_properties({"gt_vein_id", "gt_vein_cx", "gt_vein_cy"}, positions)
        for i, tag in ipairs(tags) do
          local id = tostring(math.floor(v.gt_vein_id[i] + 0.5))
          local row, p = md.data.veins[id], positions[i]
          if row and tag.valid and tag.text == old.data[id] and tag.icon.name == row.icon
            and math.abs(p.x - v.gt_vein_cx[i]) < 0.01 and math.abs(p.y - v.gt_vein_cy[i]) < 0.01 then
            tag.text = row.text
          end
        end
      end
    end
  end
  storage.vein_names_version = 1
end
script.on_init(migrate)
script.on_configuration_changed(migrate)

