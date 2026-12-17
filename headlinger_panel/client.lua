local authorized = false
local panelOpen = false
local currentVehicle = 0

local function setNuiFocus(state)
    SetNuiFocus(state, state)
end

RegisterNetEvent('headlinger:authResult', function(result)
    authorized = result == true
end)

AddEventHandler('onClientResourceStart', function(res)
    if res ~= GetCurrentResourceName() then return end
    TriggerServerEvent('headlinger:checkAuth')
end)

-- Register command
CreateThread(function()
    RegisterCommand(Config.Command, function()
        local ped = PlayerPedId()
        local veh = GetVehiclePedIsIn(ped, false)
        if veh == 0 then
            TriggerEvent('chat:addMessage', { args = { '^1HEADLINGER', 'Ülj be egy kocsiba először!' } })
            return
        end
        if not Config.AllowPassengers and GetPedInVehicleSeat(veh, -1) ~= ped then
            TriggerEvent('chat:addMessage', { args = { '^1HEADLINGER', 'Csak a sofőr nyithatja meg a panelt!' } })
            return
        end
        if not authorized then
            TriggerEvent('chat:addMessage', { args = { '^1HEADLINGER', 'Nincs jogosultságod a panelhez! (owner/developer)' } })
            return
        end
        currentVehicle = veh
        panelOpen = true
        setNuiFocus(true)
        SendNUIMessage({
            action = 'open',
            plate = GetVehicleNumberPlateText(veh),
            modelName = GetDisplayNameFromVehicleModel(GetEntityModel(veh))
        })
    end, false)
end)

-- Close panel
RegisterNUICallback('close', function(_, cb)
    panelOpen = false
    setNuiFocus(false)
    cb('ok')
end)

-- Apply tuning from the UI
RegisterNUICallback('apply', function(data, cb)
    if not panelOpen or currentVehicle == 0 then cb('error') return end
    TriggerServerEvent('headlinger:applyTuning', data)
    cb('ok')
end)

-- ESC closes via keymap too
RegisterKeyMapping(Config.Command, 'Headlinger panel megnyitása', 'keyboard', 'F7')

CreateThread(function()
    while true do
        if panelOpen then
            DisableControlAction(0, 1, true) -- look left/right
            DisableControlAction(0, 2, true) -- look up/down
            if IsControlJustReleased(0, 200) then -- ESC
                panelOpen = false
                setNuiFocus(false)
                SendNUIMessage({ action = 'close' })
            end
            Wait(0)
        else
            Wait(500)
        end
    end
end)
