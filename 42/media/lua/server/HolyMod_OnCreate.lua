HolyMod_OnCreate = HolyMod_OnCreate or {}

-- Fills the shaker with HolyMod_Drink after the recipe removed the water from it.
function HolyMod_OnCreate.mixHoly(craftRecipeData, character)
    local fluid = Fluid.Get("HolyMod_Drink")
    if not fluid then
        print("HolyMod: fluid HolyMod_Drink not found")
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
