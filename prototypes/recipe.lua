--local util = require("__enriching-industry__.api")

-- Complex Chemistry Mod Settings
local cc_settings = require ("cc-settings")

data:extend(
{
	{
		type = "recipe",
		name = "cc-electrochemical-furnace",
		enabled = false,
		energy_required = 1,
		ingredients =
		{
			{type = "item", name = "steel-plate", amount = 8},
			{type = "item", name = "stone-brick", amount = 8},
			{type = "item", name = "advanced-circuit", amount = 3},
			{type = "item", name = "pipe", amount = 5}
		},
		results = {{type="item", name="cc-electrochemical-furnace", amount=1}}
	},
--======================= SALT ======================= SALT ======================= SALT
	{
		type = "recipe",
		name = "cc-sodium-chloride",
		categories = {"chemistry"},--ADD "cryogenics"
		order = "h[chem]-c[salt-ore]-b[sodium-chloride-from-stone]",
		energy_required = cc_settings.cc_fc_sodium_chloride_signal_lightning_amount,
		ingredients = {
			{type="item", name="stone", amount=cc_settings.cc_fc_sodium_chloride_stone_amount},
			{type="fluid", name="water", amount=cc_settings.cc_fc_sodium_chloride_water_amount},
		},
		results = {
			{type="item", name="cc-sodium-chloride", amount=cc_settings.cc_fc_sodium_chloride_sodium_chloride_amount},
--			{type="item", name="cc-sodium-chloride", amount=1, extra_count_fraction=0.5},
--			{type="item", name="stone", amount=1, independent_probability=0.2}
		},
		main_product = "cc-sodium-chloride",
		allow_productivity = true,
		enabled = false,
		hidden = cc_settings.cc_resource_sodium_chloride,
		hide_from_player_crafting = cc_settings.cc_hide_chemical_intermediates_from_player_crafting,
		crafting_machine_tint =
		{
			primary = {0.75, 0.94, 1.00, 1.00},--	#BFEFFF	light blue1
			secondary = {1.00, 0.98, 0.80, 1.00},--	#FFFACD	lemonchiffon
			tertiary = {0.99, 0.96, 0.90, 1.00},--	#FDF5E6	oldlace
			quaternary = {0.70, 0.53, 0.28, 1.00},--	#B28647	cappuccino
		}
	},
	{
		type = "recipe",
		name = "cc-sodium-chloride-electrolysis",
		--icon = "__complex-chemistry__/graphics/icons/recipe/sodium-chloride-electrolysis.png",
		icons = {
			{icon="__complex-chemistry__/graphics/icons/sodium-chloride.png", scale=0.3125, shift={0, -6}},
			{icon="__complex-chemistry__/graphics/icons/fluid/chlorine-gas-" .. cc_settings.cc_chlorine_gas_icon .. ".png", scale=0.25*cc_settings.cc_chlorine_gas_icon_scale, shift={-8, 8}, draw_background=true},
			{icon="__complex-chemistry__/graphics/icons/fluid/hydrogen-gas-" .. cc_settings.cc_hydrogen_gas_icon .. ".png", scale=0.25*cc_settings.cc_hydrogen_gas_icon_scale, shift={8, 8}, draw_background=true}
		},
		categories = {"chemistry"},--ADD "cryogenics"
		energy_required = cc_settings.cc_fc_sodium_chloride_electrolysis_signal_lightning_amount,
		ingredients = {
			{type="item", name="cc-sodium-chloride", amount=cc_settings.cc_fc_sodium_chloride_electrolysis_sodium_chloride_amount},
			{type="fluid", name="water", amount=cc_settings.cc_fc_sodium_chloride_electrolysis_water_amount},
		},
		results = {
			{type="item", name="cc-sodium-hydroxide", amount=cc_settings.cc_fc_sodium_chloride_electrolysis_sodium_hydroxide_amount},
			{type="fluid", name="cc-chlorine-gas", amount=cc_settings.cc_fc_sodium_chloride_electrolysis_chlorine_gas_amount},
			{type="fluid", name="cc-hydrogen-gas", amount=cc_settings.cc_fc_sodium_chloride_electrolysis_hydrogen_gas_amount},
		},
		main_product = "cc-chlorine-gas",
		allow_productivity = true,
		enabled = false,
		subgroup = "fluid-recipes",
--		order = "f[chemistry]-c[chlorine-gas]",
		order = "d[complex-chemistry]-c[sodium-chloride-electrolysis]",
		crafting_machine_tint =
		{
			primary = {0.30, 0.74, 0.20, 1.00},--	#4DBD33	grass
			--primary = {0.74, 0.93, 0.57, 1.00},--	#BCED91	green mist
			--primary = {0.51, 0.96, 0.17, 1.00},--	#83F52C	neon green
			secondary = {1.00, 1.00, 1.00, 1.00},--	#FFFFFF	white
			tertiary = {0.96, 0.96, 0.96, 1.00}, --	#F5F5F5	whitesmoke
			quaternary = {0.80, 1.00, 0.80, 1.00},--	#CCFFCC	offwhitegreen
			--quaternary = {0.39, 0.82, 0.96, 1.00},--	#63D1F4	surf
		}
	},
	{
		type = "recipe",
		name = "cc-sodium-hydroxide",
--		icon = "__complex-chemistry__/graphics/icons/sodium-hydroxide.png",
		categories = {"chemistry"},--ADD "cryogenics"
		energy_required = cc_settings.cc_fc_sodium_chloride_electrolysis_signal_lightning_amount,
		emissions_multiplier = 3,
		ingredients = {
			{type="item", name="cc-sodium-chloride", amount=cc_settings.cc_fc_sodium_chloride_electrolysis_sodium_chloride_amount},
			{type="fluid", name="water", amount=cc_settings.cc_fc_sodium_chloride_electrolysis_water_amount},
		},
		results = {
			{type="item", name="cc-sodium-hydroxide", amount=cc_settings.cc_fc_sodium_chloride_electrolysis_sodium_hydroxide_amount},
		},
		main_product = "cc-sodium-hydroxide",
		allow_productivity = true,
		enabled = false,
		hide_from_player_crafting = cc_settings.cc_hide_chemical_intermediates_from_player_crafting,
		--subgroup = "fluid-recipes",
		--order = "f[chemistry]-d[sodium-hydroxide]",
		--order = "d[complex-chemistry]-d[sodium-hydroxide]",
		crafting_machine_tint =
		{
			primary = {0.30, 0.74, 0.20, 1.00},--	#4DBD33	grass
			--primary = {0.74, 0.93, 0.57, 1.00},--	#BCED91	green mist
			--primary = {0.51, 0.96, 0.17, 1.00},--	#83F52C	neon green
			secondary = {1.00, 1.00, 1.00, 1.00},--	#FFFFFF	white
			tertiary = {0.96, 0.96, 0.96, 1.00}, --	#F5F5F5	whitesmoke
			quaternary = {0.51, 0.96, 0.17, 1.00},--	#83F52C	neon green
			--quaternary = {0.80, 1.00, 0.80, 1.00},--	#CCFFCC	offwhitegreen
			--quaternary = {0.39, 0.82, 0.96, 1.00},--	#63D1F4	surf
		}
	},
	{
		type = "recipe",
		name = "cc-sodium-hydroxide-neutralization",
		icon = "__complex-chemistry__/graphics/icons/recipe/sodium-hydroxide-neutralization.png",
		categories = {"chemistry"},--ADD "cryogenics"
		energy_required = 1,
		ingredients = {
			{type="item", name="cc-sodium-hydroxide", amount=2},
			{type="fluid", name="sulfuric-acid", amount=10},
			--{type="fluid", name="water", amount=40}
		},
		results = {
			{type="fluid", name="steam", amount=100, temperature = 165}
		},
		main_product = "steam",
		allow_productivity = true,
		enabled = false,
		hidden = not cc_settings.cc_enable_recipe_sodium_hydroxide_neutralization,
		subgroup = "fluid-recipes",
		--		order = "f[chemistry]-e[sodium-hydroxide-neutralization]",
		order = "d[complex-chemistry]-f[sodium-hydroxide-neutralization]",
		crafting_machine_tint =
		{
			primary = {r = 1.000, g = 1.000, b = 1.000, a = 1.000}, -- #fefeffff
			secondary = {r = 0.271, g = 0.271, b = 0.271, a = 1.000}, -- #c4c4c4ff
			tertiary = {r = 0.068, g = 0.065, b = 0.062, a = 1.000}, -- #c3a9c2ff
			quaternary = {r = 0.000, g = 0.000, b = 0.000, a = 1.000}, -- #000000ff
		}
	},
	{
		type = "recipe",
		name = "cc-sodium",
		categories = {"smelting"},
		energy_required = cc_settings.cc_fc_sodium_signal_lightning_amount,
		ingredients = {
			{type="item", name="cc-sodium-hydroxide", amount=cc_settings.cc_fc_sodium_sodium_hydroxide_amount},
		},
		results = {
			{type="item", name="cc-sodium", amount=cc_settings.cc_fc_sodium_sodium_amount},
		},
		allow_productivity = true,
		auto_recycle = false,
		enabled = false,
		hide_from_player_crafting = cc_settings.cc_hide_chemical_intermediates_from_player_crafting
	},
	{
		type = "recipe",
		name = "cc-hydrogen-gas-from-sodium",
		categories = {"chemistry"},--ADD "cryogenics"
		energy_required = cc_settings.cc_fc_hydrogen_gas_from_sodium_signal_lightning_amount,
		ingredients = {
			{type="item", name="cc-sodium", amount=cc_settings.cc_fc_hydrogen_gas_from_sodium_sodium_amount},
			{type="fluid", name="water", amount=cc_settings.cc_fc_hydrogen_gas_from_sodium_water_amount},
		},
		results = {
			{type="fluid", name="cc-hydrogen-gas", amount=cc_settings.cc_fc_hydrogen_gas_from_sodium_hydrogen_gas_amount},
		},
		main_product = "cc-hydrogen-gas",
		allow_productivity = true,
		enabled = false,
		subgroup = "fluid-recipes",
		--		order = "f[chemistry]-g[hydrogen-gas-from-sodium]",
		order = "d[complex-chemistry]-i[hydrogen-gas-from-sodium]",
		crafting_machine_tint =
		{
			primary = {0.75, 0.75, 0.75, 1.00},--	#C0C0C0	silver
			secondary = {1.00, 1.00, 1.00, 1.00},--	#FFFFFF	white
			tertiary = {0.75, 0.75, 0.75, 1.00},--	#C0C0C0	silver
			quaternary = {0.75, 0.94, 1.00, 1.00},--	#BFEFFF	light blue1
			--quaternary = {0.39, 0.82, 0.96, 1.00},--	#63D1F4	surf
		},
	},
--======================= ALU ======================= ALU ======================= ALU
	{
		type = "recipe",
		name = "cc-enriched-aluminium-ore",
		categories = {"chemistry"},--ADD "cryogenics"
		energy_required = cc_settings.cc_fc_enriched_aluminium_ore_signal_lightning_amount,
		ingredients = {
--			{type="item", name=cc_settings.cc_enriched_aluminium_ore_ingredient, amount=5},
			{type="item", name=cc_settings.cc_enriched_aluminium_ore_ingredient, amount=cc_settings.cc_fc_enriched_aluminium_ore_iron_ore_amount},
			{type="item", name="cc-sodium-hydroxide", amount=cc_settings.cc_fc_enriched_aluminium_ore_sodium_hydroxide_amount},
			{type="fluid", name="water", amount=cc_settings.cc_fc_enriched_aluminium_ore_water_amount},
		},
		results = {
			{type="item", name="cc-enriched-aluminium-ore", amount=cc_settings.cc_fc_enriched_aluminium_ore_enriched_aluminium_ore_amount},
		},
		main_product = "cc-enriched-aluminium-ore",
		allow_productivity = true,
		auto_recycle = false,
		enabled = false,
		hide_from_player_crafting = cc_settings.cc_hide_chemical_intermediates_from_player_crafting,
		crafting_machine_tint =
		{
			primary = {0.91, 0.78, 0.65, 1.00},--	#E7C6A5	espresso
			secondary = {1.00, 0.98, 0.94, 1.00},--	#FFFAF0	floralwhite
			tertiary = {0.75, 0.75, 0.75, 1.00},--	#C0C0C0	silver
			quaternary = {0.39, 0.72, 1.00, 1.00},--	#63B8FF	steelblue1
		}
	},
	{
		type = "recipe",
		name = "cc-aluminium-plate",
		categories = {"kiln-smelting"},
		energy_required = cc_settings.cc_fc_aluminium_plate_signal_lightning_amount,
		ingredients = {
--			{type="item", name=cc_settings.cc_coal_ingredient, amount=1}
			{type="item", name=cc_settings.cc_coal_ingredient, amount=cc_settings.cc_fc_aluminium_plate_coal_amount},
			{type="item", name="cc-enriched-aluminium-ore", amount=cc_settings.cc_fc_aluminium_plate_enriched_aluminium_ore_amount},
		},
		results = {
			{type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_aluminium_plate_aluminium_plate_amount},
		},
		allow_productivity = true,
		auto_recycle = false,
		enabled = false,
		crafting_machine_tint =
		{
			primary = {1.00, 0.98, 0.94, 1.00},--	#FFFAF0	floralwhite
			secondary = {0.91, 0.78, 0.65, 1.00},--	#E7C6A5	espresso
			--secondary = {0.93, 0.74, 0.57},
		}
	},
--======================= TITAN ======================= TITAN ======================= TITAN
	{
		type = "recipe",
		name = "cc-enriched-titanium-ore",
		categories = {"chemistry"},--ADD "cryogenics"
--		subgroup = "fluid-recipes",
--		order = "f[chemistry]-m[titanium-extraction]",
		energy_required = cc_settings.cc_fc_enriched_titanium_ore_signal_lightning_amount,
		ingredients = {
--			{type="item", name=cc_settings.cc_enriched_titanium_ore_ingredient, amount=5},
			{type="item", name=cc_settings.cc_enriched_titanium_ore_ingredient, amount=cc_settings.cc_fc_enriched_titanium_ore_copper_ore_amount},
			{type="fluid", name="sulfuric-acid", amount=cc_settings.cc_fc_enriched_titanium_ore_sulfuric_acid_amount},
		},
		results = {
			{type="item", name="cc-enriched-titanium-ore", amount=cc_settings.cc_fc_enriched_titanium_ore_enriched_titanium_ore_amount},
		},
		main_product = "cc-enriched-titanium-ore",
		allow_productivity = true,
		auto_recycle = false,
		enabled = false,
		hide_from_player_crafting = cc_settings.cc_hide_chemical_intermediates_from_player_crafting,
		crafting_machine_tint =
		{
			primary = {0.66, 0.66, 0.66, 1.00}, --	#A9A9A9	darkgray
			secondary = {0.83, 0.83, 0.83, 1.00}, --	#D3D3D3	lightgray
			tertiary = {1.00, 1.00, 0.67, 1.00}, --	#FFFFAA	popcornyellow
			--tertiary = {0.98, 0.93, 0.36, 1.00}, --	#FBEC5D	corn
			quaternary = {0.72, 0.45, 0.20, 1.00}, --	#B87333	copper
			--quaternary = {0.97, 0.46, 0.19, 1.00}, --	#F87531	orange crush
		}
	},
	{
		type = "recipe",
		name = "cc-titanium-tetrachloride",
		categories = {"chemistry"},--ADD "cryogenics"
		subgroup = "fluid-recipes",
		--		order = "f[chemistry]-m[titanium-tetrachloride]",
		order = "d[complex-chemistry]-m[titanium-tetrachloride]",
		energy_required = cc_settings.cc_fc_titanium_tetrachloride_signal_lightning_amount,
		ingredients = {
--			{type="item", name=cc_settings.cc_coal_ingredient, amount=1},
			{type="item", name="cc-enriched-titanium-ore", amount=cc_settings.cc_fc_titanium_tetrachloride_enriched_titanium_ore_amount},
			{type="item", name=cc_settings.cc_coal_ingredient, amount=cc_settings.cc_fc_titanium_tetrachloride_coal_amount},
			{type="fluid", name="cc-chlorine-gas", amount=cc_settings.cc_fc_titanium_tetrachloride_chlorine_gas_amount},
		},
		results = {
			{type="fluid", name="cc-titanium-tetrachloride", amount=cc_settings.cc_fc_titanium_tetrachloride_titanium_tetrachloride_amount},
		},
		main_product = "cc-titanium-tetrachloride",
		allow_productivity = true,
		auto_recycle = false,
		enabled = false,
		crafting_machine_tint =
		{
			primary = {0.66, 0.66, 0.66, 1.00}, --	#A9A9A9	darkgray
			--secondary = {0.51, 0.96, 0.17, 1.00},--	#83F52C	neon green
			--secondary = {0.74, 0.93, 0.57, 1.00},--	#BCED91	green mist
			secondary = {0.30, 0.74, 0.20, 1.00},--	#4DBD33	grass
			--tertiary = {0.51, 0.96, 0.17, 1.00},--	#83F52C	neon green
			tertiary = {0.74, 0.93, 0.57, 1.00},--	#BCED91	green mist
			quaternary = {0.00, 0.00, 0.00, 1.00}, -- #000000	black
		}
	},
	{
		type = "recipe",
		name = "cc-titanium-plate",
		categories = {"kiln-smelting-with-fluid"},
		energy_required = cc_settings.cc_fc_titanium_plate_signal_lightning_amount,
		ingredients = {
			{type="fluid", name="cc-titanium-tetrachloride", amount=cc_settings.cc_fc_titanium_plate_titanium_tetrachloride_amount},
			{type="item", name="cc-sodium", amount=cc_settings.cc_fc_titanium_plate_sodium_amount},
		},
		results = {
			{type="item", name="cc-titanium-plate", amount=cc_settings.cc_fc_titanium_plate_titanium_plate_amount},
			{type="item", name="cc-sodium-chloride", amount=cc_settings.cc_fc_titanium_plate_sodium_chloride_amount},
		},
		main_product = "cc-titanium-plate",
		allow_productivity = true,
		auto_recycle = false,
		enabled = false,
		crafting_machine_tint =
		{
			--primary = {0.30, 0.74, 0.20, 1.00},--	#4DBD33	grass
			primary = {0.51, 0.96, 0.17, 1.00},--	#83F52C	neon green
			secondary = {1.00, 1.00, 1.00, 1.00},--	#FFFFFF	white
			--secondary = {0.74, 0.93, 0.57},
		}
	},
--======================= MISC ======================= MISC ======================= MISC
	{
		type = "recipe",
		name = "cc-solid-fuel-from-hydrogen-gas",
		icons = {
			{icon="__base__/graphics/icons/solid-fuel.png"},
			{icon="__complex-chemistry__/graphics/icons/fluid/hydrogen-gas-" .. cc_settings.cc_hydrogen_gas_icon .. ".png", shift={-8, -8}, scale=0.25*cc_settings.cc_hydrogen_gas_icon_scale, draw_background=true, floating=true}
		},
		categories = {"chemistry"},
		subgroup = "fluid-recipes",
		--		order = "f[chemistry]-m[hydrogen-gas]",
		order = "b[fluid-chemistry]-c[solid-fuel-from-hydrogen-gas]",
		energy_required = cc_settings.cc_fc_solid_fuel_from_hydrogen_gas_signal_lightning_amount,
		ingredients = {
--			{type="item", name=cc_settings.cc_coal_ingredient, amount=2},
			{type="item", name=cc_settings.cc_coal_ingredient, amount=cc_settings.cc_fc_solid_fuel_from_hydrogen_gas_coal_amount},
			{type="fluid", name="cc-hydrogen-gas", amount=cc_settings.cc_fc_solid_fuel_from_hydrogen_gas_hydrogen_gas_amount},
		},
		results = {
			{type="item", name="solid-fuel", amount=cc_settings.cc_fc_solid_fuel_from_hydrogen_gas_solid_fuel_amount},
		},
		main_product = "solid-fuel",
		allow_productivity = true,
		auto_recycle = false,
		enabled = false,
		crafting_machine_tint =
		{
			primary = {0.768, 0.631, 0.768, 1.000},
			secondary = {0.659, 0.592, 0.678, 1.000},
			tertiary = {1.00, 1.00, 1.00, 1.00},--	#FFFFFF	white
			quaternary = {0.00, 0.00, 0.00, 1.00}, -- #000000	black
		}
	}
}
)

if cc_settings.cc_enable_oil_refinement_overhaul then
	data:extend(
	{
		{
			type = "recipe",
			name = "cc-basic-crude-oil-processing",
			icons = {
				{icon="__complex-chemistry__/graphics/icons/empty.png"},
				{icon="__base__/graphics/icons/fluid/crude-oil.png", scale=0.296875, shift={0, -13/2}, draw_background=true, floating=true},
				{icon=cc_settings.cc_petroleum_gas_icon_path, scale=0.296875, shift={-8, 8}, draw_background=true, floating=true},
				{icon="__complex-chemistry__/graphics/icons/fluid/sour-gas-cloud.png", scale=0.296875, shift={8, 8}, draw_background=true, floating=true}
			},
			categories = {"oil-processing"},
			subgroup = "fluid-recipes",
--			order = "a[rng-processing]-a[bas-natural-gas-processing]",
			order = "a[oil-processing]-a[crude-oil-processing]-c[basic]",
			enabled = false,
			allow_productivity = true,
			energy_required = 5,
			ingredients =
			{
				{type = "fluid", name = "crude-oil", amount = 100, fluidbox_index = 2}
			},
			results =
			{
				{type = "fluid", name = "cc-sour-gas", amount = 10, fluidbox_index = 1},
				{type = "fluid", name = "petroleum-gas", amount = 45, fluidbox_index = 3}
			},
			main_product = "petroleum-gas"
		},
		{
			type = "recipe",
			name = "cc-advanced-crude-oil-processing",
			icons = {
				{icon="__complex-chemistry__/graphics/icons/empty.png"},
				{icon="__complex-chemistry__/graphics/icons/fluid/hydrogen-gas-" .. cc_settings.cc_hydrogen_gas_icon .. ".png", shift={-8/2, -17/2}, scale=0.234375*cc_settings.cc_hydrogen_gas_icon_scale, draw_background=true, floating=true},
				{icon="__base__/graphics/icons/fluid/crude-oil.png", scale=0.234375, shift={8/2, -17/2}, draw_background=true, floating=true},
				{icon="__complex-chemistry__/graphics/icons/fluid/sour-gas-cloud.png", scale=0.296875, shift={8, 8}, draw_background=true, floating=true},
				{icon=cc_settings.cc_advanced_crude_oil_processing_gas_icon_path, scale=0.296875, shift={-8, 8}, draw_background=true, floating=true},
				{icon="__complex-chemistry__/graphics/icons/fluid/processed-oil-drop.png", scale=0.234375, shift={0, 15/2}, draw_background=true, floating=true}
			},
-- 			icons = {
-- 				{icon="__complex-chemistry__/graphics/icons/empty.png"},
-- 				{icon="__complex-chemistry__/graphics/icons/fluid/hydrogen-gas-" .. cc_settings.cc_hydrogen_gas_icon .. ".png", shift={-8/2, -17/2}, scale=0.234375*cc_settings.cc_hydrogen_gas_icon_scale, draw_background=true, floating=true},
-- 				{icon="__base__/graphics/icons/fluid/crude-oil.png", scale=0.234375, shift={8/2, -17/2}, draw_background=true, floating=true},
-- 				{icon="__complex-chemistry__/graphics/icons/fluid/sour-gas-cloud.png", scale=0.296875, shift={8, 8}, draw_background=true, floating=true},
-- 				{icon=cc_settings.cc_petroleum_gas_icon_path, scale=0.296875, shift={0, 8}, draw_background=true, floating=true},
-- 				{icon="__complex-chemistry__/graphics/icons/fluid/processed-oil-drop.png", scale=0.234375, shift={-23/2, 15/2}, draw_background=true, floating=true}
-- 			},
			categories = {"oil-processing"},
			subgroup = "fluid-recipes",
--			order = "a[rng-processing]-a[bas-natural-gas-processing]",
			order = "a[oil-processing]-a[crude-oil-processing]-f[advanced]",
			enabled = false,
			allow_productivity = true,
			energy_required = 5,
			ingredients =
			{
				{type = "fluid", name = "cc-hydrogen-gas", amount = 20},
				{type = "fluid", name = "crude-oil", amount = 100}
			},
			results =
			{
				{type = "fluid", name = "cc-sour-gas", amount = 25},--, fluidbox_index = 1},
				{type = "fluid", name = "cc-processed-oil", amount = 100},--, fluidbox_index = 2},
				{type = "fluid", name = "petroleum-gas", amount = 30}--, fluidbox_index = 3}
			},
			main_product = "cc-processed-oil"
		},
		{
			type = "recipe",
			name = "cc-processed-oil-refining",
			icons = {
				{icon="__complex-chemistry__/graphics/icons/empty.png"},
				{icon="__base__/graphics/icons/fluid/water.png", shift={-8/2, -17/2}, scale=0.234375, draw_background=true, floating=true},
				{icon="__complex-chemistry__/graphics/icons/fluid/processed-oil-drop.png", scale=0.234375, shift={9/2, -17/2}, draw_background=true, floating=true},
				{icon="__base__/graphics/icons/fluid/heavy-oil.png", scale=0.234375, shift={-23/2, 15/2}, draw_background=true, floating=true},
				{icon=cc_settings.cc_petroleum_gas_icon_path, scale=0.296875, shift={0, 8}, draw_background=true, floating=true},
				{icon="__base__/graphics/icons/fluid/light-oil.png", scale=0.234375, shift={23/2, 15/2}, draw_background=true, floating=true}
			},
			categories = {"oil-processing"},
			subgroup = "fluid-recipes",
--			order = "a[rng-processing]-a[bas-natural-gas-processing]",
			order = "a[oil-processing]-b[processed-oil-refining]",
			enabled = false,
			allow_productivity = true,
			energy_required = 5,
			ingredients =
			{
				{type = "fluid", name = "water", amount = 50},
				{type = "fluid", name = "cc-processed-oil", amount = 100}
			},
			results =
			{
				{type = "fluid", name = "heavy-oil", amount = 25},
				{type = "fluid", name = "light-oil", amount = 45},
				{type = "fluid", name = "petroleum-gas", amount = 30}
			},
			main_product = "petroleum-gas"
		},
		{
			type = "recipe",
			name = "cc-sulfur-from-sour-gas",
			categories = {"chemistry"},
			factoriopedia_alternative = "sulfur",
			energy_required = 1,
			enabled = false,
			auto_recycle = false,
			ingredients =
			{
				{type = "fluid", name = "water", amount = 30},
				{type = "fluid", name = "cc-sour-gas", amount = 30}
			},
			results =
			{
				{type = "item", name = "sulfur", amount = 2}
			},
			allow_productivity = true,
			crafting_machine_tint =
			{
				primary = {r = 1.000, g = 0.995, b = 0.089, a = 1.000}, -- #fffd16ff
				secondary = {r = 1.000, g = 0.974, b = 0.691, a = 1.000}, -- #fff8b0ff
				tertiary = {r = 0.723, g = 0.638, b = 0.714, a = 1.000}, -- #b8a2b6ff
				quaternary = {r = 0.954, g = 1.000, b = 0.350, a = 1.000}, -- #f3ff59ff
			}
		},
	}
	)
end

if mods["crushing-industry"] and cc_settings.ci_ore_crushing then
	local util = require("__crushing-industry__.api")
	data:extend(
	{
--======================= SALT ======================= SALT ======================= SALT
		{
			type = "recipe",
			name = "cc-sodium-chloride-from-sand",
			categories = {"chemistry"},--ADD "cryogenics"
			order = "h[chem]-c[salt-ore]-c[sodium-chloride-from-sand]",
			factoriopedia_alternative = "cc-sodium-chloride",
			energy_required = 1,
			ingredients = {
				{type="item", name="sand", amount=2},
				{type="fluid", name="water", amount=15}
			},
			results = {
				{type="item", name="cc-sodium-chloride", amount=2},--, extra_count_fraction=0.5},
	--			{type="item", name="stone", amount=1, independent_probability=0.2}
			},
			main_product = "cc-sodium-chloride",
			allow_productivity = true,
			enabled = false,
			--hidden = not cc_settings.cc_resource_sodium_chloride,
			crafting_machine_tint =
			{--	copy from normal sodium-chloride recipe:
			primary = {0.75, 0.94, 1.00, 1.00},--	#BFEFFF	light blue1
			secondary = {1.00, 0.98, 0.80, 1.00},--	#FFFACD	lemonchiffon
			tertiary = {0.99, 0.96, 0.90, 1.00},--	#FDF5E6	oldlace
			quaternary = {0.70, 0.53, 0.28, 1.00},--	#B28647	cappuccino
			}
		},
--======================= ALU ======================= ALU ======================= ALU
		{
			type = "recipe",
			name = "cc-crushed-aluminium-ore",
			icons = CrushingIndustry.make_crushing_icons("cc-aluminium-ore"),
			localised_name = {"recipe-name.cc-crushing-recipe", {"item-name.cc-aluminium-ore"}},
			categories = {"basic-crushing"},
			energy_required = 1.2,
			ingredients = {{type="item", name="cc-aluminium-ore", amount=1}},
			results = {
				{type="item", name="cc-crushed-aluminium-ore", amount=1, extra_count_fraction=0.5},
				CrushingIndustry.make_crushing_byproduct("cc-aluminium-ore"),
			},
			main_product = "cc-crushed-aluminium-ore",
			allow_productivity = true,
			auto_recycle = false,
			enabled = false,
			hidden = not cc_settings.cc_resource_aluminium_ore
		},
--======================= TITAN ======================= TITAN ======================= TITAN
		{
			type = "recipe",
			name = "cc-crushed-titanium-ore",
			icons = CrushingIndustry.make_crushing_icons("cc-titanium-ore"),
			localised_name = {"recipe-name.cc-crushing-recipe", {"item-name.cc-titanium-ore"}},
			categories = {"basic-crushing"},
			energy_required = 1.2,
			ingredients = {{type="item", name="cc-titanium-ore", amount=1}},
			results = {
				{type="item", name="cc-crushed-titanium-ore", amount=1, extra_count_fraction=0.5},
				CrushingIndustry.make_crushing_byproduct("cc-titanium-ore"),
			},
			main_product = "cc-crushed-titanium-ore",
			allow_productivity = true,
			auto_recycle = false,
			enabled = false,
			hidden = not cc_settings.cc_resource_titanium_ore
		}
	})
end

if mods["space-age"] then
	data:extend(
	{
-- VULCANUS
--======================= ALU ======================= ALU ======================= ALU
		{
			type = "recipe",
			name = "cc-aluminium-from-lava",
			icon = "__complex-chemistry__/graphics/icons/aluminium-from-lava.png",
			categories = {"metallurgy"},
			subgroup = "vulcanus-processes",
			order = "a[melting]-a[lava-c-d]",
			auto_recycle = false,
			enabled = false,
			ingredients =
			{
				{type = "fluid", name = "lava", amount = 500},
				{type = "fluid", name = "water", amount = 100},
				{type = "item", name = "cc-sodium-hydroxide", amount = 20},
				{type = "item", name = "calcite", amount = 1},
			},
			energy_required = 16,
			results =
			{
				{type = "item", name = "cc-enriched-aluminium-ore", amount = 20},
--				{type = "item", name = "stone", amount = 10},
			},
			allow_productivity = true
		},
		{
			type = "recipe",
			name = "cc-molten-aluminium",
	--		icon = "__complex-chemistry__/graphics/icons/fluid/molten-aluminium.png",
			categories = {"metallurgy"},
			subgroup = "vulcanus-processes",
			order = "a[melting]-d[b-molten-aluminium]",
			auto_recycle = false,
			enabled = false,
			ingredients =
			{
				{type = "item", name = "cc-enriched-aluminium-ore", amount = 100},
				{type = "item", name = "crushed-coal", amount = 10},
				{type = "item", name = "calcite", amount = 1},
			},
			energy_required = 16,
			results =
			{
				{type = "fluid", name = "cc-molten-aluminium", amount = 500},
			},
			allow_productivity = true,
			hide_from_signal_gui = false,
			main_product =  "cc-molten-aluminium"
		},
		{
			type = "recipe",
			name = "cc-casting-aluminium",
			categories = {"metallurgy"},
			subgroup = "vulcanus-processes",
			order = "b[casting]-c[h-casting-aluminium]",
			icon = "__complex-chemistry__/graphics/icons/casting-aluminium-plate.png",
			enabled = false,
			ingredients =
			{
				{type = "fluid", name = "cc-molten-aluminium", amount = 20, fluidbox_multiplier = 10},
			},
			energy_required = 1.6,
			allow_decomposition = false,
			results = {{type = "item", name = "cc-aluminium-plate", amount = 2}},
			allow_productivity = true
		},
--======================= TITAN ======================= TITAN ======================= TITAN
		{
			type = "recipe",
			name = "cc-titanium-from-lava",
			icon = "__complex-chemistry__/graphics/icons/titanium-from-lava.png",
			categories = {"metallurgy"},
			subgroup = "vulcanus-processes",
			order = "a[melting]-a[lava-c-e]",
			auto_recycle = false,
			enabled = false,
			ingredients =
			{
				{type = "fluid", name = "lava", amount = 500},
				{type = "fluid", name = "sulfuric-acid", amount = 200},
				{type = "item", name = "calcite", amount = 1},
			},
			energy_required = 16,
			results =
			{
				{type = "item", name = "cc-enriched-titanium-ore", amount = 20},
--				{type = "fluid", name = "cc-molten-titanium", amount = 250},
--				{type = "item", name = "stone", amount = 10},
			},
			allow_productivity = true
		},
		{
			type = "recipe",
			name = "cc-molten-titanium",
	--		icon = "__complex-chemistry__/graphics/icons/fluid/molten-titanium.png",
			categories = {"metallurgy"},
			subgroup = "vulcanus-processes",
			order = "a[melting]-d[c-molten-titanium]",
			auto_recycle = false,
			enabled = false,
			ingredients =
			{
				{type = "item", name = "cc-sodium", amount = 100},
				{type = "item", name = "calcite", amount = 1},
				{type = "fluid", name = "cc-titanium-tetrachloride", amount = 500},
			},
			energy_required = 16,
			results =
			{
				{type = "fluid", name = "cc-molten-titanium", amount = 500},
			},
			allow_productivity = true,
			hide_from_signal_gui = false,
			main_product =  "cc-molten-titanium"
		},
		{
			type = "recipe",
			name = "cc-casting-titanium",
			categories = {"metallurgy"},
			subgroup = "vulcanus-processes",
			order = "b[casting]-c[i-casting-titanium]",
			icon = "__complex-chemistry__/graphics/icons/casting-titanium-plate.png",
			enabled = false,
			ingredients =
			{
				{type = "fluid", name = "cc-molten-titanium", amount = 20, fluidbox_multiplier = 10},
			},
			energy_required = 1.6,
			allow_decomposition = false,
			results = {{type = "item", name = "cc-titanium-plate", amount = 2}},
			allow_productivity = true
		}
	})
end

--======================= SALT ======================= SALT ======================= SALT
--======================= ALU ======================= ALU ======================= ALU
--======================= TITAN ======================= TITAN ======================= TITAN
