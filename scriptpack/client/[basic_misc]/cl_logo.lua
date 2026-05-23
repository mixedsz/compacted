local display = true

RegisterCommand("logo", function(source, args, rawCommand)
    display = not display
    SendNUIMessage({
        action = "toggleDisplay",
        show = display
    })
end, false)

RegisterCommand('logo_remove', function()
    Citizen.CreateThread(function()
        local wasMenuActive = IsPauseMenuActive()

        while true do
            Wait(100) 
            local isMenuActive = IsPauseMenuActive()
            if isMenuActive and not wasMenuActive then
                SendNUIMessage({
                    action = "toggleDisplay",
                    show = false
                })
                wasMenuActive = true
            elseif not isMenuActive and wasMenuActive then
                SendNUIMessage({
                    action = "toggleDisplay",
                    show = display
                })
                break
            end
        end
    end)
end, false)

RegisterKeyMapping('logo_remove', 'logo_remove', 'keyboard', 'ESCAPE')