data:extend({
  {
    type = "technology",
    name = "tu-rail-modernization",
    icon_size = 256,
    icon = "__train-upgrader__/graphics/tech.png",
    effects = {
      {
        type = "unlock-recipe",
        recipe = "tu-supplier"
      },
      {
        type = "unlock-recipe",
        recipe = "tu-receiver"
      }
    },
    -- UPDATE NOTE: the standalone "rail-signals" technology was removed in 2.0; rail
    -- signals are now unlocked by the "railway" technology, so depend on that instead.
    prerequisites = {"railway", "construction-robotics"},
    unit = {
      count = 100,
      ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
		{"chemical-science-pack", 1}
      },
      time = 30
    },
    order = "c-g-d"
  }
})
