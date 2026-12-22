-- Complex Chemistry Mod Settings
local cc_settings = require ("cc-settings")

local item_sounds = require("__base__.prototypes.item_sounds")

data:extend(
{
	{
		type = "item",
		name = "cc-electrochemical-furnace",
		icon = "__complex-chemistry__/graphics/icons/electrochemical-furnace.png",
		subgroup = "smelting-machine",
		order = "c[electrochemical-furnace]",
		inventory_move_sound = item_sounds.electric_large_inventory_move,
		pick_sound = item_sounds.electric_large_inventory_pickup,
		drop_sound = item_sounds.electric_large_inventory_move,
		place_result = "cc-electrochemical-furnace",
		stack_size = 20
	},
--======================= SALT ======================= SALT ======================= SALT
	{
		type = "item",
		name = "cc-sodium-chloride",
		icon = "__complex-chemistry__/graphics/icons/sodium-chloride.png",
		pictures =
		{
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/sodium-chloride.png", scale = 0.5},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/sodium-chloride-1.png", scale = 0.5},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/sodium-chloride-2.png", scale = 0.5},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/sodium-chloride-3.png", scale = 0.5}
		},
		subgroup = "raw-resource",
		order = "h[chemistry]-c[sodium-chloride]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "cc-sodium-hydroxide",
		icon = "__complex-chemistry__/graphics/icons/sodium-hydroxide.png",
		pictures =
		{
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/sodium-hydroxide.png", scale = 0.5},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/sodium-hydroxide-1.png", scale = 0.5},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/sodium-hydroxide-2.png", scale = 0.5},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/sodium-hydroxide-3.png", scale = 0.5}
		},
		subgroup = "raw-resource",
		order = "h[chemistry]-d[sodium-hydroxide]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "cc-sodium",
		icon = "__complex-chemistry__/graphics/icons/sodium.png",
		pictures = {
			{size=64, filename="__complex-chemistry__/graphics/icons/sodium.png", scale=0.5},
			{size=64, filename="__complex-chemistry__/graphics/icons/sodium-1.png", scale=0.5},
			{size=64, filename="__complex-chemistry__/graphics/icons/sodium-2.png", scale=0.5},
			{size=64, filename="__complex-chemistry__/graphics/icons/sodium-3.png", scale=0.5}
		},
		subgroup = "raw-resource",
--		color_hint = { text = "I" },
		order = "h[chemistry]-e[sodium]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 100,
		weight = 2 * kg
	},
--======================= ALU ======================= ALU ======================= ALU
	{
		type = "item",
		name = "cc-aluminium-ore",
		icon = "__complex-chemistry__/graphics/icons/aluminium-ore.png",
		pictures =
		{
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/aluminium-ore.png", scale = 0.5, mipmap_count = 4},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/aluminium-ore-1.png", scale = 0.5, mipmap_count = 4},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/aluminium-ore-2.png", scale = 0.5, mipmap_count = 4},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/aluminium-ore-3.png", scale = 0.5, mipmap_count = 4}
		},
		subgroup = "raw-resource",
		order = "f[ore]-c[complex-chemistry]-c[aluminium-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg,
		hidden = not cc_settings.cc_resource_aluminium_ore
	},
	{
		type = "item",
		name = "cc-crushed-aluminium-ore",
		icon = "__complex-chemistry__/graphics/icons/crushed-aluminium-ore.png",
		pictures = {
			{size=64, filename="__complex-chemistry__/graphics/icons/crushed-aluminium-ore.png", scale=0.5},
			{size=64, filename="__complex-chemistry__/graphics/icons/crushed-aluminium-ore-1.png", scale=0.5},
			{size=64, filename="__complex-chemistry__/graphics/icons/crushed-aluminium-ore-2.png", scale=0.5}
		},
		subgroup = "raw-resource",
--		color_hint = { text = "I" },
		order = "f[ore]-c[complex-chemistry]-c[aluminium-ore]-c[crushed]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 100,
		weight = 2 * kg,
		hidden = not cc_settings.cc_resource_aluminium_ore or not mods["crushing-industry"] or not cc_settings.ci_ore_crushing
	},
	{
		type = "item",
		name = "cc-enriched-aluminium-ore",
		icon = "__complex-chemistry__/graphics/icons/enriched-aluminium-ore.png",
		pictures =
		{
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/enriched-aluminium-ore.png", scale = 0.5},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/enriched-aluminium-ore-1.png", scale = 0.5},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/enriched-aluminium-ore-2.png", scale = 0.5},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/enriched-aluminium-ore-3.png", scale = 0.5}
		},
		subgroup = "raw-resource",
--		color_hint = { text = "I" },
		order = "f[ore]-c[complex-chemistry]-c[aluminium-ore]-d[enriched]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 100,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "cc-aluminium-plate",
		icon = "__complex-chemistry__/graphics/icons/aluminium-plate.png",
		subgroup = "raw-material",
		order = "a[smelting]-b[copper]-f[aluminium-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		weight = 2 * kg
	},
--======================= TITAN ======================= TITAN ======================= TITAN
	{
		type = "item",
		name = "cc-titanium-ore",
		icon = "__complex-chemistry__/graphics/icons/titanium-ore.png",
		pictures =
		{
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/titanium-ore.png", scale = 0.5, mipmap_count = 4},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/titanium-ore-1.png", scale = 0.5, mipmap_count = 4},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/titanium-ore-2.png", scale = 0.5, mipmap_count = 4},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/titanium-ore-3.png", scale = 0.5, mipmap_count = 4}
		},
		subgroup = "raw-resource",
		order = "f[ore]-c[complex-chemistry]-f[titanium-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg,
		hidden = not cc_settings.cc_resource_titanium_ore
	},
	{
		type = "item",
		name = "cc-crushed-titanium-ore",
		icon = "__complex-chemistry__/graphics/icons/crushed-titanium-ore.png",
		pictures = {
			{size=64, filename="__complex-chemistry__/graphics/icons/crushed-titanium-ore.png", scale=0.5},
			{size=64, filename="__complex-chemistry__/graphics/icons/crushed-titanium-ore-1.png", scale=0.5},
			{size=64, filename="__complex-chemistry__/graphics/icons/crushed-titanium-ore-2.png", scale=0.5}
		},
		subgroup = "raw-resource",
--		color_hint = { text = "I" },
		order = "f[ore]-c[complex-chemistry]-f[titanium-ore]-c[crushed]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 100,
		weight = 2 * kg,
		hidden = not cc_settings.cc_resource_titanium_ore or not mods["crushing-industry"] or not cc_settings.ci_ore_crushing
	},
	{
		type = "item",
		name = "cc-enriched-titanium-ore",
		icon = "__complex-chemistry__/graphics/icons/enriched-titanium-ore.png",
		pictures =
		{
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/enriched-titanium-ore.png", scale = 0.5},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/enriched-titanium-ore-1.png", scale = 0.5},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/enriched-titanium-ore-2.png", scale = 0.5},
			{ size = 64, filename = "__complex-chemistry__/graphics/icons/enriched-titanium-ore-3.png", scale = 0.5}
		},
		subgroup = "raw-resource",
--		color_hint = { text = "I" },
		order = "f[ore]-c[complex-chemistry]-f[titanium-ore]-d[enriched]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 100,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "cc-titanium-plate",
		icon = "__complex-chemistry__/graphics/icons/titanium-plate.png",

		subgroup = "raw-material",
		order = "a[smelting]-c[titanium-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		weight = 2 * kg
	}
}
)
