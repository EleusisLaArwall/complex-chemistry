-- Complex Chemistry Mod Settings
local cc_defaults = require ("cc-defaults")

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
	}
})
