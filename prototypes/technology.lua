data:extend({
	{
		type = "technology",
		name = "cc-electrolysis",
		icon = "__complex-chemistry__/graphics/technology/sodium-chloride-tech.png",
		icon_size = 256,
		effects = {
			{
				type="unlock-recipe",
				recipe="cc-sodium-chloride"
			},
			{
				type="unlock-recipe",
				recipe="cc-sodium-chloride-electrolysis"
			},
			{
				type="unlock-recipe",
				recipe="cc-sodium-hydroxide"
			},
			{
				type="unlock-recipe",
				recipe="cc-sodium-hydroxide-neutralization"
			},
			{
				type="unlock-recipe",
				recipe="cc-sodium"
			},
			{
				type="unlock-recipe",
				recipe="cc-hydrogen-gas-from-sodium"
			},
			{
				type="unlock-recipe",
				recipe="cc-solid-fuel-from-hydrogen-gas"
			}
		},
		prerequisites = {"oil-processing"},
		unit = {
			count = 100,
			ingredients = {
				{"automation-science-pack", 1},
				{"logistic-science-pack", 1}
			},
			time = 30
		}
	},
	{
		type = "technology",
		name = "cc-aluminium",
		icon = "__complex-chemistry__/graphics/technology/material-processing-aluminium.png",
		icon_size = 256,
		effects = {
			{
				type="unlock-recipe",
				recipe="cc-electrochemical-furnace"
			},
			{
				type="unlock-recipe",
				recipe="cc-enriched-aluminium-ore"
			},
			{
				type="unlock-recipe",
				recipe="cc-aluminium-plate"
			}
		},
		prerequisites = {"advanced-circuit", "advanced-material-processing"},
		unit = {
			count = 200,
			ingredients = {
				{"automation-science-pack", 1},
				{"logistic-science-pack", 1}
			},
			time = 30
		}
	},
	{
		type = "technology",
		name = "cc-titanium",
		icon = "__complex-chemistry__/graphics/technology/material-processing-titanium.png",
		icon_size = 256,
		effects = {
			{
				type="unlock-recipe",
				recipe="cc-enriched-titanium-ore"
			},
			{
				type="unlock-recipe",
				recipe="cc-titanium-tetrachloride"
			},
			{
				type="unlock-recipe",
				recipe="cc-titanium-plate"
			}
		},
		prerequisites = {"cc-aluminium", "chemical-science-pack"},
		unit = {
			count = 250,
			ingredients = {
				{"automation-science-pack", 1},
				{"logistic-science-pack", 1},
				{"chemical-science-pack", 1}
			},
			time = 30
		}
	}
})
