-- RaccoonCity owns its native sandbox capacities. Never change its physical
-- item-container capacity or the Workshop wrapper. This final narrow layer
-- observes valid owned applied values and otherwise delegates the whole chain.
require "SuQingContainerUpgrade/Core"
local C = SuQingContainerUpgrade
C.Dynamic = C.Dynamic or {}
local D = C.Dynamic

D.types = {
    ["Base.ResidentEvilBackPack"] = { option = "ResidentEvilBackpackCapacity", default = 49 },
    ["Base.ResidentEvilSuspenders"] = { option = "ResidentEvilSuspendersCapacity", default = 10 },
}

local function integer(value, minimum, maximum)
    return type(value) == "number" and value == value
        and value >= minimum and value <= maximum and value == math.floor(value)
end

function D.IsDynamic(item)
    return item ~= nil and instanceof(item, "InventoryContainer")
        and D.types[item:getFullType()] ~= nil
end

-- Read the original mod's business baseline, never the native getter which
-- clamps an inventory container to50. Missing SandboxVars use original defaults.
function D.NativeCapacity(item, fallback)
    local policy = D.IsDynamic(item) and D.types[item:getFullType()]
    if not policy then return fallback end
    local value = SandboxVars and SandboxVars[policy.option]
    if not integer(value, 1, 1000) then value = policy.default end
    return value
end

function D.GetEffectiveCapacity(item, character)
    if not C.IsSinglePlayer() or not D.IsDynamic(item) or not C.IsSupported(item)
        or type(C.GetAppliedStats) ~= "function" then return nil end
    local ok, applied = pcall(C.GetAppliedStats, item)
    local owned = ok and integer(applied, 1, 100000)
    local capacity = D.NativeCapacity(item)
    if owned then capacity = math.max(capacity, applied) end
    -- These are the same ceil rules and trait precedence as RaccoonCity's
    -- BackpackCapacityOverride.lua. Do not multiply an already adjusted value.
    if character then
        if character:hasTrait(CharacterTrait.ORGANIZED) then
            return math.ceil(capacity * 1.3), owned
        elseif character:hasTrait(CharacterTrait.DISORGANIZED) then
            return math.ceil(capacity * 0.7), owned
        end
    end
    return capacity, owned
end

function D.Wrap(original)
    return function(container, character, ...)
        local item = container:getContainingItem()
        if item and D.IsDynamic(item) then
            local capacity, owned = D.GetEffectiveCapacity(item, character)
            if owned and capacity ~= nil then return capacity end
        end
        return original(container, character, ...)
    end
end

function D.IsReady()
    return D.installedFunction ~= nil and C.IsSinglePlayer()
end

function D.Install()
    if not C.IsSinglePlayer() or not __classmetatables or not ItemContainer then return false end
    local meta = __classmetatables[ItemContainer.class]
    local index = meta and meta.__index
    local original = index and index.getEffectiveCapacity
    if not original then return false end
    if original == D.installedFunction then return true end
    local wrapper = D.Wrap(original)
    index.getEffectiveCapacity = wrapper
    -- Record the exact predecessor so EX can distinguish this pass-through
    -- from an unrelated capacity replacement in the reverse load order.
    D.previousEffective = original
    D.installedFunction = wrapper
    return true
end

-- loadModAfter=RaccoonCityB42 is required so its original event installs first.
-- Reinstallation is idempotent for our current layer, but can follow a freshly
-- installed native layer at a later native startup event without polling.
Events.OnGameStart.Add(D.Install)
Events.OnServerStarted.Add(D.Install)

-- Only touch confirmed upgrades. Both upstream mods reapply their own base
-- values after crafting. Keep their settings, filters, weight and other logic.
local function owned(item, kind)
    if not item or not instanceof(item, "InventoryContainer") then return end
    local policy = C.compatibility.portableSources[item:getFullType()]
    if not policy or policy.bridge ~= kind or not C.IsSupported(item) then return end
    local record = C.GetRecord(item)
    if not record or record.schema ~= 2 or item:getModData().ExSuQingBackpackSuperUpgrade then return end
    return C.GetAppliedStats(item)
end

local function protectCases()
    local tc = TorontoCase
    if not tc or type(tc.updateCaseWeight) ~= "function" then return end
    if not D.caseWeight then
        local original = tc.updateCaseWeight
        D.caseWeight = function(item, ...)
            local result = original(item, ...)
            local _, reduction = owned(item, "case")
            if reduction and item:getWeightReduction() < reduction then item:setWeightReduction(reduction) end
            return result
        end
        tc.updateCaseWeight = D.caseWeight
    end
    local kit = tc.NVKit
    if kit and not D.nvCapacity and type(kit.updateCapacity) == "function" then
        local original = kit.updateCapacity
        D.nvCapacity = function(bag, ...)
            local item = bag and bag:getContainingItem()
            if item and item:getFullType() == "TorontoCase.NVcase" then
                local capacity = owned(item, "case")
                if capacity then
                    if bag:getCapacity() < capacity then item:setCapacity(capacity) end
                    return
                end
            end
            return original(bag, ...)
        end
        kit.updateCapacity = D.nvCapacity
    end
end

local function refreshBags(player)
    if not player then return end
    local inventory = player:getInventory()
    if not inventory then return end
    -- Native category filter avoids a Lua callback per inventory item.
    local bags = inventory:getAllCategoryRecurse("Container", ArrayList.new())
    for i = 0, bags:size() - 1 do
        local item = bags:get(i)
        local cap, reduction = owned(item, "camp")
        if cap then
            local limit = C.GetNativeCapacityLimit(item)
            local current, wr = C.ReadCapacity(item), item:getWeightReduction()
            if limit and (current < math.min(cap, limit) or wr < reduction) then
                local ok, err = C.SetStats(item, math.max(current, math.min(cap, limit)), math.max(wr, reduction))
                if not ok and not D.campWarning then
                    D.campWarning = true
                    print("[SuQingContainerUpgrade] camping refresh failed " .. tostring(err))
                end
            end
        end
    end
end

local function refreshPlayers()
    for i = 0, getNumActivePlayers() - 1 do refreshBags(getSpecificPlayer(i)) end
end

function D.BridgeReady(kind, fullType)
    if kind == "camp" then return D.campReady == true end
    return kind == "case" and TorontoCase and D.caseWeight and TorontoCase.updateCaseWeight == D.caseWeight
        and (fullType ~= "TorontoCase.NVcase" or (D.nvCapacity and TorontoCase.NVKit
            and TorontoCase.NVKit.updateCapacity == D.nvCapacity))
end

local function installPortable()
    if not C.IsSinglePlayer() then return end
    protectCases()
    -- Register after WildCamping has installed its own local event callbacks.
    if not D.campReady and WC_SandboxBags and type(WC_SandboxBags.player) == "function"
        and ArrayList and Events.EveryOneMinute then
        Events.EveryOneMinute.Add(refreshPlayers)
        Events.OnCreatePlayer.Add(function(index, player) refreshBags(player) end)
        D.campReady = true
    end
end

local function startPortable()
    installPortable()
    if D.campReady then refreshPlayers() end
    print("[SuQingContainerUpgrade] catalog 20261222 camp=" .. tostring(D.campReady == true)
        .. " cases=" .. tostring(D.caseWeight ~= nil) .. " NOX=" .. tostring(D.nvCapacity ~= nil))
end

-- OnInitWorld runs after all shared scripts, even if the provider is later
-- in the user's list. The post-start pass must follow the provider's reset.
local function registerPortable()
    if D.portableRegistered or not C.IsSinglePlayer() then return end
    D.portableRegistered = true
    installPortable()
    Events.OnGameStart.Add(startPortable)
end
Events.OnInitWorld.Add(registerPortable)
Events.OnGameStart.Add(installPortable)

return D
