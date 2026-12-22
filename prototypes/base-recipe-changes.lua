-- Complex Chemistry Mod Settings
local cc_settings = require ("cc-settings")

local frep = require("__fdsl__.lib.recipe")

-- Steel → Aluminium plate | 1 → 2
-- Iron → Aluminium plate | 5 → 2
-- Gear → Aluminium plate | 5 → 4
-- Copper → Titanium | 5 → 1

-- Iron → Tin | 2 → 1
-- Copper → Lead | 2 → 1

--frep.add_ingredient("", {type="item", name="", amount=})

-- LOGISTICS
-- Roboport: 45 Steel → 30 Steel + 30 Aluminium
frep.remove_ingredient("roboport", "steel-plate")
if cc_settings.cc_fc_roboport_steel_plate_amount > 0 then
	frep.add_ingredient("roboport", {type="item", name="steel-plate", amount=cc_settings.cc_fc_roboport_steel_plate_amount})
end
if cc_settings.cc_fc_roboport_aluminium_plate_amount > 0 then
	frep.add_ingredient("roboport", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_roboport_aluminium_plate_amount})
end

-- PRODUCTION
-- Solar panel: 5 Steel plate → 10 Aluminium plate
frep.remove_ingredient("solar-panel", "steel-plate")
if cc_settings.cc_fc_solar_panel_steel_plate_amount > 0 then
	frep.add_ingredient("solar-panel", {type="item", name="steel-plate", amount=cc_settings.cc_fc_solar_panel_steel_plate_amount})
end
if cc_settings.cc_fc_solar_panel_aluminium_plate_amount > 0 then
	frep.add_ingredient("solar-panel", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_solar_panel_aluminium_plate_amount})
end
-- Nuclear reactor: +500 Aluminium
frep.remove_ingredient("nuclear-reactor", "steel-plate")
if cc_settings.cc_fc_nuclear_reactor_steel_plate_amount > 0 then
	frep.add_ingredient("nuclear-reactor", {type="item", name="steel-plate", amount=cc_settings.cc_fc_nuclear_reactor_steel_plate_amount})
end
if cc_settings.cc_fc_nuclear_reactor_aluminium_plate_amount > 0 then
	frep.add_ingredient("nuclear-reactor", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_nuclear_reactor_aluminium_plate_amount})
end
-- Heat pipe: 10 Steel plate → 20 Aluminium plate
frep.remove_ingredient("heat-pipe", "steel-plate")
if cc_settings.cc_fc_heat_pipe_steel_plate_amount > 0 then
	frep.add_ingredient("heat-pipe", {type="item", name="steel-plate", amount=cc_settings.cc_fc_heat_pipe_steel_plate_amount})
end
if cc_settings.cc_fc_heat_pipe_aluminium_plate_amount > 0 then
	frep.add_ingredient("heat-pipe", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_heat_pipe_aluminium_plate_amount})
end
-- Heat exchanger: + 10 Aluminium plate
if cc_settings.cc_fc_heat_exchanger_aluminium_plate_amount > 0 then
	frep.add_ingredient("heat-exchanger", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_heat_exchanger_aluminium_plate_amount})
end
-- Steam turbine: + 20 Aluminium plate
if cc_settings.cc_fc_steam_turbine_aluminium_plate_amount > 0 then
	frep.add_ingredient("steam-turbine", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_steam_turbine_aluminium_plate_amount})
end
-- Rocket silo: 1000 Steel → 500 Steel + 500 Aluminium + 100 Titanium
frep.remove_ingredient("rocket-silo", "steel-plate")
if cc_settings.cc_fc_rocket_silo_steel_plate_amount > 0 then
	frep.add_ingredient("rocket-silo", {type="item", name="steel-plate", amount=cc_settings.cc_fc_rocket_silo_steel_plate_amount})
end
if cc_settings.cc_fc_rocket_silo_aluminium_plate_amount > 0 then
	frep.add_ingredient("rocket-silo", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_rocket_silo_aluminium_plate_amount})
end
if cc_settings.cc_fc_rocket_silo_titanium_plate_amount > 0 then
	frep.add_ingredient("rocket-silo", {type="item", name="cc-titanium-plate", amount=cc_settings.cc_fc_rocket_silo_titanium_plate_amount})
end
-- Cargo landing Pad: + 25 Aluminium + 10 Titanium
frep.remove_ingredient("cargo-landing-pad", "steel-plate")
if cc_settings.cc_fc_cargo_landing_pad_steel_plate_amount > 0 then
	frep.add_ingredient("cargo-landing-pad", {type="item", name="steel-plate", amount=cc_settings.cc_fc_cargo_landing_pad_steel_plate_amount})
end
if cc_settings.cc_fc_cargo_landing_pad_aluminium_plate_amount > 0 then
	frep.add_ingredient("cargo-landing-pad", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_cargo_landing_pad_aluminium_plate_amount})
end
if cc_settings.cc_fc_cargo_landing_pad_titanium_plate_amount > 0 then
	frep.add_ingredient("cargo-landing-pad", {type="item", name="cc-titanium-plate", amount=cc_settings.cc_fc_cargo_landing_pad_titanium_plate_amount})
end

-- INTERMEDIATE
-- Battery: 1 iron → 1 aluminium
frep.remove_ingredient("battery", "iron-plate")
if cc_settings.cc_fc_battery_iron_plate_amount > 0 then
	frep.add_ingredient("battery", {type="item", name="iron-plate", amount=cc_settings.cc_fc_battery_iron_plate_amount})
end
if cc_settings.cc_fc_battery_aluminium_plate_amount > 0 then
	frep.add_ingredient("battery", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_battery_aluminium_plate_amount})
end
-- Flying-robot-frame: 1 steel → 2 aluminium
frep.remove_ingredient("flying-robot-frame", "steel-plate")
if cc_settings.cc_fc_flying_robot_frame_steel_plate_amount > 0 then
	frep.add_ingredient("flying-robot-frame", {type="item", name="steel-plate", amount=cc_settings.cc_fc_flying_robot_frame_steel_plate_amount})
end
if cc_settings.cc_fc_flying_robot_frame_aluminium_plate_amount > 0 then
	frep.add_ingredient("flying-robot-frame", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_flying_robot_frame_aluminium_plate_amount})
end
-- LDS: 2 steel + 20 copper → 4 aluminium + 4 titanium
frep.remove_ingredient("low-density-structure", "steel-plate")
frep.remove_ingredient("low-density-structure", "copper-plate")
if cc_settings.cc_fc_low_density_structure_steel_plate_amount > 0 then
	frep.add_ingredient("low-density-structure", {type="item", name="steel-plate", amount=cc_settings.cc_fc_low_density_structure_steel_plate_amount})
end
if cc_settings.cc_fc_low_density_structure_aluminium_plate_amount > 0 then
	frep.add_ingredient("low-density-structure", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_low_density_structure_aluminium_plate_amount})
end
if cc_settings.cc_fc_low_density_structure_copper_plate_amount > 0 then
	frep.add_ingredient("low-density-structure", {type="item", name="copper-plate", amount=cc_settings.cc_fc_low_density_structure_copper_plate_amount})
end
if cc_settings.cc_fc_low_density_structure_titanium_plate_amount > 0 then
	frep.add_ingredient("low-density-structure", {type="item", name="cc-titanium-plate", amount=cc_settings.cc_fc_low_density_structure_titanium_plate_amount})
end

-- CHEMICALS
-- Heavy-oil-cracking: 30 water → 10 hydrogen
if cc_settings.cc_fc_heavy_oil_cracking_hydrogen_gas_amount > 0 then
	frep.replace_ingredient("heavy-oil-cracking", "water", {type="fluid", name="cc-hydrogen-gas", amount=cc_settings.cc_fc_heavy_oil_cracking_hydrogen_gas_amount})
end
-- Light-oil-cracking: 30 water → 10 hydrogen
if cc_settings.cc_fc_light_oil_cracking_hydrogen_gas_amount > 0 then
	frep.replace_ingredient("light-oil-cracking", "water", {type="fluid", name="cc-hydrogen-gas", amount=cc_settings.cc_fc_light_oil_cracking_hydrogen_gas_amount})
end
-- Sulfur: 30 water → 10 hydrogen
if cc_settings.cc_fc_sulfur_hydrogen_gas_amount > 0 then
	frep.replace_ingredient("sulfur", "water", {type="fluid", name="cc-hydrogen-gas", amount=cc_settings.cc_fc_sulfur_hydrogen_gas_amount})
end
-- Plastic-bar: +5 chlorine
if cc_settings.cc_fc_plastic_bar_chlorine_gas_amount > 0 then
	frep.add_ingredient("plastic-bar", {type="fluid", name="cc-chlorine-gas", amount=cc_settings.cc_fc_plastic_bar_chlorine_gas_amount})
end
-- chemical-science-pack: +5 sodium-hydroxide
if cc_settings.cc_fc_chemical_science_pack_sodium_hydroxide_amount > 0 then
	frep.add_ingredient("chemical-science-pack", {type="item", name="cc-sodium-hydroxide", amount=cc_settings.cc_fc_chemical_science_pack_sodium_hydroxide_amount})
end

-- COMBAT
-- rocket: 2 iron-plate → 1 aluminium-plate
frep.remove_ingredient("rocket", "iron-plate")
if cc_settings.cc_fc_rocket_iron_plate_amount > 0 then
	frep.add_ingredient("rocket", {type="item", name="iron-plate", amount=cc_settings.cc_fc_rocket_iron_plate_amount})
end
if cc_settings.cc_fc_rocket_aluminium_plate_amount > 0 then
	frep.add_ingredient("rocket", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_rocket_aluminium_plate_amount})
end
-- poison-capsule: 10 coal → 30 chlorine-gas
frep.remove_ingredient("poison-capsule", "coal")
if cc_settings.cc_fc_poison_capsule_coal_amount > 0 then
	frep.add_ingredient("poison-capsule", {type="item", name="coal", amount=cc_settings.cc_fc_poison_capsule_coal_amount})
end
if cc_settings.cc_fc_poison_capsule_chlorine_gas_amount > 0 then
	frep.replace_category("poison-capsule", "crafting", "crafting-with-fluid")
	frep.add_ingredient("poison-capsule", {type="fluid", name="cc-chlorine-gas", amount=cc_settings.cc_fc_poison_capsule_chlorine_gas_amount})
end
-- slowdown-capsule: 5 coal → 5 sodium-hydroxide
frep.remove_ingredient("slowdown-capsule", "coal")
if cc_settings.cc_fc_slowdown_capsule_coal_amount > 0 then
	frep.add_ingredient("slowdown-capsule", {type="item", name="coal", amount=cc_settings.cc_fc_slowdown_capsule_coal_amount})
end
if cc_settings.cc_fc_slowdown_capsule_sodium_hydroxide_amount > 0 then
	frep.add_ingredient("slowdown-capsule", {type="item", name="cc-sodium-hydroxide", amount=cc_settings.cc_fc_slowdown_capsule_sodium_hydroxide_amount})
end
-- artillery-turret: +20 titanium-plate
frep.remove_ingredient("artillery-turret", "cc-titanium-plate")
if cc_settings.cc_fc_artillery_turret_titanium_plate_amount > 0 then
	frep.add_ingredient("artillery-turret", {type="item", name="cc-titanium-plate", amount=cc_settings.cc_fc_artillery_turret_titanium_plate_amount})
end

if cc_settings.cc_enable_oil_refinement_overhaul then
	data.raw.recipe["basic-oil-processing"].hidden = true
	data.raw.recipe["advanced-oil-processing"].hidden = true
	data.raw.recipe["sulfur"].hidden = true
end

-- ==========
--    MODS
-- ==========
-- AAI
if mods["aai-industry"] then
	frep.add_ingredient("cc-electrochemical-furnace", {type="item", name="steel-furnace", amount=1})
	frep.add_ingredient("area-mining-drill", {type="item", name="cc-titanium-plate", amount=4})
	frep.add_ingredient("industrial-furnace", {type="item", name="cc-titanium-plate", amount=4})
	frep.remove_ingredient("electric-engine-unit", "steel-plate")
	frep.add_ingredient("electric-engine-unit", {type="item", name="cc-aluminium-plate", amount=4})
end
-- ALLOY SMELTING
if mods["alloy-smelting"] then
	if settings.startup["alloy-smelting-create-kilns"].value and cc_settings.cc_as_hide_electric_kiln then
		data.raw.recipe["electric-kiln"].hidden = true
		data.raw.item["electric-kiln"].hidden = true
		data.raw["assembling-machine"]["electric-kiln"].hidden = true
	end
end
-- BASIC CHEMISTRY
if mods["basic-chemistry"] then
	local bc_settings = require ("__basic-chemistry__.bc-settings")
	frep.remove_ingredient("plastic-bar", "bc-syn-gas")
	if cc_settings.cc_enable_oil_refinement_overhaul then
		frep.replace_ingredient("bc-petroleum-gas-cracking", "water", {type="fluid", name="cc-hydrogen-gas", amount=10})
		if bc_settings.bc_natural_gas and not mods["scrap-chemistry"] then
			frep.add_result("bc-bas-natural-gas-processing", {type="fluid", name="cc-sour-gas", amount=10, fluidbox_index = 1})-- CHANGE FLUID BOX
			frep.add_result("bc-adv-natural-gas-processing", {type="fluid", name="cc-sour-gas", amount=15, fluidbox_index = 1})-- CHANGE FLUID BOX
			frep.replace_result("cc-advanced-crude-oil-processing", "petroleum-gas", {type="fluid", name="bc-natural-gas", amount=100})--, fluidbox_index = 3})
			data.raw.recipe["bc-bas-natural-gas-processing"].icons = {
					{icon="__complex-chemistry__/graphics/icons/empty.png"},
					{icon="__basic-chemistry__/graphics/icons/natural-gas.png", scale=0.375, shift={0, -5}, draw_background=true, floating=true},
					{icon="__basic-chemistry__/graphics/icons/methane-gas-" .. bc_settings.bc_methane_gas_icon .. ".png", scale=0.296875, shift={-8, 8}, draw_background=true, floating=true},
					{icon="__complex-chemistry__/graphics/icons/fluid/sour-gas-cloud.png", scale=0.296875, shift={8, 8}, draw_background=true, floating=true}
			}
			data.raw.recipe["bc-adv-natural-gas-processing"].icons = {
					{icon="__complex-chemistry__/graphics/icons/empty.png"},
					{icon="__basic-chemistry__/graphics/icons/natural-gas.png", scale=0.375, shift={0, -5}, draw_background=true, floating=true},
					{icon="__complex-chemistry__/graphics/icons/fluid/sour-gas-cloud.png", scale=0.234375, shift={8.5, 6}, draw_background=true, floating=true},
					{icon=cc_settings.cc_petroleum_gas_icon_path, scale=0.234375, shift={0, 8}, draw_background=true, floating=true},
					{icon="__basic-chemistry__/graphics/icons/methane-gas-" .. bc_settings.bc_methane_gas_icon .. ".png", scale=0.234375, shift={-8.5, 6}, draw_background=true, floating=true}
			}
		end
		if bc_settings.bc_natural_gas_from_oil then
			data.raw.recipe["bc-advanced-oil-processing-with-gas"].hidden = true
		end
	end
end

if mods["crushing-industry"] then
	local ci_big_crusher = settings.startup["crushing-industry-big-crusher"].value
	if ci_big_crusher then
		frep.add_ingredient("big-crusher", {type="item", name="cc-titanium-plate", amount=10})
	end
	if cc_settings.ci_ore_crushing and cc_settings.ci_byproducts then
		frep.add_result("cc-crushed-aluminium-ore", CrushingIndustry.make_crushing_byproduct("sand", CrushingIndustry.FLAVOR_BYPRODUCT), false)
		frep.add_result("cc-crushed-titanium-ore", CrushingIndustry.make_crushing_byproduct("sand", CrushingIndustry.FLAVOR_BYPRODUCT), false)
	end
end

if mods["enriching-industry"] then
	local util = require("__enriching-industry__.api")
	local ei_settings = require ("__enriching-industry__.ei-settings")
	local ci_ore_crushing = settings.startup["crushing-industry-ore"].value
	local ci_byproducts = settings.startup["crushing-industry-byproducts"].value
	if ci_ore_crushing then
		-- Aluminium & titanium
		-- Tailing-slurry
		frep.add_result("cc-enriched-aluminium-ore", {type="fluid", name="ei-tailing-slurry", amount=40, ignored_by_productivity=1000})
		frep.add_result("cc-enriched-titanium-ore", {type="fluid", name="ei-tailing-slurry", amount=40, ignored_by_productivity=1000})
		-- Precursor byproducts
		frep.add_result("cc-enriched-aluminium-ore", EnrichingIndustry.make_washing_byproduct(cc_settings.cc_enriched_aluminium_ore_byproduct_crushed, ei_settings.ei_wash_bonus_primprec, 1, ei_settings.ei_productivity_precursor))
		frep.add_result("cc-enriched-aluminium-ore", EnrichingIndustry.make_washing_byproduct(cc_settings.cc_enriched_aluminium_ore_byproduct_ore, ei_settings.ei_wash_bonus_secoprec, 1, ei_settings.ei_productivity_precursor))
		frep.add_result("cc-enriched-titanium-ore", EnrichingIndustry.make_washing_byproduct(cc_settings.cc_enriched_titanium_ore_byproduct_crushed, ei_settings.ei_wash_bonus_primprec, 1, ei_settings.ei_productivity_precursor))
		frep.add_result("cc-enriched-titanium-ore", EnrichingIndustry.make_washing_byproduct(cc_settings.cc_enriched_titanium_ore_byproduct_ore, ei_settings.ei_wash_bonus_secoprec, 1, ei_settings.ei_productivity_precursor))
		-- Non-metal byproducts
		if ci_byproducts and ei_settings.ei_crush_byprod_sand > 0 then
			frep.remove_result("cc-crushed-aluminium-ore", "sand")
			frep.add_result("cc-crushed-aluminium-ore", EnrichingIndustry.make_washing_byproduct("sand", ei_settings.ei_crush_byprod_sand), true, 3)
			frep.remove_result("cc-crushed-titanium-ore", "sand")
			frep.add_result("cc-crushed-titanium-ore", EnrichingIndustry.make_washing_byproduct("sand", ei_settings.ei_crush_byprod_sand), true, 3)
		end
	end
end

-- SPACE AGE
if mods["space-age"] then
	-- Space platform foundation: 20 Steel + 20 CopperWire → 10 Steel + 10 Aluminium + 2 Titanium + 10 CopperWire
	frep.scale_ingredient("space-platform-foundation", "steel-plate", {amount=1/2})
	frep.scale_ingredient("space-platform-foundation", "copper-cable", {amount=1/2})
	frep.add_ingredient("space-platform-foundation", {type="item", name="cc-aluminium-plate", amount=10})
	frep.add_ingredient("space-platform-foundation", {type="item", name="cc-titanium-plate", amount=2})
	-- Space platform starter pack: 20 Steel → 10 Steel + 20 Aluminium
	frep.scale_ingredient("space-platform-starter-pack", "steel-plate", {amount=1/2})
	frep.add_ingredient("space-platform-starter-pack", {type="item", name="cc-aluminium-plate", amount=20})
	-- Cargo bay: 20 Steel → 20 Aluminium + 5 Titanium
	frep.remove_ingredient("cargo-bay", "steel-plate")
	frep.add_ingredient("cargo-bay", {type="item", name="cc-aluminium-plate", amount=20})
	frep.add_ingredient("cargo-bay", {type="item", name="cc-titanium-plate", amount=5})
	-- Crusher: + 5 Titanium
	frep.add_ingredient("crusher", {type="item", name="cc-titanium-plate", amount=5})
	-- Thruster: + 5 Titanium
	frep.add_ingredient("thruster", {type="item", name="cc-titanium-plate", amount=5})
	-- ICON
	data.raw.recipe["casting-low-density-structure"].icon = "__complex-chemistry__/graphics/icons/casting-low-density-structure.png"
end


-- table.insert(data.raw["assembling-machine"]["oil-refinery"].fluid_boxes , {
-- 	production_type = "output",
-- 	pipe_covers = pipecoverspictures(),
-- 	volume = 1000,
-- 	pipe_connections =
-- 	{
-- 		{
-- 			flow_direction="input-output",
-- 			direction = defines.direction.west,
-- 			position = {-2, -1}
-- 		}
-- 	}
-- }
-- )
-- table.insert(data.raw["assembling-machine"]["oil-refinery"].fluid_boxes , {
-- 	production_type = "output",
-- 	pipe_covers = pipecoverspictures(),
-- 	volume = 1000,
-- 	pipe_connections =
-- 	{
-- 		{
-- 			flow_direction="input-output",
-- 			direction = defines.direction.east,
-- 			position = {2, -1}
-- 		}
-- 	}
-- }
-- )
