local parkedCoords = {}

local function findVehFromPlateAndLocate(plate)
	local garageCoords = parkedCoords[plate]
	if garageCoords then
		SetNewWaypoint(garageCoords.x, garageCoords.y)
		return true
	end

	local gameVehicles = GetGamePool('CVehicle')
	for i = 1, #gameVehicles do
		local vehicle = gameVehicles[i]
		if DoesEntityExist(vehicle) then
			if qbx.getVehiclePlate(vehicle) == plate then
				local vehCoords = GetEntityCoords(vehicle)
				SetNewWaypoint(vehCoords.x, vehCoords.y)
				return true
			end
		end
	end
end

RegisterNUICallback("npwd:qbx_garage:getVehicles", function(_, cb)
	local vehicles = lib.callback.await('npwd_qbx_garages:server:getPlayerVehicles', false)
	table.wipe(parkedCoords)
	for _, v in pairs(vehicles) do
		if v.state == 'garaged' then
			parkedCoords[v.plate] = v.garageCoords
		end

		local type = GetVehicleClassFromName(v.model)
		if type == 15 or type == 16 then
			v.type = "aircraft"
		elseif type == 14 then
			v.type = "boat"
		elseif type == 13 or type == 8 then
			v.type = "bike"
		else
			v.type = "car"
		end
	end

	cb({ status = "ok", data = vehicles })
end)

RegisterNUICallback("npwd:qbx_garage:requestWaypoint", function(data, cb)
	local found = findVehFromPlateAndLocate(data.plate)
	exports.qbx_core:Notify(locale(found and 'notification.marked' or 'notification.cannot_locate'), found and 'success' or 'error', 5000)
	cb({})
end)
