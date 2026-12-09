-- FDSL is dependency
local ftech = require("__fdsl__.lib.technology")
--ftech.add_unlock("TECH", "RECIPE")
--ftech.add_unlock("", "")

-- Complex Chemistry Mod Settings
local cc_settings = require ("cc-settings")

-- Prereqs
ftech.add_prereq("plastics", "cc-electrolysis")
ftech.add_prereq("battery", "cc-aluminium")
ftech.add_prereq("solar-energy", "cc-aluminium")
ftech.add_prereq("low-density-structure", "cc-titanium")

if cc_settings.cc_enable_oil_refinement_overhaul then
	ftech.add_unlock("oil-processing", "cc-basic-crude-oil-processing")
	ftech.add_unlock("oil-processing", "cc-sulfur-from-sour-gas")
	ftech.add_unlock("advanced-oil-processing", "cc-advanced-crude-oil-processing")
	ftech.add_unlock("advanced-oil-processing", "cc-processed-oil-refining")
end

if mods["crushing-industry"] and cc_settings.ci_ore_crushing then
	ftech.add_unlock("cc-electrolysis", "cc-sodium-chloride-from-sand")
	ftech.add_unlock("cc-aluminium", "cc-crushed-aluminium-ore")
	ftech.add_unlock("cc-titanium", "cc-crushed-titanium-ore")
end

if mods["space-age"] then
-- VULCANUS
-- Adds foundry recipes to be unlocked with the foundry
-- ALU
	table.insert(data.raw.technology["foundry"].effects , {recipe = "cc-aluminium-from-lava", type = "unlock-recipe"})
	table.insert(data.raw.technology["foundry"].effects , {recipe = "cc-molten-aluminium", type = "unlock-recipe"})
	table.insert(data.raw.technology["foundry"].effects , {recipe = "cc-casting-aluminium", type = "unlock-recipe"})
-- TITANIUM
	table.insert(data.raw.technology["foundry"].effects , {recipe = "cc-titanium-from-lava", type = "unlock-recipe"})
	table.insert(data.raw.technology["foundry"].effects , {recipe = "cc-molten-titanium", type = "unlock-recipe"})
	table.insert(data.raw.technology["foundry"].effects , {recipe = "cc-casting-titanium", type = "unlock-recipe"})
end
