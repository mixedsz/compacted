local toggleAutowalk = false

RegisterCommand('seat', function(source, args, user)
    local number = tonumber(args[1])

    if not cache.vehicle then
        return lib.notify({ type = 'error', description = 'You must be in a vehicle.' })
    end

    local vehicle = GetVehiclePedIsIn(cache.ped, false)
    
    if number == 1 and IsVehicleSeatFree(vehicle, -1) then
        TaskWarpPedIntoVehicle(cache.ped, vehicle, -1)
    elseif number == 2 and IsVehicleSeatFree(vehicle, 0) then
        TaskWarpPedIntoVehicle(cache.ped, vehicle, 0)
    elseif number == 3 and IsVehicleSeatFree(vehicle, 1) then
        TaskWarpPedIntoVehicle(cache.ped, vehicle, 1)
    elseif number == 4 and IsVehicleSeatFree(vehicle, 2) then
        TaskWarpPedIntoVehicle(cache.ped, vehicle, 2)
    end
end)

RegisterCommand('removeblackscreen', function(source, args, rawCommand)
	DoScreenFadeOut(500)
	Wait(500)
	DoScreenFadeIn(500)
end)

AddEventHandler('showIdentification', function(first, last, birth, gender, coords)
	local playerPed = PlayerPedId()
	local playerCoords = GetEntityCoords(playerPed)
	print(playerCoords, coords)
	local dist = #(playerCoords - coords)

	if dist < 3 then
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(252, 245, 69, 1); width: fit-content; max-width: 100%; word-break: break-word;"> First Name: {0}</br>Last Name: {1}</br>DOB: {2}</br>Gender: {3} </div>',
			args = { first, last, birth, string.upper(gender) }
		})
	end
end)

AddEventHandler('city_faction:pdchat', function(title, message)
    ESX.TriggerServerCallback('city_faction:getgroup', function(plyGroup)
        if (plyGroup == 'admin' or plyGroup == 'senior' or plyGroup == 'lead' or plyGroup == 'developer' or plyGroup == 'management') or (ESX.PlayerData.job.name == 'police' or ESX.PlayerData.job.name == 'ambulance') then
            TriggerEvent('chat:addMessage', {
                template = '<div style="color: rgba(179, 177, 253, 1); width: fit-content; max-width: 100%; word-break: break-word;"> (( {0}: {1} )) </div>',
                args = { title, message }
            })
        end
    end)
end)

AddEventHandler('city:server:sendad', function(playerId, message, number)
  local source = PlayerId()
  local target = GetPlayerFromServerId(playerId)
  TriggerEvent('chat:addMessage', {
       template = '<div style="color: rgba(51, 170, 51, 1); width: fit-content; max-width: 100%; word-break: break-word;">* [Advertisement]: {0} [PH: {1}] </div>',
       args = { message, number }
    })
end)

RegisterNetEvent("city:server:flipcoin", function(playerId, title, side)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if targetPed == source or #(sourceCoords - targetCoords) < 20 then
			TriggerEvent("chat:addMessage", {
				template = '<div class="chat-message text-games">* {0} flipped a coin that seems to land on {1}</div></div></span>',
				args = { title, side },
			})
		end
	end
end)

RegisterNetEvent("city:server:rockPaperScissors", function(playerId, title, side)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if targetPed == source or #(sourceCoords - targetCoords) < 20 then
			TriggerEvent("chat:addMessage", {
				template = '<div class="chat-message text-games">* {0} shows {1}.</div></div></span>',
				args = { title, side },
			})
		end
	end
end)


  AddEventHandler('client:blindfold', function()
	if not open then
		open = true
		SendNUIMessage({
			action = "open"
		})
	elseif open then
		open = false
		SendNUIMessage({
			action = "close"
		})
	end
end)