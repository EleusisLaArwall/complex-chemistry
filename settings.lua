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
		type = "bool-setting",
		name = "cc-enable-oil-refinement-overhaul",
		setting_type = "startup",
		default_value = cc_defaults.cc_enable_oil_refinement_overhaul,
		order = "e[recipe]-a"
	},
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
		order = "e[recipe]-c"
	},
	{
		type = "bool-setting",
		name = "cc-resource-aluminium-ore",
		setting_type = "startup",
		default_value = cc_defaults.cc_resource_aluminium_ore,
		order = "e[recipe]-f"
	},
	{
		type = "bool-setting",
		name = "cc-resource-titanium-ore",
		setting_type = "startup",
		default_value = cc_defaults.cc_resource_titanium_ore,
		order = "e[recipe]-g"
	},
	{
		type = "bool-setting",
		name = "cc-fc-overwrite",
		setting_type = "startup",
		default_value = cc_defaults.cc_fc_overwrite,--false,
		order = "v[setting]-f"
	}
})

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
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-a[roboport]-a[steel]"
	},
	{
		type = "int-setting",
		name = "cc-fc-roboport-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_roboport_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-a[roboport]-b[aluminium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-solar-panel-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_solar_panel_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-b[solar-panel]-a[steel]"
	},
	{
		type = "int-setting",
		name = "cc-fc-solar-panel-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_solar_panel_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-b[solar-panel]-b[aluminium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-nuclear-reactor-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_nuclear_reactor_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[settings]-fc-i[recipe]-c[base]-c[nuclear-reactor]-a[steel]"
	},
	{
		type = "int-setting",
		name = "cc-fc-nuclear-reactor-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_nuclear_reactor_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[settings]-fc-i[recipe]-c[base]-c[nuclear-reactor]-b[aluminium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-heat-pipe-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_heat_pipe_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-d[heat-pipe]-a[steel]"
	},
	{
		type = "int-setting",
		name = "cc-fc-heat-pipe-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_heat_pipe_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-d[heat-pipe]-b[aluminium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-heat-exchanger-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_heat_exchanger_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-e[heat-exchanger]-b[aluminium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-steam-turbine-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_steam_turbine_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-f[steam-turbine]-b[aluminium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-rocket-silo-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_rocket_silo_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[settings]-fc-i[recipe]-c[base]-g[rocket-silo]-a[steel]"
	},
	{
		type = "int-setting",
		name = "cc-fc-rocket-silo-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_rocket_silo_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[settings]-fc-i[recipe]-c[base]-g[rocket-silo]-b[aluminium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-rocket-silo-titanium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_rocket_silo_titanium_plate_amount,
		minimum_value = 0,
		maximum_value = 2047,
		order = "x[settings]-fc-i[recipe]-c[base]-g[rocket-silo]-d[titanium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-cargo-landing-pad-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_cargo_landing_pad_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-h[cargo-landing-pad]-a[steel]"
	},
	{
		type = "int-setting",
		name = "cc-fc-cargo-landing-pad-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_cargo_landing_pad_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-h[cargo-landing-pad]-b[aluminium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-cargo-landing-pad-titanium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_cargo_landing_pad_titanium_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-h[cargo-landing-pad]-d[titanium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-battery-iron-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_battery_iron_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-i[battery]-a[iron]"
	},
	{
		type = "int-setting",
		name = "cc-fc-battery-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_battery_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-i[battery]-b[aluminium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-flying-robot-frame-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_flying_robot_frame_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-j[flying-robot-frame]-a[steel]"
	},
	{
		type = "int-setting",
		name = "cc-fc-flying-robot-frame-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_flying_robot_frame_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-j[flying-robot-frame]-b[aluminium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-low-density-structure-steel-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_low_density_structure_steel_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-k[low-density-structure]-a[steel]"
	},
	{
		type = "int-setting",
		name = "cc-fc-low-density-structure-aluminium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_low_density_structure_aluminium_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-k[low-density-structure]-b[aluminium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-low-density-structure-copper-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_low_density_structure_copper_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-k[low-density-structure]-c[copper]"
	},
	{
		type = "int-setting",
		name = "cc-fc-low-density-structure-titanium-plate-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_low_density_structure_titanium_plate_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-k[low-density-structure]-d[titanium]"
	},
	{
		type = "int-setting",
		name = "cc-fc-heavy-oil-cracking-hydrogen-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_heavy_oil_cracking_hydrogen_gas_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-o[heavy-oil-cracking]-i[hydrogen-gas]"
	},
	{
		type = "int-setting",
		name = "cc-fc-light-oil-cracking-hydrogen-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_light_oil_cracking_hydrogen_gas_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-p[light-oil-cracking]-i[hydrogen-gas]"
	},
	{
		type = "int-setting",
		name = "cc-fc-sulfur-hydrogen-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_sulfur_hydrogen_gas_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-q[sulfur]-i[hydrogen-gas]"
	},
	{
		type = "int-setting",
		name = "cc-fc-plastic-bar-chlorine-gas-amount",
		setting_type = "startup",
		hidden = cc_full_control,
		default_value = cc_defaults.cc_fc_plastic_bar_chlorine_gas_amount,
		minimum_value = 0,
		maximum_value = 255,
		order = "x[settings]-fc-i[recipe]-c[base]-r[plastic-bar]-j[chlorine-gas]"
	},
})
