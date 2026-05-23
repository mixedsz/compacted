-- Returns the calling player's job name and grade level
ESX.RegisterServerCallback('esx_chatforadmin:getJob', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        cb(xPlayer.job.name, xPlayer.job.grade)
    else
        cb(nil, 0)
    end
end)

-- Returns the calling player's ACE/ESX group (admin, senior, lead, etc.)
ESX.RegisterServerCallback('city_faction:getgroup', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        cb(xPlayer.getGroup())
    else
        cb(nil)
    end
end)

-- Triggered after client-side vehicle modifications to keep network state clean
RegisterNetEvent('esx:fix', function()
    -- Intentional no-op: vehicle modifications (extras, tints, livery) are
    -- applied client-side; this event exists for network sync signalling only.
end)
