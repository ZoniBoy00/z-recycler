--------------------------------------------------------------------------------
-- Z-Recycler Client
-- Handles UI, interactions, and animations
--------------------------------------------------------------------------------

local activeRecyclerBlips = {}

--------------------------------------------------------------------------------
-- UI Functions
--------------------------------------------------------------------------------

local function OpenRecyclerUI()
    lib.callback('z-recycler:getPlayerRecyclables', false, function(inventory)
        if not inventory or #inventory == 0 then
            lib.notify({
                title = _('menu_title'),
                description = _('no_items'),
                type = 'error',
                icon = 'fa-solid fa-recycle'
            })
            return
        end

        SetNuiFocus(true, true)
        SendNUIMessage({
            action = 'open',
            items = inventory,
            recyclables = Config.RecyclableItems
        })
    end)
end

RegisterNUICallback('close', function(_, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({action = 'close'})
    cb('ok')
end)

RegisterNUICallback('recycle', function(data, cb)
    -- Close UI
    SetNuiFocus(false, false)
    SendNUIMessage({action = 'close'})
    
    -- Find item config
    local itemConfig = nil
    for _, config in ipairs(Config.RecyclableItems) do
        if config.item == data.item then
            itemConfig = config
            break
        end
    end
    
    if not itemConfig then
        cb('ok')
        return
    end
    
    -- Start processing with animation
    lib.requestAnimDict(Config.Processing.animation.dict)
    
    -- Calculate duration based on amount (more items = longer time)
    local processingTime = Config.Processing.duration * data.amount
    
    if lib.progressBar({
        duration = processingTime,
        label = _('processing', itemConfig.label),
        useWhileDead = false,
        canCancel = true,
        disable = {move = true, car = true, combat = true, inventory = true},
        anim = {
            dict = Config.Processing.animation.dict,
            clip = Config.Processing.animation.clip
        }
    }) then
        TriggerServerEvent('z-recycler:processItem', data.item, data.amount)
    else
        lib.notify({
            description = _('cancelled'),
            type = 'inform'
        })
    end
    
    cb('ok')
end)

--------------------------------------------------------------------------------
-- Recycler Initialization
--------------------------------------------------------------------------------

CreateThread(function()
    for i, recycler in ipairs(Config.Recyclers) do
        -- Spawn recycler prop
        lib.requestModel(recycler.prop)
        local obj = CreateObject(recycler.prop, recycler.coords.x, recycler.coords.y, recycler.coords.z - 1.0, false, false, false)
        PlaceObjectOnGroundProperly(obj)
        SetEntityHeading(obj, recycler.heading or 0.0)
        FreezeEntityPosition(obj, true)
        
        -- Add ox_target interaction
        exports.ox_target:addLocalEntity(obj, {
            {
                name = 'recycler_' .. i,
                label = _('target_label'),
                icon = 'fa-solid fa-recycle',
                onSelect = function()
                    OpenRecyclerUI()
                end,
                distance = 2.5
            }
        })

        -- Create blip if enabled
        if recycler.blip and recycler.blip.enabled then
            local blip = AddBlipForCoord(recycler.coords.x, recycler.coords.y, recycler.coords.z)
            SetBlipSprite(blip, recycler.blip.sprite)
            SetBlipDisplay(blip, 4)
            SetBlipScale(blip, recycler.blip.scale)
            SetBlipColour(blip, recycler.blip.color)
            SetBlipAsShortRange(blip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(recycler.label or _('blip_name'))
            EndTextCommandSetBlipName(blip)
            
            activeRecyclerBlips[i] = blip
        end
    end
end)
