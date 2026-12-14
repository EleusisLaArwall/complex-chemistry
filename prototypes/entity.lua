require ("__base__.prototypes.entity.pipecovers")

local hit_effects = require ("__base__.prototypes.entity.hit-effects")
local sounds = require("__base__.prototypes.entity.sounds")

data:extend(
{
	{
		type = "assembling-machine",
		name = "cc-electrochemical-furnace",
		icon = "__complex-chemistry__/graphics/icons/electrochemical-furnace.png",
		flags = {"placeable-neutral","placeable-player", "player-creation"},
		minable = {mining_time = 0.1, result = "cc-electrochemical-furnace"},
--		fast_replaceable_group = "chemical-plant",
		max_health = 300,
		corpse = "chemical-plant-remnants",
		dying_explosion = "chemical-plant-explosion",
		icon_draw_specification = {shift = {0, -0.3}},
		circuit_wire_max_distance = assembling_machine_circuit_wire_max_distance,
		circuit_connector = circuit_connector_definitions["assembling-machine"],--electric-mining-drill
		collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
		selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
		damaged_trigger_effect = hit_effects.entity(),
		drawing_box_vertical_extension = 0.4,
		module_slots = 2,
		allowed_effects = {"consumption", "speed", "productivity", "pollution", "quality"},
		use_mirroring = true,
		graphics_set =
		{
			animation =
			{
				north =
				{
					layers =
					{
						{
							filename = "__complex-chemistry__/graphics/entity/electrochemical-furnace/electrochemical-furnace-vert.png",
							priority = "high",
							width = 239,
							height = 239,
							shift = util.by_pixel(-0.5, -0.5),
							scale = 0.5
						},
						{
							filename = "__complex-chemistry__/graphics/entity/electrochemical-furnace/electrochemical-furnace-vert-shadow.png",
							priority = "high",
							width = 259,
							height = 203,
							draw_as_shadow = true,
							shift = util.by_pixel(19.25, -0.25),--7.75),
							scale = 0.5
						}
					}
				},
				east =
				{
					layers =
					{
						{
							filename = "__complex-chemistry__/graphics/entity/electrochemical-furnace/electrochemical-furnace-hori.png",
							priority = "high",
							width = 239,
							height = 239,
							shift = util.by_pixel(-0.5, -0.5),
							scale = 0.5
						},
						{
							filename = "__complex-chemistry__/graphics/entity/electrochemical-furnace/electrochemical-furnace-hori-shadow.png",
							priority = "high",
							width = 259,
							height = 171,
							draw_as_shadow = true,
							shift = util.by_pixel(19.25, 7.75),
							scale = 0.5
						}
					}
				},
				south =
				{
					layers =
					{
						{
							filename = "__complex-chemistry__/graphics/entity/electrochemical-furnace/electrochemical-furnace-vert.png",
							priority = "high",
							width = 239,
							height = 239,
							shift = util.by_pixel(-0.5, -0.5),
							scale = 0.5
						},
						{
							filename = "__complex-chemistry__/graphics/entity/electrochemical-furnace/electrochemical-furnace-vert-shadow.png",
							priority = "high",
							width = 259,
							height = 203,
							draw_as_shadow = true,
							shift = util.by_pixel(19.25, -0.25),
							scale = 0.5
						}
					}
				},
				west =
				{
					layers =
					{
						{
							filename = "__complex-chemistry__/graphics/entity/electrochemical-furnace/electrochemical-furnace-hori.png",
							priority = "high",
							width = 239,
							height = 239,
							shift = util.by_pixel(-0.5, -0.5),
							scale = 0.5
						},
						{
							filename = "__complex-chemistry__/graphics/entity/electrochemical-furnace/electrochemical-furnace-hori-shadow.png",
							priority = "high",
							width = 259,
							height = 171,
							draw_as_shadow = true,
							shift = util.by_pixel(19.25, 7.75),
							scale = 0.5
						}
					}
				}
			},
			working_visualisations =
			{
				{
					fadeout = true,
					animation =
					{
						layers =
						{
							{
								filename = "__base__/graphics/entity/electric-furnace/electric-furnace-heater.png",
								priority = "high",
								width = 60,
								height = 56,
								frame_count = 12,
								animation_speed = 0.5,
								draw_as_glow = true,
								shift = util.by_pixel(1.75, 32.75),
								scale = 0.5
							},
							{
								filename = "__complex-chemistry__/graphics/entity/electrochemical-furnace/electrochemical-furnace-light.png",
								blend_mode = "additive",
								width = 202,
								height = 202,
								repeat_count = 12,
								draw_as_glow = true,
								shift = util.by_pixel(1, 0),
								scale = 0.5,
							},
						}
					},
				},
				{
					fadeout = true,
					animation =
					{
						filename = "__base__/graphics/entity/electric-furnace/electric-furnace-ground-light.png",
						blend_mode = "additive",
						width = 166,
						height = 124,
						draw_as_light = true,
						shift = util.by_pixel(3, 69),
						scale = 0.5,
					},
				},
				{
					animation =
					{
						filename = "__base__/graphics/entity/electric-furnace/electric-furnace-propeller-1.png",
						priority = "high",
						width = 37,
						height = 25,
						frame_count = 4,
						animation_speed = 0.5,
						shift = util.by_pixel(-20.5, -18.5),
						scale = 0.5
					}
				},
				{
					apply_recipe_tint = "primary",
					animation =
					{
						filename = "__complex-chemistry__/graphics/entity/electrochemical-furnace/boiling-green-patch.png",
						priority = "high",
						width = 30,
						height = 20,
						frame_count = 32,
						animation_speed = 0.5,
						shift = util.by_pixel(-21.75, -41.25),
						scale = 0.5
					}
				},
				{
					apply_recipe_tint = "secondary",
					animation =
					{
						filename = "__complex-chemistry__/graphics/entity/electrochemical-furnace/boiling-green-patch-mask.png",
						priority = "high",
						width = 30,
						height = 20,
						frame_count = 32,
						animation_speed = 0.5,
						shift = util.by_pixel(-21.75, -41.25),
						scale = 0.5
					}
				}
			},
			water_reflection =
			{
				pictures =
				{
					filename = "__base__/graphics/entity/electric-furnace/electric-furnace-reflection.png",
					priority = "extra-high",
					width = 24,
					height = 24,
					shift = util.by_pixel(5, 40),
					variation_count = 1,
					scale = 5
				},
				rotate = false,
				orientation_to_variation = false
			}
		},
		impact_category = "metal-large",
		open_sound = {filename = "__base__/sound/open-close/fluid-open.ogg", volume = 0.55},
		close_sound = {filename = "__base__/sound/open-close/fluid-close.ogg", volume = 0.54},
		working_sound =
		{
			sound = sound_variations("__base__/sound/chemical-plant", 3, 0.5),
			fade_in_ticks = 4,
			fade_out_ticks = 20
		},
		crafting_speed = 2,
		energy_source =
		{
			type = "electric",
			usage_priority = "secondary-input",
			emissions_per_minute = { pollution = 2 }
		},
		energy_usage = "290kW",
		crafting_categories = {"kiln-smelting", "kiln-smelting-with-fluid"},
		fluid_boxes =
		{
			{
				production_type = "input",
				pipe_covers = pipecoverspictures(),
				volume = 1000,
				pipe_connections =
				{
					{
						flow_direction="input",
						direction = defines.direction.north,
						position = {-1, -1}
					}
				}
			},
			{
				production_type = "input",
				pipe_covers = pipecoverspictures(),
				volume = 1000,
				pipe_connections =
				{
					{
						flow_direction="input",
						direction = defines.direction.north,
						position = {1, -1}
					}
				}
			},
			{
				production_type = "output",
				pipe_covers = pipecoverspictures(),
				volume = 100,
				pipe_connections =
				{
					{
						flow_direction = "output",
						direction = defines.direction.south,
						position = {-1, 1}
					}
				}
			},
			{
				production_type = "output",
				pipe_covers = pipecoverspictures(),
				volume = 100,
				pipe_connections =
				{
					{
						flow_direction = "output",
						direction = defines.direction.south,
						position = {1, 1}
					}
				}
			}
		}
	},
}
)
