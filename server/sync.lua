--- Server helpers for reading replicated radar state bags
function GetPlayerRadarState(source)
    local ply = source and Player(source)
    if not ply then return nil end

    return {
        power = ply.state.seekerRadarPower == true,
        frontXmit = ply.state.seekerRadarFrontXmit == true,
        rearXmit = ply.state.seekerRadarRearXmit == true,
    }
end

--- Who has the lock keys in a car: the radar or the inventory's hotbar. Kept on the car itself.
RegisterNetEvent('seeker_dual:setKeys', function(netId, onHotbar)
    local ped = GetPlayerPed(source)
    local veh = type(netId) == 'number' and NetworkGetEntityFromNetworkId(netId) or 0
    if veh == 0 or not DoesEntityExist(veh) then return end
    if GetPedInVehicleSeat(veh, -1) ~= ped and GetPedInVehicleSeat(veh, 0) ~= ped then return end
    Entity(veh).state:set('seekerKeys', onHotbar == true and 'hotbar' or 'radar', true)
end)
