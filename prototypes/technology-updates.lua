-- FDSL is dependency
local ftech = require("__fdsl__.lib.technology")
--ftech.add_unlock("TECH", "RECIPE")
--ftech.add_unlock("", "")

-- Complex Chemistry Mod Settings
local cc_settings = require ("cc-settings")

-- Prereqs
if cc_settings.cc_enable_tech_prerequisites then
	ftech.add_prereq("plastics", "cc-complex-chemistry")
	ftech.add_prereq("sulfur-processing", "cc-complex-chemistry")
	ftech.add_prereq("solar-energy", "cc-chemical-material-processing")
	ftech.add_prereq("battery", "cc-chemical-material-processing")
	ftech.add_prereq("low-density-structure", "cc-chemical-material-processing")
	ftech.add_prereq("rocketry", "cc-chemical-material-processing")
	if mods["aai-industry"] then
		ftech.add_prereq("industrial-furnace", "cc-chemical-material-processing")
		ftech.add_prereq("electric-engine", "cc-chemical-material-processing")
	end
end

if cc_settings.cc_enable_oil_refinement_overhaul then
	ftech.add_unlock("oil-processing", "cc-basic-crude-oil-processing")
	ftech.add_unlock("oil-processing", "cc-sulfur-from-sour-gas")
	ftech.add_unlock("advanced-oil-processing", "cc-advanced-crude-oil-processing")
	ftech.add_unlock("advanced-oil-processing", "cc-processed-oil-refining")
end

if mods["crushing-industry"] and cc_settings.ci_ore_crushing then
	ftech.add_unlock("cc-complex-chemistry", "cc-sodium-chloride-from-sand")
	ftech.add_unlock("cc-chemical-material-processing", "cc-crushed-aluminium-ore")
	ftech.add_unlock("cc-chemical-material-processing", "cc-crushed-titanium-ore")
end

if mods["basic-chemistry"] then
	ftech.add_prereq("cc-complex-chemistry", "bc-basic-chemistry")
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
