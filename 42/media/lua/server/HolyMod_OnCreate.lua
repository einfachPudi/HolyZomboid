HolyMod_OnCreate = HolyMod_OnCreate or {}

-- Fills the shaker with the given fluid after the recipe removed the water from it.
local function fillShaker(craftRecipeData, fluidName)
    local fluid = Fluid.Get(fluidName)
    if not fluid then
        print("HolyMod: fluid " .. fluidName .. " not found")
        return
    end

    local items = craftRecipeData:getAllInputItems()
    for i = 0, items:size() - 1 do
        local item = items:get(i)
        if item:getFullType() == "HolyMod.HolyShaker" and item:getFluidContainer() then
            local fc = item:getFluidContainer()
            fc:addFluid(fluid, fc:getFreeCapacity())
            item:syncItemFields()
            return
        end
    end
end

function HolyMod_OnCreate.mixIcedTea(craftRecipeData, character)
    fillShaker(craftRecipeData, "HolyMod_IcedTea")
end

function HolyMod_OnCreate.mixEnergy(craftRecipeData, character)
    fillShaker(craftRecipeData, "HolyMod_Energy")
end

function HolyMod_OnCreate.mixHydration(craftRecipeData, character)
    fillShaker(craftRecipeData, "HolyMod_Hydration")
end
