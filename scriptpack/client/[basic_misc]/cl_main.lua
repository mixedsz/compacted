-- Utility Functions
local function isFactionJob()
    local job = ESX.PlayerData.job.name
    return job == 'police' or job == 'ambulance' or job == 'apd'
end

local function handleVehicleFeature(featureName, callback)
    if isFactionJob() then
        local vehicle = cache.vehicle
        if vehicle then
            callback(vehicle)
        else
            print("No vehicle found.")
        end
    end
end

local function setupContextMenu(contextId, title, options)
    lib.registerContext({
        id = contextId,
        title = title,
        options = options
    })
    lib.showContext(contextId)
end
-- Config = {}
-- Config.Weapons = {}
-- -- Player Events
-- AddEventHandler("playerSpawned", function()
--     Wait(2500)
--     SetPlayerTargetingMode(2)
--     for i = 1, 15 do
--         EnableDispatchService(i, false)
--     end
--     Wait(0)
--     local playerPed = GetPlayerPed()
--     local selectedWeapon = GetSelectedPedWeapon(playerPed)
--     local weaponsConfig = Config.Weapons and Config.Weapons[selectedWeapon] -- Added check for Config.Weapons

--     if weaponsConfig then
--         if weaponsConfig.disableCritical then
--             SetPedSuffersCriticalHits(playerPed, false)
--         end
--         N_0x4757f00bc6323cfe(weaponsConfig.model, weaponsConfig.modifier)
--     else
--         print("Weapon configuration not found for weapon:", selectedWeapon) -- Added error handling
--     end
--     SetPlayerHealthRechargeMultiplier(PlayerId(), 0.0)
--     DisablePlayerVehicleRewards(PlayerId())
-- end)

-- Commands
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
            local getTintName = GetWindowName[i] or "Unknown"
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
    TriggerEvent("illenium-appearance:client:reloadSkin", source)
end)

RegisterCommand('showspawncode', function()
    local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
    if vehicle ~= 0 then
        local vehicleModel = GetEntityModel(vehicle)
        local vehicleName = GetDisplayNameFromVehicleModel(vehicleModel)
        print(vehicleName, vehicleModel)
    end
end)

RegisterCommand('autowalk', function()
    targetActive = not targetActive
    if not targetActive then
        ResetPlayerInputGait(PlayerId())
    else
        while targetActive do 
            Wait(0)
            if not IsPedInAnyVehicle(PlayerPedId(), false) then
                SimulatePlayerInputGait(PlayerId(), 1.0, 100, 1.0, 1, 1)
            end
        end
    end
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

RegisterCommand('clearped', function()
    for _, v in pairs(GetGamePool('CObject')) do
        if IsEntityAttachedToEntity(PlayerPedId(), v) then
            SetEntityAsMissionEntity(v, true, true)
            DeleteObject(v)
            DeleteEntity(v)
        end
    end
end)


RegisterCommand('propfix', function()
    for _, v in pairs(GetGamePool('CObject')) do
        if IsEntityAttachedToEntity(PlayerPedId(), v) then
            SetEntityAsMissionEntity(v, true, true)
            DeleteObject(v)
            DeleteEntity(v)
        end
    end
end)

RegisterCommand('fsv', function()
    ESX.TriggerServerCallback('esx_chatforadmin:getJob', function(jobTitle, jobGrade)
        if isFactionJob() then
            local options = {}
            for _, vehicle in ipairs(Config.Vehicle[jobTitle] or {}) do
                if vehicle.minGrade <= jobGrade then
                    options[vehicle.name] = {
                        description = 'Required grade '..vehicle.minGrade..'',
                        event = 'Palms_faction:vehicle:spawn',
                        args = { model = vehicle.model }
                    }
                end
            end
            setupContextMenu('faction_menu', 'Spawn Vehicle', options)
        end
    end)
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

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        local ped = PlayerPedId()
                if IsPedArmed(ped, 6) then
            DisableControlAction(1, 140, true)
                DisableControlAction(1, 141, true)
                DisableControlAction(1, 142, true)
        end
    end
end)