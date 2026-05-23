local ambulance = exports['wasabi_ambulance']

local dict = "anim@amb@nightclub@peds@"
local anim = "rcmme_amanda1_stand_loop_cop"

lib.addKeybind({
    name = 'crossingarms',
    description = 'Press to cross arms',
    defaultKey = 'Y',
    onPressed = function(self)
        if ambulance:isPlayerDead() then return end
        
        local loaded = lib.requestAnimDict(dict)
        local crossing_arms = IsEntityPlayingAnim(cache.ped, dict, anim, 3)
        
        crossing_arms = not crossing_arms

        if crossing_arms then
            TaskPlayAnim(cache.ped, dict, anim, 8.0, 8.0, -1, 48, 0, false, false, false)
        else
            ClearPedTasks(cache.ped)
        end
    end
})