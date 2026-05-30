-- UPDATE NOTE: Factorio 2.0 requires recipe ingredients to be tables with named
-- keys ({type=, name=, amount=}); the old {"name", count} tuple form was removed.
-- UPDATE NOTE: RecipePrototype::result/result_count were removed in 2.0; use results
-- (each product needs an explicit "type" field).
-- UPDATE NOTE: The logistic chest prototypes were renamed in 2.0:
-- logistic-chest-passive-provider -> passive-provider-chest,
-- logistic-chest-storage -> storage-chest.
data:extend({
  {
    type = "recipe",
    name = "tu-supplier",
    enabled = false,
    energy_required = 5,
    ingredients = {
      {type = "item", name = "passive-provider-chest", amount = 1},
      {type = "item", name = "rail-signal", amount = 1},
      {type = "item", name = "construction-robot", amount = 1}
    },
    results = {
      {type = "item", name = "tu-supplier", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "tu-receiver",
    enabled = false,
    energy_required = 4,
    ingredients = {
      {type = "item", name = "storage-chest", amount = 1},
      {type = "item", name = "rail-chain-signal", amount = 1}
    },
    results = {
      {type = "item", name = "tu-receiver", amount = 1}
    }
  }
})
