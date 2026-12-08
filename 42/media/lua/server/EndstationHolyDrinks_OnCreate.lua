EndstationHolyDrinks_OnCreate = EndstationHolyDrinks_OnCreate or {}

-- Fills the shaker with the given fluid after the recipe removed the water from it.
local function fillShaker(craftRecipeData, fluidName)
    local fluid = Fluid.Get(fluidName)
    if not fluid then
        print("EndstationHolyDrinks: fluid " .. fluidName .. " not found")
        return
    end

    local items = craftRecipeData:getAllInputItems()
    for i = 0, items:size() - 1 do
        local item = items:get(i)
        if item:getFullType() == "EndstationHolyDrinks.HolyShaker" and item:getFluidContainer() then
            local fc = item:getFluidContainer()
            fc:addFluid(fluid, fc:getFreeCapacity())
            item:syncItemFields()
            return
        end
    end
end

function EndstationHolyDrinks_OnCreate.mixIcedTea(craftRecipeData, character)
    fillShaker(craftRecipeData, "EndstationHolyDrinks_IcedTea")
end

function EndstationHolyDrinks_OnCreate.mixEnergy(craftRecipeData, character)
    fillShaker(craftRecipeData, "EndstationHolyDrinks_Energy")
end

function EndstationHolyDrinks_OnCreate.mixHydration(craftRecipeData, character)
    fillShaker(craftRecipeData, "EndstationHolyDrinks_Hydration")
end
