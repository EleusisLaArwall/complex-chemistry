require("__base__/prototypes/factoriopedia-util");
local resource_autoplace = require("resource-autoplace");
local tile_sounds = require("__base__.prototypes.tile.tile-sounds")

-- Complex Chemistry Mod Settings
local cc_settings = require ("cc-settings")

local function cc_resource(resource_parameters, autoplace_parameters)
	resource_autoplace.initialize_patch_set("cc-" .. resource_parameters.name, true)
--	return
	data:extend({
	{
		type = "resource",
		name = "cc-" .. resource_parameters.name,
		icon = "__complex-chemistry__/graphics/icons/" .. resource_parameters.name .. ".png",
		flags = {"placeable-neutral"},
		order="a-b-"..resource_parameters.order,
		tree_removal_probability = 0.8,
		tree_removal_max_distance = 32 * 32,
		minable = resource_parameters.minable or
		{
			mining_particle = "stone-particle",--resource_parameters.name_particle .. "-particle",
			mining_time = resource_parameters.mining_time,
			result = "cc-" .. resource_parameters.name
		},
		category = resource_parameters.category,
		subgroup = resource_parameters.subgroup,
		walking_sound = resource_parameters.walking_sound,
		driving_sound = resource_parameters.driving_sound,
		collision_mask = resource_parameters.collision_mask,
		collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
		selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
		autoplace = resource_autoplace.resource_autoplace_settings
		{
			name = "cc-" .. resource_parameters.name,
			order = resource_parameters.order,
			base_density = autoplace_parameters.base_density,
			base_spots_per_km = autoplace_parameters.base_spots_per_km2,
			has_starting_area_placement = autoplace_parameters.starting_area,--true,
			regular_rq_factor_multiplier = autoplace_parameters.regular_rq_factor_multiplier,
			starting_rq_factor_multiplier = autoplace_parameters.starting_rq_factor_multiplier,
			candidate_spot_count = autoplace_parameters.candidate_spot_count,
			tile_restriction = autoplace_parameters.tile_restriction
		},
		stage_counts = {15000, 9500, 5500, 2900, 1300, 400, 150, 80},
		stages =
		{
			sheet =
			{
				filename = "__complex-chemistry__/graphics/resources/" .. resource_parameters.name .. ".png",
				priority = "extra-high",
				size = 128,
				frame_count = 8,
				variation_count = 8,
				scale = 0.5
			}
		},
		map_color = resource_parameters.map_color,
		mining_visualisation_tint = resource_parameters.mining_visualisation_tint,
		factoriopedia_simulation = resource_parameters.factoriopedia_simulation
	},
	{
		type = "autoplace-control",
		name = "cc-" .. resource_parameters.name,
		localised_name = {"", "[entity=cc-" .. resource_parameters.name .. "] " , {"entity-name.cc-" .. resource_parameters.name }},
		richness = true,
		order = "a-" .. resource_parameters.order_autoplace_control,
		category = "resource"
	}
	})
	data.raw.planet.nauvis.map_gen_settings.autoplace_controls["cc-" .. resource_parameters.name] = {}
	data.raw.planet.nauvis.map_gen_settings.autoplace_settings.entity.settings["cc-" .. resource_parameters.name] = {}
	data.raw["map-gen-presets"]["default"]["rich-resources"]["basic_settings"]["autoplace_controls"]["cc-" .. resource_parameters.name] = { richness = "very-good"}
	data.raw["map-gen-presets"]["default"]["rail-world"]["basic_settings"]["autoplace_controls"]["cc-" .. resource_parameters.name] = { frequency = 0.33333333333, size = 3}
	data.raw["map-gen-presets"]["default"]["ribbon-world"]["basic_settings"]["autoplace_controls"]["cc-" .. resource_parameters.name] = { frequency = 3, size = 0.5, richness = 2}
end

if cc_settings.cc_resource_sodium_chloride then
	cc_resource(
		{
			name = "sodium-chloride",
			order = "b",
			order_autoplace_control = "c-a",
			map_color = {r=0.96, g=0.96, b=0.96},
			mining_time = 1,
			walking_sound = tile_sounds.walking.ore,
			driving_sound = tile_sounds.driving.stone,
			mining_visualisation_tint = {r = 0.96, g = 0.96, b = 0.96, a = 1.000},
			factoriopedia_simulation = {init = make_resource("cc-sodium-chloride")},
		},
		{
			starting_area = false,
			base_density = 6,
			regular_rq_factor_multiplier = 1.10,
			starting_rq_factor_multiplier = 1.2,
		}
	)
end

if cc_settings.cc_resource_aluminium_ore then
	cc_resource(
		{
			name = "aluminium-ore",
			order = "b",
			order_autoplace_control = "b-c",
			map_color = {r=0.96, g=0.64, b=0.64},
			mining_time = 1,
			walking_sound = tile_sounds.walking.ore,
			driving_sound = tile_sounds.driving.stone,
			mining_visualisation_tint = {r = 0.96, g = 0.96, b = 0.96, a = 1.000},
			factoriopedia_simulation = {init = make_resource("cc-aluminium-ore")},
		},
		{
			starting_area = false,
			base_density = 6,
			regular_rq_factor_multiplier = 1.10,
			starting_rq_factor_multiplier = 1.2,
		}
	)
end

if cc_settings.cc_resource_titanium_ore then
	cc_resource(
		{
			name = "titanium-ore",
			order = "b",
			order_autoplace_control = "b-d",
			map_color = {r=0.36, g=0.36, b=0.36},
			mining_time = 2,
			walking_sound = tile_sounds.walking.ore,
			driving_sound = tile_sounds.driving.stone,
			mining_visualisation_tint = {r = 0.96, g = 0.96, b = 0.96, a = 1.000},
			factoriopedia_simulation = {init = make_resource("cc-titanium-ore")},
		},
		{
			starting_area = false,
			base_density = 6,
			regular_rq_factor_multiplier = 1.10,
			starting_rq_factor_multiplier = 1.2,
		}
	)
end
