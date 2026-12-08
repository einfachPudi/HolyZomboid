require "Items/ProceduralDistributions"

-- Loot weights per ProceduralDistributions list.
-- Powder weights are for all flavours together: each of the three flavours gets a third of them,
-- so the total amount of powder stays the same and the flavour you find is random.
local EndstationHolyDrinks_PowderLoot = {
    -- Kitchen cabinets
    KitchenBreakfast = 4,
    KitchenDryFood = 4,
    KitchenRandom = 2,
    -- Supermarket
    GigamartBakingMisc = 10,
    GigamartBottles = 4,
    StoreShelfDrinks = 4,
    StoreShelfCombo = 4,       -- snack shelves: movie rental, candy store, convenience stores, gas stations, many shops
    GroceryStorageCrate1 = 1,
    GigamartDryGoods = 4,      -- gigamart, grocery, generalstore
    StoreShelfSnacks = 4,      -- convenience/corner/zippee stores, gas stations
    GasStorageCombo = 3,       -- storage rooms of corner/zippee/convenience stores, gas stations
    -- Theatre / arena snack counter
    TheatreSnacks = 6,
    TheatreDrinks = 6,
    -- Cafe
    CafeCounterMix = 4,
}

local EndstationHolyDrinks_PowderFlavours = 3

local EndstationHolyDrinks_PowderLootPerFlavour = {}
for listName, weight in pairs(EndstationHolyDrinks_PowderLoot) do
    EndstationHolyDrinks_PowderLootPerFlavour[listName] = weight / EndstationHolyDrinks_PowderFlavours
end

local EndstationHolyDrinks_Loot = {
    ["EndstationHolyDrinks.HolyPowderIcedTea"] = EndstationHolyDrinks_PowderLootPerFlavour,
    ["EndstationHolyDrinks.HolyPowderEnergy"] = EndstationHolyDrinks_PowderLootPerFlavour,
    ["EndstationHolyDrinks.HolyPowderHydration"] = EndstationHolyDrinks_PowderLootPerFlavour,
    ["EndstationHolyDrinks.HolyShaker"] = {
        -- Sports
        GymLockers = 20,
        PoolLockers = 20,
        FitnessTrainer = 20,
        SportStoreAccessories = 20,
        SportStoreBaseball = 15,
        ChangeroomCounters = 8,
        BoxingLockers = 8,
        -- Household
        KitchenDishes = 5,
        GigamartHousewares = 5,
        -- Shops (next to the powders)
        StoreShelfCombo = 3,       -- snack shelves: movie rental, convenience stores, gas stations, ...
        StoreShelfDrinks = 3,      -- drink shelves: convenience/corner/zippee stores, gas stations
        GigamartBottles = 3,       -- gigamart, grocery, generalstore
        GasStorageCombo = 2,       -- storage rooms of stores and gas stations
    },
}

local function addLoot()
    for item, lists in pairs(EndstationHolyDrinks_Loot) do
        for listName, weight in pairs(lists) do
            local dist = ProceduralDistributions.list[listName]
            if dist and dist.items then
                table.insert(dist.items, item)
                table.insert(dist.items, weight)
            else
                print("EndstationHolyDrinks: distribution list not found: " .. listName)
            end
        end
    end
end

Events.OnPreDistributionMerge.Add(addLoot)
