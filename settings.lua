-- Complex Chemistry Mod Settings
local cc_defaults = require ("cc-defaults")

local cc_full_control = not mods["full-control"]

data:extend({
-- 	{
-- 		type = "string-setting",
-- 		name = "cc-string",
-- 		setting_type = "startup",
-- 		default_value = "default",
-- 		allowed_values = { "default", "copper-ore", "iron-ore" },
-- 		order = "d[map-gen]"
-- 	},
	{
		type = "string-setting",
		name = "cc-chlorine-gas-icon",
		setting_type = "startup",
		default_value = cc_defaults.cc_chlorine_gas_icon,
		allowed_values = { "atoms", "cloud-atoms", "cloud"},
		order = "f[visual]-c"
	},
	{
		type = "string-setting",
		name = "cc-hydrogen-gas-icon",
		setting_type = "startup",
		default_value = cc_defaults.cc_hydrogen_gas_icon,
		allowed_values = { "atoms", "cloud-atoms", "cloud"},
		order = "f[visual]-d"
	},
	{
		type = "string-setting",
		name = "cc-titanium-tetrachloride-icon",
		setting_type = "startup",
		default_value = cc_defaults.cc_titanium_tetrachloride_icon,
		allowed_values = { "atoms", "drop-atoms", "drop"},
		order = "f[visual]-e"
	},
	{
		type = "bool-setting",
		name = "cc-resource-sodium-chloride",
		setting_type = "startup",
		default_value = cc_defaults.cc_resource_sodium_chloride,
		order = "i[recipe]-c"
	},
	{
		type = "bool-setting",
		name = "cc-resource-aluminium-ore",
		setting_type = "startup",
		default_value = cc_defaults.cc_resource_aluminium_ore,
		order = "i[recipe]-f"
	},
	{
		type = "bool-setting",
		name = "cc-resource-titanium-ore",
		setting_type = "startup",
		default_value = cc_defaults.cc_resource_titanium_ore,
		order = "i[recipe]-g"
	},
	{
		type = "bool-setting",
		name = "cc-enable-recipe-sodium-hydroxide-neutralization",
		setting_type = "startup",
		default_value = cc_defaults.cc_enable_recipe_sodium_hydroxide_neutralization,
		order = "i[recipe]-i"
	},
	{
		type = "bool-setting",
		name = "cc-hide-chemical-intermediates-from-player-crafting",
		setting_type = "startup",
		default_value = cc_defaults.cc_hide_chemical_intermediates_from_player_crafting,
		order = "i[recipe]-i"
	},
	{
		type = "bool-setting",
		name = "cc-enable-oil-refinement-overhaul",
		setting_type = "startup",
		default_value = cc_defaults.cc_enable_oil_refinement_overhaul,
		order = "i[recipe]-v"
	},
	{
		type = "bool-setting",
		name = "cc-enable-tech-prerequisites",
		setting_type = "startup",
		default_value = cc_defaults.cc_enable_tech_prerequisites,--false,
		order = "m[misc]-c"
	},
	{
		type = "bool-setting",
		name = "cc-fc-overwrite",
		setting_type = "startup",
		default_value = cc_defaults.cc_fc_overwrite,--false,
		order = "v[setting]-f"
	}
})

if mods["alloy-smelting"] then
	data:extend({
		{
			type = "bool-setting",
			name = "cc-as-hide-electric-kiln",
			setting_type = "startup",
			default_value = cc_defaults.cc_as_hide_electric_kiln,--false,
			order = "m[mods]-c[alloy-smelting]"
		}
	})
end

--Full Control Settings
data:extend({
	--base-recipes
-- 	{
-- 		type = "double-setting",
-- 		name = "cc-fc-roboport-steel-plate-scale",
-- 		setting_type = "startup",
-- 		hidden = cc_full_control,
-- 		default_value = cc_defaults.cc_fc_roboport_steel_plate_scale,
-- 		minimum_value = 0,
-- 		maximum_value = 255,
-- 		order = "x[settings]-fc-i[recipe]-c[base]-a[roboport]-a[steel]"
-- 	},
	{
		type = "int-setting",
		name = "cc-fc-roboport-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_roboport_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-a[roboport]-a[steel-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-roboport-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_roboport_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-a[roboport]-b[aluminium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-solar-panel-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_solar_panel_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-b[solar-panel]-a[steel-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-solar-panel-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_solar_panel_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-b[solar-panel]-b[aluminium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-nuclear-reactor-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_nuclear_reactor_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-c[nuclear-reactor]-a[steel-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-nuclear-reactor-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_nuclear_reactor_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-c[nuclear-reactor]-b[aluminium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-heat-pipe-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_heat_pipe_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-d[heat-pipe]-a[steel-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-heat-pipe-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_heat_pipe_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-d[heat-pipe]-b[aluminium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-heat-exchanger-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_heat_exchanger_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-e[heat-exchanger]-b[aluminium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-steam-turbine-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_steam_turbine_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-f[steam-turbine]-b[aluminium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-rocket-silo-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_rocket_silo_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-g[rocket-silo]-a[steel-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-rocket-silo-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_rocket_silo_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-g[rocket-silo]-b[aluminium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-rocket-silo-titanium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_rocket_silo_titanium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-g[rocket-silo]-d[titanium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-cargo-landing-pad-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_cargo_landing_pad_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-h[cargo-landing-pad]-a[steel-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-cargo-landing-pad-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_cargo_landing_pad_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-h[cargo-landing-pad]-b[aluminium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-cargo-landing-pad-titanium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_cargo_landing_pad_titanium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-h[cargo-landing-pad]-d[titanium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-battery-iron-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_battery_iron_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-i[battery]-a[iron-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-battery-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_battery_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-i[battery]-b[aluminium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-flying-robot-frame-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_flying_robot_frame_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-j[flying-robot-frame]-a[steel-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-flying-robot-frame-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_flying_robot_frame_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-j[flying-robot-frame]-b[aluminium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-low-density-structure-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_low_density_structure_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-k[low-density-structure]-a[steel-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-low-density-structure-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_low_density_structure_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-k[low-density-structure]-b[aluminium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-low-density-structure-copper-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_low_density_structure_copper_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-k[low-density-structure]-c[copper-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-low-density-structure-titanium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_low_density_structure_titanium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-k[low-density-structure]-d[titanium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-heavy-oil-cracking-hydrogen-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_heavy_oil_cracking_hydrogen_gas_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-o[heavy-oil-cracking]-i[hydrogen-gas]"
	},
	{
		type = "int-setting",
		name = "cc-fc-light-oil-cracking-hydrogen-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_light_oil_cracking_hydrogen_gas_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-p[light-oil-cracking]-i[hydrogen-gas]"
	},
	{
		type = "int-setting",
		name = "cc-fc-sulfur-hydrogen-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sulfur_hydrogen_gas_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-q[sulfur]-i[hydrogen-gas]"
	},
	{
		type = "int-setting",
		name = "cc-fc-plastic-bar-chlorine-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_plastic_bar_chlorine_gas_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-r[plastic-bar]-j[chlorine-gas]"
	},
	{
		type = "int-setting",
		name = "cc-fc-chemical-science-pack-sodium-hydroxide-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_chemical_science_pack_sodium_hydroxide_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-s[chemical-science-pack]-k[sodium-hydroxide]"
	},
	{
		type = "int-setting",
		name = "cc-fc-rocket-iron-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_rocket_iron_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-v[rocket]-a[iron-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-rocket-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_rocket_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-v[rocket]-b[aluminium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-poison-capsule-coal-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_poison_capsule_coal_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-w[poison-capsule]-g[coal]"
	},
	{
		type = "int-setting",
		name = "cc-fc-poison-capsule-chlorine-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_poison_capsule_chlorine_gas_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-w[poison-capsule]-j[chlorine-gas]"
	},
	{
		type = "int-setting",
		name = "cc-fc-slowdown-capsule-coal-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_slowdown_capsule_coal_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-w[slowdown-capsule]-g[coal]"
	},
	{
		type = "int-setting",
		name = "cc-fc-slowdown-capsule-sodium-hydroxide-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_slowdown_capsule_sodium_hydroxide_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-w[slowdown-capsule]-k[sodium-hydroxide]"
	},
	{
		type = "int-setting",
		name = "cc-fc-artillery-turret-titanium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_artillery_turret_titanium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-c[base]-z[artillery-turret]-d[titanium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-sodium-chloride-stone-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sodium_chloride_stone_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-a[sodium-chloride]-a[stone]"
	},
	{
		type = "int-setting",
		name = "cc-fc-sodium-chloride-water-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sodium_chloride_water_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-a[sodium-chloride]-b[water]"
	},
	{
		type = "int-setting",
		name = "cc-fc-sodium-chloride-sodium-chloride-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sodium_chloride_sodium_chloride_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-a[sodium-chloride]-e[sodium-chloride]"
	},
	{
		type = "double-setting",
		name = "cc-fc-sodium-chloride-signal-lightning-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sodium_chloride_signal_lightning_amount,
		minimum_value = 0.1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-a[sodium-chloride]-v[signal-lightning]"
	},
	{
		type = "int-setting",
		name = "cc-fc-sodium-chloride-electrolysis-sodium-chloride-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sodium_chloride_electrolysis_sodium_chloride_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-b[sodium-chloride-electrolysis]-a[sodium-chloride]"
	},
	{
		type = "int-setting",
		name = "cc-fc-sodium-chloride-electrolysis-water-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sodium_chloride_electrolysis_water_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-b[sodium-chloride-electrolysis]-b[water]"
	},
	{
		type = "int-setting",
		name = "cc-fc-sodium-chloride-electrolysis-sodium-hydroxide-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sodium_chloride_electrolysis_sodium_hydroxide_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-b[sodium-chloride-electrolysis]-e[sodium-hydroxide]"
	},
	{
		type = "int-setting",
		name = "cc-fc-sodium-chloride-electrolysis-chlorine-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sodium_chloride_electrolysis_chlorine_gas_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-b[sodium-chloride-electrolysis]-f[chlorine-gas]"
	},
	{
		type = "int-setting",
		name = "cc-fc-sodium-chloride-electrolysis-hydrogen-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sodium_chloride_electrolysis_hydrogen_gas_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-b[sodium-chloride-electrolysis]-g[hydrogen-gas]"
	},
	{
		type = "double-setting",
		name = "cc-fc-sodium-chloride-electrolysis-signal-lightning-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sodium_chloride_electrolysis_signal_lightning_amount,
		minimum_value = 0.1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-b[sodium-chloride-electrolysis]-v[signal-lightning]"
	},
	{
		type = "int-setting",
		name = "cc-fc-sodium-sodium-hydroxide-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sodium_sodium_hydroxide_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-c[sodium]-a[sodium-hydroxide]"
	},
	{
		type = "int-setting",
		name = "cc-fc-sodium-sodium-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sodium_sodium_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-c[sodium]-e[sodium]"
	},
	{
		type = "double-setting",
		name = "cc-fc-sodium-signal-lightning-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sodium_signal_lightning_amount,
		minimum_value = 0.1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-c[sodium]-v[signal-lightning]"
	},
	{
		type = "int-setting",
		name = "cc-fc-hydrogen-gas-from-sodium-sodium-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_hydrogen_gas_from_sodium_sodium_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-d[hydrogen-gas-from-sodium]-a[sodium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-hydrogen-gas-from-sodium-water-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_hydrogen_gas_from_sodium_water_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-d[hydrogen-gas-from-sodium]-b[water]"
	},
	{
		type = "int-setting",
		name = "cc-fc-hydrogen-gas-from-sodium-hydrogen-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_hydrogen_gas_from_sodium_hydrogen_gas_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-d[hydrogen-gas-from-sodium]-e[hydrogen-gas]"
	},
	{
		type = "double-setting",
		name = "cc-fc-hydrogen-gas-from-sodium-signal-lightning-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_hydrogen_gas_from_sodium_signal_lightning_amount,
		minimum_value = 0.1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-d[hydrogen-gas-from-sodium]-v[signal-lightning]"
	},
	{
		type = "int-setting",
		name = "cc-fc-solid-fuel-from-hydrogen-gas-coal-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_solid_fuel_from_hydrogen_gas_coal_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-e[solid-fuel-from-hydrogen-gas]-a[coal]"
	},
	{
		type = "int-setting",
		name = "cc-fc-solid-fuel-from-hydrogen-gas-hydrogen-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_solid_fuel_from_hydrogen_gas_hydrogen_gas_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-e[solid-fuel-from-hydrogen-gas]-b[hydrogen-gas]"
	},
	{
		type = "int-setting",
		name = "cc-fc-solid-fuel-from-hydrogen-gas-solid-fuel-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_solid_fuel_from_hydrogen_gas_solid_fuel_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-e[solid-fuel-from-hydrogen-gas]-e[solid-fuel]"
	},
	{
		type = "double-setting",
		name = "cc-fc-solid-fuel-from-hydrogen-gas-signal-lightning-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_solid_fuel_from_hydrogen_gas_signal_lightning_amount,
		minimum_value = 0.1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-e[solid-fuel-from-hydrogen-gas]-v[signal-lightning]"
	},
	{
		type = "int-setting",
		name = "cc-fc-enriched-aluminium-ore-iron-ore-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_enriched_aluminium_ore_iron_ore_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-f[enriched-aluminium-ore]-a[iron-ore]"
	},
	{
		type = "int-setting",
		name = "cc-fc-enriched-aluminium-ore-sodium-hydroxide-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_enriched_aluminium_ore_sodium_hydroxide_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-f[enriched-aluminium-ore]-b[sodium-hydroxide]"
	},
	{
		type = "int-setting",
		name = "cc-fc-enriched-aluminium-ore-water-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_enriched_aluminium_ore_water_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-f[enriched-aluminium-ore]-c[water]"
	},
	{
		type = "int-setting",
		name = "cc-fc-enriched-aluminium-ore-enriched-aluminium-ore-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_enriched_aluminium_ore_enriched_aluminium_ore_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-f[enriched-aluminium-ore]-e[enriched-aluminium-ore]"
	},
	{
		type = "double-setting",
		name = "cc-fc-enriched-aluminium-ore-signal-lightning-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_enriched_aluminium_ore_signal_lightning_amount,
		minimum_value = 0.1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-f[enriched-aluminium-ore]-v[signal-lightning]"
	},
	{
		type = "int-setting",
		name = "cc-fc-aluminium-plate-coal-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_aluminium_plate_coal_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-g[aluminium-plate]-a[coal]"
	},
	{
		type = "int-setting",
		name = "cc-fc-aluminium-plate-enriched-aluminium-ore-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_aluminium_plate_enriched_aluminium_ore_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-g[aluminium-plate]-b[enriched-aluminium-ore]"
	},
	{
		type = "int-setting",
		name = "cc-fc-aluminium-plate-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_aluminium_plate_aluminium_plate_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-g[aluminium-plate]-e[aluminium-plate]"
	},
	{
		type = "double-setting",
		name = "cc-fc-aluminium-plate-signal-lightning-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_aluminium_plate_signal_lightning_amount,
		minimum_value = 0.1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-g[aluminium-plate]-v[signal-lightning]"
	},
	{
		type = "int-setting",
		name = "cc-fc-enriched-titanium-ore-copper-ore-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_enriched_titanium_ore_copper_ore_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-i[enriched-titanium-ore]-a[copper-ore]"
	},
	{
		type = "int-setting",
		name = "cc-fc-enriched-titanium-ore-sulfuric-acid-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_enriched_titanium_ore_sulfuric_acid_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-i[enriched-titanium-ore]-b[sulfuric-acid]"
	},
	{
		type = "int-setting",
		name = "cc-fc-enriched-titanium-ore-enriched-titanium-ore-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_enriched_titanium_ore_enriched_titanium_ore_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-i[enriched-titanium-ore]-e[enriched-titanium-ore]"
	},
	{
		type = "double-setting",
		name = "cc-fc-enriched-titanium-ore-signal-lightning-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_enriched_titanium_ore_signal_lightning_amount,
		minimum_value = 0.1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-i[enriched-titanium-ore]-v[signal-lightning]"
	},
	{
		type = "int-setting",
		name = "cc-fc-titanium-tetrachloride-enriched-titanium-ore-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_titanium_tetrachloride_enriched_titanium_ore_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-j[titanium-tetrachloride]-a[enriched-titanium-ore]"
	},
	{
		type = "int-setting",
		name = "cc-fc-titanium-tetrachloride-coal-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_titanium_tetrachloride_coal_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-j[titanium-tetrachloride]-b[coal]"
	},
	{
		type = "int-setting",
		name = "cc-fc-titanium-tetrachloride-chlorine-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_titanium_tetrachloride_chlorine_gas_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-j[titanium-tetrachloride]-c[chlorine-gas]"
	},
	{
		type = "int-setting",
		name = "cc-fc-titanium-tetrachloride-titanium-tetrachloride-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_titanium_tetrachloride_titanium_tetrachloride_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-j[titanium-tetrachloride]-e[titanium-tetrachloride]"
	},
	{
		type = "double-setting",
		name = "cc-fc-titanium-tetrachloride-signal-lightning-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_titanium_tetrachloride_signal_lightning_amount,
		minimum_value = 0.1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-j[titanium-tetrachloride]-v[signal-lightning]"
	},
	{
		type = "int-setting",
		name = "cc-fc-titanium-plate-titanium-tetrachloride-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_titanium_plate_titanium_tetrachloride_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-k[titanium-plate]-a[titanium-tetrachloride]"
	},
	{
		type = "int-setting",
		name = "cc-fc-titanium-plate-sodium-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_titanium_plate_sodium_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-k[titanium-plate]-b[sodium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-titanium-plate-titanium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_titanium_plate_titanium_plate_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-k[titanium-plate]-e[titanium-plate]"
	},
	{
		type = "int-setting",
		name = "cc-fc-titanium-plate-sodium-chloride-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_titanium_plate_sodium_chloride_amount,
		minimum_value = 1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-k[titanium-plate]-f[sodium-chloride]"
	},
	{
		type = "double-setting",
		name = "cc-fc-titanium-plate-signal-lightning-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_titanium_plate_signal_lightning_amount,
		minimum_value = 0.1,
		maximum_value = 2047,
		order = "x[full-control]-e[recipe]-f[cc]-k[titanium-plate]-v[signal-lightning]"
	},
})
