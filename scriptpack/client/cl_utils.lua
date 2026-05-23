-- Window tint index names (GTA V tint IDs start at 0, loop in ftint starts at 1)
GetWindowName = {
    [1] = 'None',
    [2] = 'Pure Black',
    [3] = 'Dark Smoke',
    [4] = 'Light Smoke',
    [5] = 'Stock',
    [6] = 'Limo',
    [7] = 'Green',
}

function isFactionJob()
    local job = ESX.PlayerData.job and ESX.PlayerData.job.name
    if not job then return false end
    for _, factionJob in ipairs(Config.FactionJobs) do
        if job == factionJob then return true end
    end
    return false
end

function handleVehicleFeature(feature, callback)
    if not isFactionJob() then
        return lib.notify({ type = 'error', description = 'You are not authorized to use this.' })
    end
    local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
    if vehicle == 0 then
        return lib.notify({ type = 'error', description = 'You must be in a vehicle.' })
    end
    callback(vehicle)
end

function setupContextMenu(id, title, options)
    local entries = {}
    for name, data in pairs(options) do
        entries[#entries + 1] = {
            title       = name,
            description = data.description,
            event       = data.event,
            args        = data.args,
        }
    end
    if #entries == 0 then
        return lib.notify({ type = 'error', description = 'No options available.' })
    end
    lib.registerContext({ id = id, title = title, options = entries })
    lib.showContext(id)
end
