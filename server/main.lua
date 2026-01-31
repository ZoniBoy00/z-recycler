--------------------------------------------------------------------------------
-- Z-Recycler Server
-- Handles item processing and reward distribution
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
-- Get Player's Recyclable Items
--------------------------------------------------------------------------------

lib.callback.register('z-recycler:getPlayerRecyclables', function(source)
    local recyclables = {}
    local inv = exports.ox_inventory:GetInventory(source)
    
    if not inv or not inv.items then
        return recyclables
    end
    
    -- Match inventory items with recyclable configs
    for _, recyclableConfig in ipairs(Config.RecyclableItems) do
        for _, invItem in pairs(inv.items) do
            if invItem and invItem.name == recyclableConfig.item then
                table.insert(recyclables, {
                    item = invItem.name,
                    label = recyclableConfig.label,
                    count = invItem.count,
                    minAmount = recyclableConfig.minAmount,
                    maxAmount = recyclableConfig.maxAmount
                })
                break
            end
        end
    end
    
    return recyclables
end)

--------------------------------------------------------------------------------
-- Process Recycling
--------------------------------------------------------------------------------

RegisterNetEvent('z-recycler:processItem', function(itemName, amount)
    local src = source
    local player = exports.qbx_core:GetPlayer(src)
    
    if not player then return end
    
    -- Find item config
    local itemConfig = nil
    for _, config in ipairs(Config.RecyclableItems) do
        if config.item == itemName then
            itemConfig = config
            break
        end
    end
    
    if not itemConfig then return end
    
    -- Validate amount range
    if amount < itemConfig.minAmount or amount > itemConfig.maxAmount then
        TriggerClientEvent('ox_lib:notify', src, {
            description = _('invalid_amount'),
            type = 'error'
        })
        return
    end
    
    -- Check inventory
    if exports.ox_inventory:GetItemCount(src, itemName) < amount then
        TriggerClientEvent('ox_lib:notify', src, {
            description = _('not_enough'),
            type = 'error'
        })
        return
    end
    
    -- Remove items
    if not exports.ox_inventory:RemoveItem(src, itemName, amount) then
        return
    end
    
    -- Process rewards
    for _, reward in ipairs(itemConfig.rewards) do
        if reward.type == 'money' then
            local moneyAmount = math.random(reward.amount.min, reward.amount.max) * amount
            player.Functions.AddMoney('cash', moneyAmount)
            
        elseif reward.type == 'item' then
            -- Check chance-based reward
            if not reward.chance or math.random(100) <= reward.chance then
                local itemAmount = math.random(reward.amount.min, reward.amount.max) * amount
                exports.ox_inventory:AddItem(src, reward.item, itemAmount)
            end
        end
    end
    
    -- Success notification
    TriggerClientEvent('ox_lib:notify', src, {
        title = _('menu_title'),
        description = _('success', amount, itemConfig.label),
        type = 'success',
        icon = 'fa-solid fa-recycle'
    })
    
    -- Debug logging
    if Config.Debug then
        print(('[z-recycler] %s recycled %dx %s'):format(GetPlayerName(src), amount, itemName))
    end
end)
