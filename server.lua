local vehicleRunTime = {}
local vehicleCheckEngine = {}
local repairingVehicles = {}

addEventHandler("onResourceStart", resourceRoot, function()
    outputDebugString("[Vehicle Maintenance] System started")
    setTimer(checkVehicles, VehicleMaintenanceConfig.CheckInterval, 0)
    setTimer(checkServiceStation, 500, 0)
end)

function checkVehicles()
    local vehicles = getElementsByType("vehicle")
    
    for _, vehicle in ipairs(vehicles) do
        if isElement(vehicle) then
            local driver = getVehicleController(vehicle)
            local engineState = getVehicleEngineState(vehicle)
            
            if engineState then
                if not vehicleRunTime[vehicle] then
                    vehicleRunTime[vehicle] = getTickCount()
                end
                
                local elapsed = getTickCount() - vehicleRunTime[vehicle]
                
                if elapsed >= VehicleMaintenanceConfig.EngineRunTime then
                    if not vehicleCheckEngine[vehicle] then
                        setVehicleCheckEngine(vehicle, true)
                        if driver and isElement(driver) then
                            outputChatBox("⚠️ تحذير: محرك السيارة يحتاج صيانة! اذهب لمحطة الصيانة!", driver, 255, 165, 0)
                            triggerClientEvent(driver, "onVehicleCheckEngineWarning", driver, vehicle)
                        end
                    end
                end
            else
                vehicleRunTime[vehicle] = nil
            end
            
            if vehicleCheckEngine[vehicle] and VehicleMaintenanceConfig.MaxSpeed > 0 then
                local driver = getVehicleController(vehicle)
                if driver then
                    limitVehicleSpeed(vehicle)
                end
            end
        end
    end
end

function limitVehicleSpeed(vehicle)
    if not isElement(vehicle) then return end
    
    local speedX, speedY, speedZ = getElementVelocity(vehicle)
    local speed = math.sqrt(speedX^2 + speedY^2 + speedZ^2)
    
    if speed > 0 then
        local maxSpeedMS = VehicleMaintenanceConfig.MaxSpeed / 3.6
        
        if speed > maxSpeedMS then
            local factor = maxSpeedMS / speed
            setElementVelocity(vehicle, speedX * factor, speedY * factor, speedZ * factor)
        end
    end
end

addEventHandler("onResourceStart", resourceRoot, function()
    setTimer(function()
        if VehicleMaintenanceConfig.EnableSmoke then
            local vehicles = getElementsByType("vehicle")
            
            for _, vehicle in ipairs(vehicles) do
                if isElement(vehicle) and vehicleCheckEngine[vehicle] then
                    local driver = getVehicleController(vehicle)
                    local engineState = getVehicleEngineState(vehicle)
                    
                    if driver and engineState then
                        local vx, vy, vz = getElementPosition(vehicle)
                        local rx, ry, rz = getElementRotation(vehicle)
                        local rad = math.rad(rz)
                        
                        local smokeX = vx - math.sin(rad) * 2
                        local smokeY = vy - math.cos(rad) * 2
                        local smokeZ = vz - 0.5
                        
                        createExplosion(smokeX, smokeY, smokeZ, 13, false, 0.1, 0)
                    end
                end
            end
        end
    end, VehicleMaintenanceConfig.SmokeInterval, 0)
end)

function checkServiceStation()
    local vehicles = getElementsByType("vehicle")
    local station = VehicleMaintenanceConfig.ServiceStation
    
    for _, vehicle in ipairs(vehicles) do
        if isElement(vehicle) and vehicleCheckEngine[vehicle] and not repairingVehicles[vehicle] then
            local driver = getVehicleController(vehicle)
            
            if driver and isElement(driver) then
                local vx, vy, vz = getElementPosition(vehicle)
                local distance = getDistanceBetweenPoints3D(vx, vy, vz, station.x, station.y, station.z)
                
                if distance <= station.radius then
                    startRepair(vehicle, driver)
                end
            end
        end
    end
end

function startRepair(vehicle, driver)
    if not isElement(vehicle) or not isElement(driver) then return end
    
    repairingVehicles[vehicle] = true
    setElementFrozen(vehicle, true)
    
    outputChatBox("🔧 جاري إصلاح السيارة...", driver, 0, 255, 0)
    triggerClientEvent(driver, "onVehicleRepairStart", driver, vehicle)
    
    setTimer(function()
        if isElement(vehicle) and isElement(driver) then
            fixVehicle(vehicle)
            setVehicleCheckEngine(vehicle, false)
            vehicleRunTime[vehicle] = nil
            repairingVehicles[vehicle] = nil
            setElementFrozen(vehicle, false)
            
            outputChatBox("✅ تم إصلاح السيارة بنجاح!", driver, 0, 255, 0)
            triggerClientEvent(driver, "onVehicleRepairComplete", driver, vehicle)
        end
    end, VehicleMaintenanceConfig.RepairTime, 1)
end

function fixVehicle(vehicle)
    if not isElement(vehicle) then return end
    
    setVehicleDamageProof(vehicle, false)
    setElementHealth(vehicle, 1000)
    setVehicleEngineState(vehicle, true)
end

function setVehicleCheckEngine(vehicle, enabled)
    if not isElement(vehicle) then return end
    
    vehicleCheckEngine[vehicle] = enabled
    setElementData(vehicle, "checkEngine", enabled)
    triggerClientEvent("onVehicleCheckEngine", root, vehicle, enabled)
end

addEventHandler("onVehicleRespawn", root, function()
    vehicleRunTime[source] = nil
    vehicleCheckEngine[source] = nil
    repairingVehicles[source] = nil
    setElementData(source, "checkEngine", false)
end)

addEventHandler("onElementDestroy", root, function()
    if getElementType(source) == "vehicle" then
        vehicleRunTime[source] = nil
        vehicleCheckEngine[source] = nil
        repairingVehicles[source] = nil
    end
end)
