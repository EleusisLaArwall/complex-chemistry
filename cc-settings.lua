local cc_settings = require ("cc-defaults")

-- Read Mod Settings
--cc_settings. = settings.startup[""].value
-- Complex Chemistry
cc_settings.cc_enable_oil_refinement_overhaul = settings.startup["cc-enable-oil-refinement-overhaul"].value
cc_settings.cc_chlorine_gas_icon = settings.startup["cc-chlorine-gas-icon"].value
cc_settings.cc_hydrogen_gas_icon = settings.startup["cc-hydrogen-gas-icon"].value
cc_settings.cc_titanium_tetrachloride_icon = settings.startup["cc-titanium-tetrachloride-icon"].value
cc_settings.cc_resource_sodium_chloride = settings.startup["cc-resource-sodium-chloride"].value
cc_settings.cc_resource_aluminium_ore = settings.startup["cc-resource-aluminium-ore"].value
cc_settings.cc_resource_titanium_ore = settings.startup["cc-resource-titanium-ore"].value
cc_settings.cc_enable_recipe_sodium_hydroxide_neutralization = settings.startup["cc-enable-recipe-sodium-hydroxide-neutralization"].value
cc_settings.cc_hide_chemical_intermediates_from_player_crafting = settings.startup["cc-hide-chemical-intermediates-from-player-crafting"].value
cc_settings.cc_enable_tech_prerequisites = settings.startup["cc-enable-tech-prerequisites"].value
cc_settings.cc_fc_overwrite = settings.startup["cc-fc-overwrite"].value

--	Default scale = 1 cloud-based icons
if string.find(cc_settings.cc_chlorine_gas_icon, "cloud") then
	cc_settings.cc_chlorine_gas_icon_scale = 1.2
end
if string.find(cc_settings.cc_hydrogen_gas_icon, "cloud") then
	cc_settings.cc_hydrogen_gas_icon_scale = 1.2
end

--	Alloy Smelting
if mods["alloy-smelting"] then
	cc_settings.cc_as_hide_electric_kiln = settings.startup["cc-as-hide-electric-kiln"].value
end

--	Basic Chemistry
if mods["basic-chemistry"] then
	local bc_settings = require ("__basic-chemistry__.bc-settings")
	if bc_settings.bc_natural_gas then
		cc_settings.cc_advanced_crude_oil_processing_gas_icon_path = "__basic-chemistry__/graphics/icons/natural-gas.png"
	end
	cc_settings.cc_petroleum_gas_icon_scale = bc_settings.bc_petroleum_gas_icon_scale
	cc_settings.cc_petroleum_gas_icon_path = bc_settings.bc_petroleum_gas_icon_path
end

-- Crushing Industry
if mods["crushing-industry"] then
	cc_settings.ci_glass = settings.startup["crushing-industry-glass"].value
	cc_settings.ci_ore_crushing = settings.startup["crushing-industry-ore"].value
	cc_settings.ci_coal_crushing = settings.startup["crushing-industry-coal"].value
	cc_settings.ci_concrete_mix = settings.startup["crushing-industry-concrete-mix"].value
	cc_settings.ci_byproducts = settings.startup["crushing-industry-byproducts"].value
	cc_settings.ci_hide_player_crafting = settings.startup["crushing-industry-hide-player-crafting"].value
	if cc_settings.ci_coal_crushing then
		cc_settings.cc_coal_ingredient = "crushed-coal"
	end
	if cc_settings.ci_ore_crushing then
		cc_settings.cc_enriched_aluminium_ore_ingredient = "crushed-iron-ore"
		cc_settings.cc_enriched_titanium_ore_ingredient = "crushed-copper-ore"
	end
end

-- Read Full Control Mod Settings (unless defaults is checked)
if not cc_settings.cc_fc_overwrite then
--	cc_settings.cc_fc_roboport_steel_plate_scale = settings.startup["cc-fc-roboport-steel-plate-scale"].value
	cc_settings.cc_fc_roboport_steel_plate_amount = settings.startup["cc-fc-roboport-steel-plate-amount"].value
	cc_settings.cc_fc_roboport_aluminium_plate_amount = settings.startup["cc-fc-roboport-aluminium-plate-amount"].value
	cc_settings.cc_fc_solar_panel_steel_plate_amount = settings.startup["cc-fc-solar-panel-steel-plate-amount"].value
	cc_settings.cc_fc_solar_panel_aluminium_plate_amount = settings.startup["cc-fc-solar-panel-aluminium-plate-amount"].value
	cc_settings.cc_fc_nuclear_reactor_steel_plate_amount = settings.startup["cc-fc-nuclear-reactor-steel-plate-amount"].value
	cc_settings.cc_fc_nuclear_reactor_aluminium_plate_amount = settings.startup["cc-fc-nuclear-reactor-aluminium-plate-amount"].value
	cc_settings.cc_fc_heat_pipe_steel_plate_amount = settings.startup["cc-fc-heat-pipe-steel-plate-amount"].value
	cc_settings.cc_fc_heat_pipe_aluminium_plate_amount = settings.startup["cc-fc-heat-pipe-aluminium-plate-amount"].value
	cc_settings.cc_fc_heat_exchanger_aluminium_plate_amount = settings.startup["cc-fc-heat-exchanger-aluminium-plate-amount"].value
	cc_settings.cc_fc_steam_turbine_aluminium_plate_amount = settings.startup["cc-fc-steam-turbine-aluminium-plate-amount"].value
	cc_settings.cc_fc_rocket_silo_steel_plate_amount = settings.startup["cc-fc-rocket-silo-steel-plate-amount"].value
	cc_settings.cc_fc_rocket_silo_aluminium_plate_amount = settings.startup["cc-fc-rocket-silo-aluminium-plate-amount"].value
	cc_settings.cc_fc_rocket_silo_titanium_plate_amount = settings.startup["cc-fc-rocket-silo-titanium-plate-amount"].value
	cc_settings.cc_fc_cargo_landing_pad_steel_plate_amount = settings.startup["cc-fc-cargo-landing-pad-steel-plate-amount"].value
	cc_settings.cc_fc_cargo_landing_pad_aluminium_plate_amount = settings.startup["cc-fc-cargo-landing-pad-aluminium-plate-amount"].value
	cc_settings.cc_fc_cargo_landing_pad_titanium_plate_amount = settings.startup["cc-fc-cargo-landing-pad-titanium-plate-amount"].value
	cc_settings.cc_fc_battery_iron_plate_amount = settings.startup["cc-fc-battery-iron-plate-amount"].value
	cc_settings.cc_fc_battery_aluminium_plate_amount = settings.startup["cc-fc-battery-aluminium-plate-amount"].value
	cc_settings.cc_fc_flying_robot_frame_steel_plate_amount = settings.startup["cc-fc-flying-robot-frame-steel-plate-amount"].value
	cc_settings.cc_fc_flying_robot_frame_aluminium_plate_amount = settings.startup["cc-fc-flying-robot-frame-aluminium-plate-amount"].value
	cc_settings.cc_fc_low_density_structure_steel_plate_amount = settings.startup["cc-fc-low-density-structure-steel-plate-amount"].value
	cc_settings.cc_fc_low_density_structure_aluminium_plate_amount = settings.startup["cc-fc-low-density-structure-aluminium-plate-amount"].value
	cc_settings.cc_fc_low_density_structure_copper_plate_amount = settings.startup["cc-fc-low-density-structure-copper-plate-amount"].value
	cc_settings.cc_fc_low_density_structure_titanium_plate_amount = settings.startup["cc-fc-low-density-structure-titanium-plate-amount"].value
	cc_settings.cc_fc_heavy_oil_cracking_hydrogen_gas_amount = settings.startup["cc-fc-heavy-oil-cracking-hydrogen-gas-amount"].value
	cc_settings.cc_fc_light_oil_cracking_hydrogen_gas_amount = settings.startup["cc-fc-light-oil-cracking-hydrogen-gas-amount"].value
	cc_settings.cc_fc_sulfur_hydrogen_gas_amount = settings.startup["cc-fc-sulfur-hydrogen-gas-amount"].value
	cc_settings.cc_fc_plastic_bar_chlorine_gas_amount = settings.startup["cc-fc-plastic-bar-chlorine-gas-amount"].value
	cc_settings.cc_fc_chemical_science_pack_sodium_hydroxide_amount = settings.startup["cc-fc-chemical-science-pack-sodium-hydroxide-amount"].value
	cc_settings.cc_fc_rocket_iron_plate_amount = settings.startup["cc-fc-rocket-iron-plate-amount"].value
	cc_settings.cc_fc_rocket_aluminium_plate_amount = settings.startup["cc-fc-rocket-aluminium-plate-amount"].value
	cc_settings.cc_fc_poison_capsule_coal_amount = settings.startup["cc-fc-poison-capsule-coal-amount"].value
	cc_settings.cc_fc_poison_capsule_chlorine_gas_amount = settings.startup["cc-fc-poison-capsule-chlorine-gas-amount"].value
	cc_settings.cc_fc_slowdown_capsule_coal_amount = settings.startup["cc-fc-slowdown-capsule-coal-amount"].value
	cc_settings.cc_fc_slowdown_capsule_sodium_hydroxide_amount = settings.startup["cc-fc-slowdown-capsule-sodium-hydroxide-amount"].value
	cc_settings.cc_fc_artillery_turret_titanium_plate_amount = settings.startup["cc-fc-artillery-turret-titanium-plate-amount"].value
	cc_settings.cc_fc_sodium_chloride_stone_amount = settings.startup["cc-fc-sodium-chloride-stone-amount"].value
	cc_settings.cc_fc_sodium_chloride_water_amount = settings.startup["cc-fc-sodium-chloride-water-amount"].value
	cc_settings.cc_fc_sodium_chloride_sodium_chloride_amount = settings.startup["cc-fc-sodium-chloride-sodium-chloride-amount"].value
	cc_settings.cc_fc_sodium_chloride_signal_lightning_amount = settings.startup["cc-fc-sodium-chloride-signal-lightning-amount"].value
	cc_settings.cc_fc_sodium_chloride_electrolysis_sodium_chloride_amount = settings.startup["cc-fc-sodium-chloride-electrolysis-sodium-chloride-amount"].value
	cc_settings.cc_fc_sodium_chloride_electrolysis_water_amount = settings.startup["cc-fc-sodium-chloride-electrolysis-water-amount"].value
	cc_settings.cc_fc_sodium_chloride_electrolysis_sodium_hydroxide_amount = settings.startup["cc-fc-sodium-chloride-electrolysis-sodium-hydroxide-amount"].value
	cc_settings.cc_fc_sodium_chloride_electrolysis_chlorine_gas_amount = settings.startup["cc-fc-sodium-chloride-electrolysis-chlorine-gas-amount"].value
	cc_settings.cc_fc_sodium_chloride_electrolysis_hydrogen_gas_amount = settings.startup["cc-fc-sodium-chloride-electrolysis-hydrogen-gas-amount"].value
	cc_settings.cc_fc_sodium_chloride_electrolysis_signal_lightning_amount = settings.startup["cc-fc-sodium-chloride-electrolysis-signal-lightning-amount"].value
	cc_settings.cc_fc_sodium_sodium_hydroxide_amount = settings.startup["cc-fc-sodium-sodium-hydroxide-amount"].value
	cc_settings.cc_fc_sodium_sodium_amount = settings.startup["cc-fc-sodium-sodium-amount"].value
	cc_settings.cc_fc_sodium_signal_lightning_amount = settings.startup["cc-fc-sodium-signal-lightning-amount"].value
	cc_settings.cc_fc_hydrogen_gas_from_sodium_sodium_amount = settings.startup["cc-fc-hydrogen-gas-from-sodium-sodium-amount"].value
	cc_settings.cc_fc_hydrogen_gas_from_sodium_water_amount = settings.startup["cc-fc-hydrogen-gas-from-sodium-water-amount"].value
	cc_settings.cc_fc_hydrogen_gas_from_sodium_hydrogen_gas_amount = settings.startup["cc-fc-hydrogen-gas-from-sodium-hydrogen-gas-amount"].value
	cc_settings.cc_fc_hydrogen_gas_from_sodium_signal_lightning_amount = settings.startup["cc-fc-hydrogen-gas-from-sodium-signal-lightning-amount"].value
	cc_settings.cc_fc_solid_fuel_from_hydrogen_gas_coal_amount = settings.startup["cc-fc-solid-fuel-from-hydrogen-gas-coal-amount"].value
	cc_settings.cc_fc_solid_fuel_from_hydrogen_gas_hydrogen_gas_amount = settings.startup["cc-fc-solid-fuel-from-hydrogen-gas-hydrogen-gas-amount"].value
	cc_settings.cc_fc_solid_fuel_from_hydrogen_gas_solid_fuel_amount = settings.startup["cc-fc-solid-fuel-from-hydrogen-gas-solid-fuel-amount"].value
	cc_settings.cc_fc_solid_fuel_from_hydrogen_gas_signal_lightning_amount = settings.startup["cc-fc-solid-fuel-from-hydrogen-gas-signal-lightning-amount"].value
	cc_settings.cc_fc_enriched_aluminium_ore_iron_ore_amount = settings.startup["cc-fc-enriched-aluminium-ore-iron-ore-amount"].value
	cc_settings.cc_fc_enriched_aluminium_ore_sodium_hydroxide_amount = settings.startup["cc-fc-enriched-aluminium-ore-sodium-hydroxide-amount"].value
	cc_settings.cc_fc_enriched_aluminium_ore_water_amount = settings.startup["cc-fc-enriched-aluminium-ore-water-amount"].value
	cc_settings.cc_fc_enriched_aluminium_ore_enriched_aluminium_ore_amount = settings.startup["cc-fc-enriched-aluminium-ore-enriched-aluminium-ore-amount"].value
	cc_settings.cc_fc_enriched_aluminium_ore_signal_lightning_amount = settings.startup["cc-fc-enriched-aluminium-ore-signal-lightning-amount"].value
	cc_settings.cc_fc_aluminium_plate_coal_amount = settings.startup["cc-fc-aluminium-plate-coal-amount"].value
	cc_settings.cc_fc_aluminium_plate_enriched_aluminium_ore_amount = settings.startup["cc-fc-aluminium-plate-enriched-aluminium-ore-amount"].value
	cc_settings.cc_fc_aluminium_plate_aluminium_plate_amount = settings.startup["cc-fc-aluminium-plate-aluminium-plate-amount"].value
	cc_settings.cc_fc_aluminium_plate_signal_lightning_amount = settings.startup["cc-fc-aluminium-plate-signal-lightning-amount"].value
	cc_settings.cc_fc_enriched_titanium_ore_copper_ore_amount = settings.startup["cc-fc-enriched-titanium-ore-copper-ore-amount"].value
	cc_settings.cc_fc_enriched_titanium_ore_sulfuric_acid_amount = settings.startup["cc-fc-enriched-titanium-ore-sulfuric-acid-amount"].value
	cc_settings.cc_fc_enriched_titanium_ore_enriched_titanium_ore_amount = settings.startup["cc-fc-enriched-titanium-ore-enriched-titanium-ore-amount"].value
	cc_settings.cc_fc_enriched_titanium_ore_signal_lightning_amount = settings.startup["cc-fc-enriched-titanium-ore-signal-lightning-amount"].value
	cc_settings.cc_fc_titanium_tetrachloride_enriched_titanium_ore_amount = settings.startup["cc-fc-titanium-tetrachloride-enriched-titanium-ore-amount"].value
	cc_settings.cc_fc_titanium_tetrachloride_coal_amount = settings.startup["cc-fc-titanium-tetrachloride-coal-amount"].value
	cc_settings.cc_fc_titanium_tetrachloride_chlorine_gas_amount = settings.startup["cc-fc-titanium-tetrachloride-chlorine-gas-amount"].value
	cc_settings.cc_fc_titanium_tetrachloride_titanium_tetrachloride_amount = settings.startup["cc-fc-titanium-tetrachloride-titanium-tetrachloride-amount"].value
	cc_settings.cc_fc_titanium_tetrachloride_signal_lightning_amount = settings.startup["cc-fc-titanium-tetrachloride-signal-lightning-amount"].value
	cc_settings.cc_fc_titanium_plate_titanium_tetrachloride_amount = settings.startup["cc-fc-titanium-plate-titanium-tetrachloride-amount"].value
	cc_settings.cc_fc_titanium_plate_sodium_amount = settings.startup["cc-fc-titanium-plate-sodium-amount"].value
	cc_settings.cc_fc_titanium_plate_titanium_plate_amount = settings.startup["cc-fc-titanium-plate-titanium-plate-amount"].value
	cc_settings.cc_fc_titanium_plate_sodium_chloride_amount = settings.startup["cc-fc-titanium-plate-sodium-chloride-amount"].value
	cc_settings.cc_fc_titanium_plate_signal_lightning_amount = settings.startup["cc-fc-titanium-plate-signal-lightning-amount"].value
end

if cc_settings.cc_resource_aluminium_ore then
	cc_settings.cc_enriched_aluminium_ore_byproduct_ore = "cc-aluminium-ore"
	cc_settings.cc_enriched_aluminium_ore_byproduct_crushed = "cc-crushed-aluminium-ore"
	if mods["crushing-industry"] and cc_settings.ci_ore_crushing then
		cc_settings.cc_enriched_aluminium_ore_ingredient = "cc-crushed-aluminium-ore"
	else
		cc_settings.cc_enriched_aluminium_ore_ingredient = "cc-aluminium-ore"
	end
end
if cc_settings.cc_resource_titanium_ore then
	cc_settings.cc_enriched_titanium_ore_byproduct_ore = "cc-titanium-ore"
	cc_settings.cc_enriched_titanium_ore_byproduct_crushed = "cc-crushed-titanium-ore"
	if mods["crushing-industry"] and cc_settings.ci_ore_crushing then
		cc_settings.cc_enriched_titanium_ore_ingredient = "cc-crushed-titanium-ore"
	else
		cc_settings.cc_enriched_titanium_ore_ingredient = "cc-titanium-ore"
	end
end

return cc_settings
