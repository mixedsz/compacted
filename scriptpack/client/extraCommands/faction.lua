RegisterCommand('uifix', function()
    lib.hideContext()
    lib.hideTextUI()
end)

RegisterCommand('fextra', function()
    handleVehicleFeature('extra', function(vehicle)
        local options = {}
        for i = 1, 30 do
            if DoesExtraExist(vehicle, i) then
                local extraStatus = IsVehicleExtraTurnedOn(vehicle, i)
                local extraName = ('Extra #%d'):format(i)
                options[extraName] = {
                    description = extraStatus == 1 and 'State: Enabled' or 'State: Disabled',
                    event = 'Palms_faction:vehicle:toggleExtra',
                    args = { vehicleId = vehicle, extraIndex = i }
                }
            end
        end
        setupContextMenu('faction_extras', 'Vehicle Extras', options)
    end)
end)

RegisterCommand('ftint', function()
    handleVehicleFeature('tint', function(vehicle)
        local count = GetNumVehicleWindowTints(vehicle)
        local options = {}
        for i = 1, count do
            local tintState = GetVehicleWindowTint(vehicle)
            local getTintName = GetWindowName[i] or 'Unknown'
            local tintName = ('Tint %s'):format(getTintName)
            options[tintName] = {
                description = tintState == i and 'Enabled' or 'Disabled',
                event = 'Palms_faction:vehicle:changeTints',
                args = { vehicleId = vehicle, tintIndex = i }
            }
        end
        setupContextMenu('faction_tints', 'Vehicle Tints', options)
    end)
end)

RegisterCommand('flivery', function()
    handleVehicleFeature('livery', function(vehicle)
        local count = GetVehicleLiveryCount(vehicle)
        local options = {}
        for i = 1, count do
            local liveryState = GetVehicleLivery(vehicle)
            local liveryName = ('Livery #%d'):format(i)
            options[liveryName] = {
                description = liveryState == i and 'State: Enabled' or 'State: Disabled',
                event = 'Palms_faction:vehicle:toggleLivery',
                args = { vehicleId = vehicle, liveryIndex = i }
            }
        end
        setupContextMenu('faction_livery', 'Vehicle Livery', options)
    end)
end)

RegisterCommand('fclean', function()
    handleVehicleFeature('clean', function(vehicle)
        lib.progressBar({
            duration = 2000,
            label = 'Cleaning Vehicle..',
            useWhileDead = false,
            canCancel = true,
            disable = { car = true }
        })
        SetVehicleDirtLevel(vehicle, 0.0)
    end)
end)

RegisterCommand('reloadchar', function(source)
    TriggerEvent('illenium-appearance:client:reloadSkin', source)
end)

RegisterCommand('fsv', function()
    ESX.TriggerServerCallback('esx_chatforadmin:getJob', function(jobTitle, jobGrade)
        if isFactionJob() then
            local options = {}
            for _, vehicle in ipairs(Config.Vehicle[jobTitle] or {}) do
                if vehicle.minGrade <= jobGrade then
                    options[vehicle.name] = {
                        description = 'Required grade ' .. vehicle.minGrade,
                        event = 'Palms_faction:vehicle:spawn',
                        args = { model = vehicle.model }
                    }
                end
            end
            setupContextMenu('faction_menu', 'Spawn Vehicle', options)
        end
    end)
end)

-- Event Handlers

AddEventHandler('Palms_faction:vehicle:toggleExtra', function(data)
    if isFactionJob() and type(data.vehicleId) == 'number' and type(data.extraIndex) == 'number' then
        local extraStatus = IsVehicleExtraTurnedOn(data.vehicleId, data.extraIndex)
        SetVehicleAutoRepairDisabled(data.vehicleId, true)
        SetVehicleExtra(data.vehicleId, data.extraIndex, extraStatus ~= 1)
        if extraStatus ~= 1 then TriggerServerEvent('esx:fix') end
        TriggerEvent('Palms_faction:vehicle:extra')
    end
end)

AddEventHandler('Palms_faction:vehicle:changeTints', function(data)
    if isFactionJob() and type(data.vehicleId) == 'number' and type(data.tintIndex) == 'number' then
        SetVehicleWindowTint(data.vehicleId, data.tintIndex)
        TriggerServerEvent('esx:fix')
        TriggerEvent('Palms_faction:vehicle:tint')
    end
end)

AddEventHandler('Palms_faction:vehicle:toggleLivery', function(data)
    if isFactionJob() and type(data.vehicleId) == 'number' and type(data.liveryIndex) == 'number' then
        SetVehicleLivery(data.vehicleId, data.liveryIndex)
        TriggerEvent('Palms_faction:vehicle:livery')
    end
end)

RegisterNetEvent('Palms_faction:vehicle:spawn', function(data)
    local model = data.model
    local modelHash = GetHashKey(model)
    if not IsModelInCdimage(modelHash) then return end
    RequestModel(modelHash)
    while not HasModelLoaded(modelHash) do
        Citizen.Wait(10)
    end
    local playerPed = PlayerPedId()
    local vehicle = CreateVehicle(modelHash, GetEntityCoords(playerPed), GetEntityHeading(playerPed), true, false)
    TaskWarpPedIntoVehicle(playerPed, vehicle, -1)
    SetVehicleEngineHealth(vehicle, 1000)
    SetVehicleEngineOn(vehicle, true, true)
    SetVehicleFixed(vehicle)
    SetVehicleDirtLevel(vehicle, 0.1)
    SetModelAsNoLongerNeeded(modelHash)
end)
