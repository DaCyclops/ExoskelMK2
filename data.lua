
--ExoskelMK2 Item
local exo2_item = util.table.deepcopy(data.raw.item["exoskeleton-equipment"])
exo2_item.name = "exoskeleton-mk2-equipment"
exo2_item.place_as_equipment_result = "exoskeleton-mk2-equipment"
exo2_item.order = "d[exoskeleton]-a[exoskeleton-mk2-equipment]"
exo2_item.icon = "__ExoskelMK2__/graphics/item-exoskeleton-mk2-equipment.png"
data.raw.item["exoskeleton-mk2-equipment"] = exo2_item

--ExoskelMK2 Recipe
local exo2_recipe =   {
  type = "recipe",
  name = "exoskeleton-mk2-equipment",
  enabled = false,
  energy_required = 10,
  ingredients =
  {
    {type = "item", name = "processing-unit", amount = 50},
    {type = "item", name = "exoskeleton-equipment", amount = 10},
    {type = "item", name = "low-density-structure", amount = 40}
  },
  results = {{type="item", name="exoskeleton-mk2-equipment", amount=1}}
}
data.raw.recipe["exoskeleton-mk2-equipment"] = exo2_recipe

--ExoskelMK2 Equipment
local exo2_equipment = util.table.deepcopy(data.raw["movement-bonus-equipment"]["exoskeleton-equipment"])
exo2_equipment.name = "exoskeleton-mk2-equipment"
exo2_equipment.energy_consumption = "340kW"
exo2_equipment.movement_bonus = 0.5
exo2_equipment.sprite.filename = "__ExoskelMK2__/graphics/equipment-exoskeleton-mk2-equipment.png"
data.raw["movement-bonus-equipment"]["exoskeleton-mk2-equipment"] = exo2_equipment

--ExoskelMK2 Technology
local exo2_tech = {
  type = "technology",
  name = "exoskeleton-mk2-equipment",
  icons = util.technology_icon_constant_equipment("__ExoskelMK2__/graphics/tech-exoskeleton-mk2-equipment.png"),
  prerequisites = {"exoskeleton-equipment", "low-density-structure", "utility-science-pack"},
  effects =
  {
    {
      type = "unlock-recipe",
      recipe = "exoskeleton-mk2-equipment"
    }
  },
  unit =
  {
    count = 150,
    ingredients = {{"automation-science-pack", 1}, {"logistic-science-pack", 1}, {"chemical-science-pack", 1}, {"utility-science-pack", 1}},
    time = 30
  }
}
data.raw.technology["exoskeleton-mk2-equipment"] = exo2_tech