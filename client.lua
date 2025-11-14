local checkEngineVehicles = {}
local serviceStationMarker = nil
local repairInProgress = false
local smokeParticles = {}

addEventHandler("onClientResourceStart", resourceRoot, function()
    local station = VehicleMaintenanceConfig.ServiceStation
    serviceStationMarker = createMarker(station.x, station.y, station.z - 1, "cylinder", 5, 0, 255, 0, 150)
    if serviceStationMarker then
        setElementData(serviceStationMarker, "serviceStation", true)
    end
end)

addEvent("onVehicleCheckEngine", true)
addEventHandler("onVehicleCheckEngine", root, function(vehicle, enabled)
    if isElement(vehicle) then
        checkEngineVehicles[vehicle] = enabled
    end
end)

addEvent("onVehicleCheckEngineWarning", true)
addEventHandler("onVehicleCheckEngineWarning", localPlayer, function(vehicle)
    outputChatBox("📍 محطة الصيانة: 1940, -1767, 14", 255, 165, 0)
end)

addEvent("onVehicleRepairStart", true)
addEventHandler("onVehicleRepairStart", localPlayer, function(vehicle)
    repairInProgress = true
end)

addEvent("onVehicleRepairComplete", true)
addEventHandler("onVehicleRepairComplete", localPlayer, function(vehicle)
    repairInProgress = false
end)

addEventHandler("onClientRender", root, function()
    local vehicle = getPedOccupiedVehicle(localPlayer)
    
    if vehicle and isElement(vehicle) then
        local checkEngine = getElementData(vehicle, "checkEngine") or false
        
        if checkEngine then
            local screenWidth, screenHeight = guiGetScreenSize()
            
            dxDrawRectangle(screenWidth / 2 - 150, screenHeight - 150, 300, 80, tocolor(0, 0, 0, 200))
            dxDrawText("⚠️ CHECK ENGINE", screenWidth / 2 - 150, screenHeight - 150, screenWidth / 2 + 150, screenHeight - 130, 
                tocolor(255, 0, 0, 255), 1.5, "default-bold", "center", "center", false, false, false, true)
            dxDrawText("السرعة محدودة: " .. VehicleMaintenanceConfig.MaxSpeed .. " km/h", screenWidth / 2 - 150, screenHeight - 130, 
                screenWidth / 2 + 150, screenHeight - 110, tocolor(255, 255, 0, 255), 1.2, "default-bold", "center", "center", false, false, false, true)
            dxDrawText("اذهب لمحطة الصيانة!", screenWidth / 2 - 150, screenHeight - 110, screenWidth / 2 + 150, screenHeight - 90, 
                tocolor(255, 255, 255, 255), 1.0, "default", "center", "center", false, false, false, true)
            
            local station = VehicleMaintenanceConfig.ServiceStation
            local vx, vy, vz = getElementPosition(vehicle)
            local distance = getDistanceBetweenPoints3D(vx, vy, vz, station.x, station.y, station.z)
            
            if distance > station.radius then
                dxDrawText("المسافة للمحطة: " .. math.floor(distance) .. " متر", screenWidth / 2 - 150, screenHeight - 90, 
                    screenWidth / 2 + 150, screenHeight - 70, tocolor(255, 255, 0, 255), 1.0, "default", "center", "center", false, false, false, true)
            else
                dxDrawText("أنت في المحطة! جاري الإصلاح...", screenWidth / 2 - 150, screenHeight - 90, 
                    screenWidth / 2 + 150, screenHeight - 70, tocolor(0, 255, 0, 255), 1.0, "default-bold", "center", "center", false, false, false, true)
            end
        end
        
        if repairInProgress then
            local screenWidth, screenHeight = guiGetScreenSize()
            dxDrawRectangle(screenWidth / 2 - 100, screenHeight / 2 - 20, 200, 40, tocolor(0, 0, 0, 200))
            dxDrawText("🔧 جاري الإصلاح...", screenWidth / 2 - 100, screenHeight / 2 - 20, screenWidth / 2 + 100, screenHeight / 2 + 20, 
                tocolor(0, 255, 0, 255), 1.2, "default-bold", "center", "center", false, false, false, true)
        end
    end
end)

addEventHandler("onClientResourceStart", resourceRoot, function()
    local station = VehicleMaintenanceConfig.ServiceStation
    local blip = createBlip(station.x, station.y, station.z, 27, 2, 0, 255, 0, 255, 0, 99999.0)
    if blip then
        setElementData(blip, "serviceStationBlip", true)
    end
end)
