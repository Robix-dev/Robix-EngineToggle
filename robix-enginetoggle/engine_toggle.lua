ESX = nil

Citizen.CreateThread(function()
    while ESX == nil do
        ESX = exports['es_extended']:getSharedObject()
        Citizen.Wait(10)
    end
end)

local engineOn = true

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        local ped = PlayerPedId()

        if IsPedInAnyVehicle(ped, false) then
            local veh = GetVehiclePedIsIn(ped, false)
            if GetPedInVehicleSeat(veh, -1) == ped then -- Only driver
                if IsControlJustReleased(0, 47) then -- G key
                    engineOn = not engineOn
                    SetVehicleEngineOn(veh, engineOn, false, true)
                    SetVehicleUndriveable(veh, not engineOn)

                    -- Notification (works for all ESX versions)
                    if engineOn then
                        if ESX.ShowNotification then
                            ESX.ShowNotification("Engine ~g~started")
                        else
                            exports['es_extended']:ShowNotification("Engine ~g~started")
                        end
                    else
                        if ESX.ShowNotification then
                            ESX.ShowNotification("Engine ~r~stopped")
                        else
                            exports['es_extended']:ShowNotification("Engine ~r~stopped")
                        end
                    end
                end
            end
        else
            engineOn = false
        end
    end
end)
