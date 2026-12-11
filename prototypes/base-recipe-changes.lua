-- Complex Chemistry Mod Settings
local cc_settings = require ("cc-settings")

local frep = require("__fdsl__.lib.recipe")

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

-- Iron → Tin | 2 → 1
-- Steel → Aluminium plate | 1 → 2
-- Iron → Aluminium plate | 5 → 2
-- Gear → Aluminium plate | 5 → 4
-- Copper → Lead | 2 → 1
-- Copper → Titanium | 5 → 1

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
-- if cc_settings.cc_fc_roboport_steel_plate_scale > 0 then
-- 	frep.scale_ingredient("roboport", "steel-plate", {amount=cc_settings.cc_fc_roboport_steel_plate_scale})
-- else
-- 	frep.remove_ingredient("roboport", "steel-plate")
-- end
-- if cc_settings.cc_fc_roboport_aluminium_plate_amount > 0 then
-- 	frep.add_ingredient("roboport", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_roboport_aluminium_plate_amount})
-- end


-- PRODUCTION
-- Solar panel: 5 Steel plate → 10 Aluminium plate
frep.remove_ingredient("solar-panel", "steel-plate")
if cc_settings.cc_fc_solar_panel_steel_plate_amount > 0 then
	frep.add_ingredient("solar-panel", {type="item", name="steel-plate", amount=cc_settings.cc_fc_solar_panel_steel_plate_amount})
end
if cc_settings.cc_fc_solar_panel_aluminium_plate_amount > 0 then
	frep.add_ingredient("solar-panel", {type="item", name="cc-aluminium-plate", amount=cc_settings.cc_fc_solar_panel_aluminium_plate_amount})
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
frep.scale_ingredient("rocket-silo", "steel-plate", {amount=1/2})
frep.add_ingredient("rocket-silo", {type="item", name="cc-aluminium-plate", amount=500})
frep.add_ingredient("rocket-silo", {type="item", name="cc-titanium-plate", amount=100})
-- Cargo landing Pad: + 25 Aluminium + 10 Titanium
frep.add_ingredient("cargo-landing-pad", {type="item", name="cc-aluminium-plate", amount=25})
frep.add_ingredient("cargo-landing-pad", {type="item", name="cc-titanium-plate", amount=10})

-- INTERMEDIATE
frep.replace_ingredient("battery", "iron-plate", {type="item", name="cc-aluminium-plate", amount=1})
frep.replace_ingredient("flying-robot-frame", "steel-plate", {type="item", name="cc-aluminium-plate", amount=2})
frep.replace_ingredient("low-density-structure", "steel-plate", {type="item", name="cc-aluminium-plate", amount=4})
frep.replace_ingredient("low-density-structure", "copper-plate", {type="item", name="cc-titanium-plate", amount=4})

-- CHEMICALS
frep.replace_ingredient("heavy-oil-cracking", "water", {type="fluid", name="cc-hydrogen-gas", amount=10})
frep.replace_ingredient("light-oil-cracking", "water", {type="fluid", name="cc-hydrogen-gas", amount=10})
frep.replace_ingredient("sulfur", "water", {type="fluid", name="cc-hydrogen-gas", amount=10})
frep.add_ingredient("plastic-bar", {type="fluid", name="cc-chlorine-gas", amount=5})

if cc_settings.cc_enable_oil_refinement_overhaul then
	data.raw.recipe["basic-oil-processing"].hidden = true
	data.raw.recipe["advanced-oil-processing"].hidden = true
	data.raw.recipe["sulfur"].hidden = true
end

-- ==========
--    MODS
-- ==========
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

