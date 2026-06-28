-- Based on @hopefuldecay's mod "Rockets Launch Stacks" (https://mods.factorio.com/mod/zzzzlyra_rockets_launch_stacks)
-- Fixed logic by @RandomBruh aka @RandomUsername, forked and republished for 2.1 according to the Unlicense (https://unlicense.org/)

-- Minimum amount of stacks a rocket should carry.
local weightmultiplier = settings.startup["item_stack_multiplier"].value
-- Rocket price multiplier
local rocketcostmult = settings.startup["rocket_cost_multiplier"].value
-- Item types to update
local typesString = settings.startup["all-item-types"].value
-- Set of possible flags
local possibleFlags = { "draw-logistic-overlay", "hidden", "always-show", "hide-from-bonus-gui", "hide-from-fuel-tooltip",
    "not-stackable", "can-extend-inventory", "primary-place-result", "mod-openable", "only-in-cursor", "spawnable" }
-- Set for item types
local itemTypes = {}
-- Extracting individual types from the string
for typeStr in typesString:gmatch("[^%s,]+") do
    table.insert(itemTypes, typeStr)
end
-- Check set return true/false
function table.contains(table, element)
    for _, value in ipairs(table) do
        if value == element then
            return true
        end
    end
    return false
end

-- Some messing around to log all valid categories
--for category, _ in pairs(data.raw) do
--    log("Rockets Launch Stacks INFO: item category: ".. tostring(category).. " found")
--end

-- Loop through items and check flags
if itemTypes then
    for _, itemType in pairs(itemTypes) do
        if data.raw[itemType] then
            for _, item in pairs(data.raw[itemType]) do
                local shouldChange = true
                if item.flags then
                    for _, flag in ipairs(item.flags) do
                        if table.contains(possibleFlags, flag) then
                            if flag == "not-stackable" then
                                shouldChange = false
                                break
                            end
                        end
                    end
                end
                if shouldChange then
                    if item.weight ~= nil then
                        if item.weight > 1000 / item.stack_size / weightmultiplier * kg then
                            item.weight = 1000 / item.stack_size / weightmultiplier * kg
                        end
                        -- elseif item.stack_size ~= nil then
                        -- 	item.weight = 1000/item.stack_size/weightmultiplier * kg
                    end
                end
            end
        else
            -- THIS WILL LOG THE EXACT CULPRIT
            log("Rockets Launch Stacks WARNING: '" ..
            tostring(itemType) .. "' is defined in settings, but does not exist in data.raw!")
        end
    end
else
    log("Rockets Launch Stacks WARNING: '" ..
        tostring(itemTypes) .. "' was empty or invalid. No items were modified.")
end


silo = data.raw["rocket-silo"]
for ename, edata in pairs(silo) do
    edata.rocket_parts_required = edata.rocket_parts_required * rocketcostmult
end
