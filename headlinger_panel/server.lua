-- Server side authorization check
local function hasTableEntry(tbl, value)
    if type(tbl) ~= 'table' then return false end
    for _, v in ipairs(tbl) do
        if v == value then return true end
    end
    return false
end

function IsAuthorized(src)
    local ids = GetPlayerIdentifiers(src)
    for _, id in ipairs(ids) do
        if hasTableEntry(Config.Authorized.owners, id) then return true end
        if hasTableEntry(Config.Authorized.developers, id) then return true end
    end
    return false
end

RegisterNetEvent('headlinger:checkAuth', function()
    local src = source
    TriggerClientEvent('headlinger:authResult', src, IsAuthorized(src))
end)

-- Applies tuning sent by the client, only after re-checking authorization on the server
RegisterNetEvent('headlinger:applyTuning', function(data)
    local src = source
    if not IsAuthorized(src) then
        TriggerClientEvent('chat:addMessage', src, { args = { '^1HEADLINGER', 'Nincs jogod ehhez a panelhez!' } })
        return
    end

    local ped = GetPlayerPed(src)
    if ped == 0 then return end
    local veh = GetVehiclePedIsIn(ped, false)
    if veh == 0 then return end

    -- Engine / turbo
    if data.engine ~= nil then
        SetVehicleEnginePowerMultiplier(veh, tonumber(data.engine) or 1.0)
        SetVehicleEngineTorqueMultiplierThisFrame(veh, tonumber(data.engine) or 1.0)
    end

    -- Wheel type (gumi típus)
    if data.wheelType ~= nil then
        SetVehicleWheelType(veh, tonumber(data.wheelType) or 0)
    end

    -- Wheel size (kerék méret)
    if data.wheelSize ~= nil then
        SetVehicleWheelSize(veh, tonumber(data.wheelSize) or 1.0)
        SetVehicleWheelWidth(veh, tonumber(data.wheelWidth) or tonumber(data.wheelSize) or 1.0)
    end

    -- Colors
    if data.primaryColor ~= nil then
        SetVehicleCustomPrimaryColour(veh, tonumber(data.primaryColor) or 0)
    end
    if data.secondaryColor ~= nil then
        SetVehicleCustomSecondaryColour(veh, tonumber(data.secondaryColor) or 0)
    end

    -- Suspension, brakes, transmission levels (0-4 like LSC)
    if data.suspension ~= nil then SetVehicleModKit(veh, 0) SetVehicleMod(veh, 15, tonumber(data.suspension) or 0, false) end
    if data.brakes ~= nil then SetVehicleModKit(veh, 0) SetVehicleMod(veh, 12, tonumber(data.brakes) or 0, false) end
    if data.transmission ~= nil then SetVehicleModKit(veh, 0) SetVehicleMod(veh, 13, tonumber(data.transmission) or 0, false) end
end)

print('^2[headlinger_panel]^7 loaded. Authorized lists are in config.lua')
