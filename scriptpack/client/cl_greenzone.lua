ESX = exports["es_extended"]:getSharedObject()

local greenzones = {
    -- Core

    -- Clubs
    --{ pos = vec3(-163.3922, -303.2768, 39.7333), radius = 35.0}, --ClothingStore2
    --{ pos = vec3(-1530.9508, -416.9562, 35.5925), radius = 35.0}, --BeautyTrap
   -- { pos = vec3(-428.8495, 1112.1526, 327.6823), radius = 55.0}, --Admin Center1
   -- { pos = vec3(3056.5061, -4679.6714, 15.2599), radius = 35.0}, --Admin Center2
    --{ pos = vec3(-158.6729, -996.1114, 254.1314), radius = 35.0}, --Admin Center3
   -- { pos = vec3(461.1238, -654.3434, 27.7795), radius = 35.0}, --Spawn
    --{ pos = vec3(-41.1007, -1110.0356, 26.4430), radius = 35.0}, --PDM
    --{ pos = vec3(92.6725, -1402.7898, 29.1574), radius = 55.0}, -- clothing store
   -- { pos = vec3(169.5041, -969.4993, 29.6527), radius = 15.0}, -- legion
   -- { pos = vec3(60.4399, -407.9939, 39.2777), radius = 125.0}, -- hospital
   -- { pos = vec3(128.3408, -208.4279, 54.5628), radius = 35.0}, -- Suburban
   -- { pos = vec3(-1607.9191, -1056.3767, 13.0203), radius = 150.0}, -- Theme Park
   -- { pos = vec3(-1191.9408, -770.5117, 17.3235), radius = 35.0}, -- suburban2
    --{ pos = vec3(-1197.2000, -898.5497, 13.8862), radius = 85.0}, -- burgershot
   -- { pos = vec3(-207.7986, -1317.7865, 30.8904), radius = 35.0}, -- bennys
   -- { pos = vec3(-1086.7969, -1278.3665, 5.6374), radius = 85.0}, -- Tactical Baddies
   -- { pos = vec3(5193.0522, -5010.3872, 14.0356), radius = 35.0}, -- Cayo Perico
   -- { pos = vec3(-154.8007, -137.2702, 55.1842), radius = 35.0}, -- Skate World
   -- { pos = vec3(-252.6321, -2030.6090, 29.9460), radius = 35.0}, -- Paint ball
    
    


    
 
}

function onExit(self)
    NetworkSetFriendlyFireOption(true)
    SetLocalPlayerAsGhost(false)
    ESX.ShowNotification('You have left a greenzone/safezone.')
end

function onEnter(self)
    ESX.ShowNotification('You have entered a greenzone/safezone.')
end

function inside(self)
    NetworkSetFriendlyFireOption(false)
    SetCurrentPedWeapon(cache.ped, GetHashKey("WEAPON_UNARMED"), true)
    DisableControlAction(2, 37, true)
    DisablePlayerFiring(PlayerPedId(), true)
    DisableControlAction(0, 106, true)
    DisableControlAction(0, 140, true)
    if IsDisabledControlJustPressed(2, 37) then
        SetCurrentPedWeapon(PlayerPedId(), GetHashKey("WEAPON_UNARMED"), true)
    end
    if IsDisabledControlJustPressed(0, 106) then
        SetCurrentPedWeapon(PlayerPedId(), GetHashKey("WEAPON_UNARMED"), true)
    end
end


for _,v in pairs(greenzones) do 
    local sphere = lib.zones.sphere({
        coords = v.pos,
        radius = v.radius,
        debug = false,
        inside = inside,
        onEnter = onEnter,
        onExit = onExit
    })
   
end

--Remove All Peds
local density = 0.00 -- Anything between 0.0 and 1.0 is a valid density, anything lower/higher is pointless ped density
Citizen.CreateThread(function()
	while true do
	    Citizen.Wait(0)
	    SetVehicleDensityMultiplierThisFrame(density)
	    SetPedDensityMultiplierThisFrame(density)
	    SetRandomVehicleDensityMultiplierThisFrame(density)
	    SetParkedVehicleDensityMultiplierThisFrame(density)
	    SetScenarioPedDensityMultiplierThisFrame(density, density)
	end
end)
