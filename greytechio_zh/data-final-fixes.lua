local md = data.raw["mod-data"] and data.raw["mod-data"]["fork-ore-veins"]
if not (md and md.data and md.data.veins) then return end
local names = require("vein-names")
local previous = {}

-- The upstream generic ore template receives a literal English material.
for name, resource in pairs(data.raw.resource) do
  local label = resource.localised_name
  if name:sub(1, 7) == "gt-ore-" and type(label) == "table" and label[1] == "entity-name.gt-ore" then
    resource.localised_name = {"?", {"entity-name." .. name}, label}
  end
end

for id, row in pairs(md.data.veins) do
  local cn = names[row.control]
  if cn and type(row.text) == "string" and row.text:sub(-5) == " Vein" then
    previous[id] = row.text

    row.text = cn
  end
end
data:extend({{type="mod-data", name="gtio-cn-original-tags", data=previous}})


-- Some mixes share an English label (e.g. Galena). Resolve within a world.
local worlds = {}
for planet, info in pairs(md.data.planets) do
  local keys = {}
  worlds[planet] = keys
  for _, id in ipairs(info.veins) do
    local text = previous[tostring(id)]
    if text then
      keys[text:sub(1, -6)] = md.data.veins[tostring(id)].control:sub(9)
    end
  end
end

local function first_world(line)
  if type(line) ~= "table" then return end
  if line[1] == "" then return first_world(line[2]) end
  if type(line[1]) == "string" then return line[1]:match("^space%-location%-name%.(.+)$") end
end

-- Gregtorio reuses subtrees in fallback descriptions.
local seen = {}
local function translate(line, keys)
  if type(line) ~= "table" or seen[line] then return end
  if line[1] == "fork-vein.found-in-vein" then
    local key = keys and keys[line[2]]
    if key then return {"?", {"gtio-cn-vein." .. key, line[3]}, line} end
    return
  end
  if line[1] == "fork-vein.found-on-world" then keys = worlds[first_world(line[2])] end
  seen[line] = true
  for i, child in ipairs(line) do
    local replacement = translate(child, keys)
    if replacement then line[i] = replacement end
  end
end
for _, item in pairs(data.raw.item) do
  if item.localised_description then translate(item.localised_description) end
end

local mine = data.raw["mod-data"]["fork-electric-mine"]
local classic = mine and mine.data.classic

local unique = {}
for id, text in pairs(previous) do
  local label = text:sub(1,-6)
  if unique[label] == nil then unique[label] = md.data.veins[id].control:sub(9)
  else unique[label] = false end
end

for name, recipe in pairs(data.raw.recipe) do
  local label = recipe.localised_name
  local template = type(label) == "table" and label[1]
  if type(template) == "string" and template:match("^recipe%-name%.gt%-vein%-") then
    local entry = classic and classic[name]
    local keys = entry and entry.planets and worlds[entry.planets[1]]
    local key = (keys and keys[label[2]]) or unique[label[2]]
    if key then
      recipe.localised_name = {"?", {"gtio-cn-actions." .. template:sub(13), {"gtio-cn-mix." .. key}}, label}
    end
  elseif (template == "recipe-name.fork-space-mining" or template == "recipe-name.fork-gas-siphon") and type(label[2]) == "string" then
    local key = label[2]:lower():gsub(" ", "-")
    label[2] = {"?", {"gtio-cn-space." .. key}, label[2]}
  end
end

