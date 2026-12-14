-- Complex Chemistry Mod Settings
local cc_settings = require ("cc-settings")

data:extend(
{
	{
		type = "fluid",
		name = "cc-hydrogen-gas",
		subgroup = "fluid",
		default_temperature = 25,
		max_temperature = 100,
		heat_capacity = "0.01kJ",
		base_color = {0.96, 0.96, 0.96, 1.00}, --	#F5F5F5	whitesmoke
		flow_color = {0.00, 0.00, 0.00, 1.00}, --	#000000	black
--		flow_color = {0.57, 0.57, 0.57},--	CHANGE ME
--		flow_color = {0.74, 0.93, 0.57},--	#BCED91	green mist
		visualization_color = {0.96, 0.96, 0.96, 1.00}, --	#F5F5F5	whitesmoke
		icon = "__complex-chemistry__/graphics/icons/fluid/hydrogen-gas-" .. cc_settings.cc_chlorine_gas_icon .. ".png",
--		order = "a[fluid]-d[chemicals]-g[gas]-b[hydrogen-gas]"
		order = "a[fluid]-c[complex-chemistry]-g[gas]-b[hydrogen-gas]"
	},
	{
		type = "fluid",
		name = "cc-chlorine-gas",
		subgroup = "fluid",
		default_temperature = 25,
		max_temperature = 100,
		heat_capacity = "0.01kJ",
		--base_color = {0.74, 0.93, 0.57},--	#BCED91	green mist
		base_color = {0.30, 0.74, 0.20, 1.00},--	#4DBD33	grass
		--flow_color = {0.95, 0.95, 0.95},
		flow_color = {0.74, 0.93, 0.57, 1.00},--	#BCED91	green mist
		visualization_color = {0.51, 0.96, 0.17, 1.00},--	#83F52C	neon green
		icon = "__complex-chemistry__/graphics/icons/fluid/chlorine-gas-" .. cc_settings.cc_hydrogen_gas_icon .. ".png",
		--		order = "a[fluid]-d[chemicals]-g[gas]-f[chlorine-gas]"
		order = "a[fluid]-c[complex-chemistry]-g[gas]-f[chlorine-gas]"
	},
	{
		type = "fluid",
		name = "cc-titanium-tetrachloride",
		subgroup = "fluid",
		default_temperature = 25,
		max_temperature = 135,
		heat_capacity = "0.01kJ",
		--base_color = {0.5, 0.5, 0.5},
		base_color = {0.23, 0.23, 0.23, 1.00},
		flow_color = {0.74, 0.93, 0.57, 1.00},--	#BCED91	green mist
		visualization_color = {0.28, 0.44, 0.33, 1.00},--	#487153	scotland pound
		icon = "__complex-chemistry__/graphics/icons/fluid/titanium-tetrachloride-" .. cc_settings.cc_titanium_tetrachloride_icon .. ".png",
		--		order = "a[fluid]-d[chemicals]-g[lqd]-m[titanium-tetrachloride]"
		order = "a[fluid]-c[complex-chemistry]-l[lqd]-m[titanium-tetrachloride]"
	},
-- 	{
-- 		type = "fluid",
-- 		name = "cc-silicon-tetrachloride",
-- 		subgroup = "fluid",
-- 		default_temperature = 25,
-- 		max_temperature = 55,
-- 		heat_capacity = "0.01kJ",
-- 		base_color = {0.5, 0.5, 0.5},
-- 		flow_color = {0.74, 0.93, 0.57},--	#BCED91	green mist
-- --			visualization_color = {0.74, 0.93, 0.57},--	#BCED91	green mist
-- 		icon = "__complex-chemistry__/graphics/icons/fluid/silicon-tetrachloride.png",
-- 		order = "a[fluid]-d[chemicals]-g[lqd]-j[silicon-tetrachloride]"
-- 	}
}
)

if cc_settings.cc_enable_oil_refinement_overhaul then
	data:extend(
	{
		{
			type = "fluid",
			name = "cc-processed-oil",
			subgroup = "fluid",
			default_temperature = 25,
--			max_temperature = 100,
--			heat_capacity = "0.01kJ",
			base_color = {0.95, 0.95, 0.95},
			flow_color = {0.57, 0.57, 0.77},--	CHANGE ME !!!
			icon = "__complex-chemistry__/graphics/icons/fluid/processed-oil-drop.png",
			order = "a[fluid]-b[oil]-a[crude-oil]-c[processed-oil]"
		},
		{
			type = "fluid",
			name = "cc-sour-gas",
			subgroup = "fluid",
			default_temperature = 25,
--			max_temperature = 100,
--			heat_capacity = "0.01kJ",
			base_color = {0.95, 0.95, 0.95},
			flow_color = {0.17, 0.77, 0.77},--	CHANGE ME !!!
			icon = "__complex-chemistry__/graphics/icons/fluid/sour-gas-cloud.png",
			order = "a[fluid]-b[oil]-f[sour-gas]"
		},
	}
	)
end

if mods["space-age"] then
	data:extend(
	{
		{
			type = "fluid",
			name = "cc-molten-aluminium",
			icon = "__complex-chemistry__/graphics/icons/fluid/molten-aluminium.png",
			subgroup = "fluid",
			order = "b[new-fluid]-b[vulcanus]-e[molten-aluminium]",
			default_temperature = 200,
			max_temperature = 2000,
			heat_capacity = "0.01kJ",
			base_color = {0.83, 0.83, 0.83},
			flow_color = {0.24, 0.24, 0.24},
			auto_barrel = false
		},
		{
			type = "fluid",
			name = "cc-molten-titanium",
			icon = "__complex-chemistry__/graphics/icons/fluid/molten-titanium.png",
			subgroup = "fluid",
			order = "b[new-fluid]-b[vulcanus]-f[molten-titanium]",
			default_temperature = 300,
			max_temperature = 2000,
			heat_capacity = "0.01kJ",
			base_color = {0.52, 0.52, 0.52},
			flow_color = {0.1, 0.1, 0.1},
			auto_barrel = false
		}
	}
	)
end
