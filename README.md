# Vehicle Maintenance System

## Overview

Vehicle Maintenance System is a comprehensive system for managing vehicle maintenance in MTA:SA. The system tracks engine runtime and displays a Check Engine warning when maintenance is needed, with speed limiting and automatic repair when reaching the service station.

## Main Features

### 1. Engine Runtime Tracking
- The system tracks the runtime of each vehicle's engine
- When the runtime reaches the specified limit, a Check Engine warning appears

### 2. Speed Limiting
- When Check Engine appears, the vehicle's maximum speed is limited
- Default speed: 30 km/h
- Speed can be adjusted from the config file

### 3. Smoke Effect (Optional)
- Can enable smoke effect that appears from behind the vehicle
- Smoke appears when Check Engine is active
- Can be enabled/disabled from config file

### 4. Service Station
- Service station at a specified location (1940, -1767, 14)
- Visible marker in-game
- Blip on map
- Automatic repair when reaching the station

### 5. User Interface
- Check Engine warning display on screen
- Speed limit display
- Distance to service station display
- Repair status messages

## Files Structure

### 1. `meta.xml`
- Resource definition file
- Contains resource information and required files

### 2. `config.lua` (Shared)
- Configuration file
- Contains all configurable settings:
  - `EngineRunTime`: Check Engine appearance time (in milliseconds)
  - `MaxSpeed`: Maximum speed when Check Engine is on (km/h)
  - `EnableSmoke`: Enable/disable smoke effect
  - `ServiceStation`: Service station location
  - `RepairTime`: Repair time (in milliseconds)

### 3. `server.lua` (Server Side)
- Server-side code
- Includes:
  - Engine runtime tracking
  - Speed limiting
  - Smoke effect
  - Repair system
  - Event management

### 4. `client.lua` (Client Side)
- Client-side code
- Includes:
  - User interface (UI)
  - Service station marker
  - Map blip
  - Messages and notifications

## How It Works

### 1. Runtime Tracking
```lua
-- When engine starts, time is recorded
vehicleRunTime[vehicle] = getTickCount()

-- Elapsed time is calculated
local elapsed = getTickCount() - vehicleRunTime[vehicle]

-- When limit is reached, Check Engine appears
if elapsed >= VehicleMaintenanceConfig.EngineRunTime then
    setVehicleCheckEngine(vehicle, true)
end
```

### 2. Speed Limiting
```lua
-- Current speed is calculated
local speed = math.sqrt(speedX^2 + speedY^2 + speedZ^2)

-- If speed exceeds the limit
if speed > maxSpeedMS then
    -- Speed is reduced
    local factor = maxSpeedMS / speed
    setElementVelocity(vehicle, speedX * factor, speedY * factor, speedZ * factor)
end
```

### 3. Smoke Effect
```lua
-- Smoke explosion is created behind the vehicle
local smokeX = vx - math.sin(rad) * 2
local smokeY = vy - math.cos(rad) * 2
createExplosion(smokeX, smokeY, smokeZ, 13, false, 0.1, 0)
```

### 4. Repair System
```lua
-- When reaching service station
if distance <= station.radius then
    -- Vehicle is frozen
    setElementFrozen(vehicle, true)
    
    -- After repair time
    -- Vehicle is repaired
    fixVehicle(vehicle)
    -- Check Engine is reset
    setVehicleCheckEngine(vehicle, false)
end
```

## Configuration

### Time Settings
```lua
CheckInterval = 1000, -- Check interval (milliseconds)
EngineRunTime = 900000, -- Check Engine appearance time (15 minutes)
RepairTime = 3000, -- Repair time (3 seconds)
```

### Speed Settings
```lua
MaxSpeed = 30, -- Maximum speed when Check Engine is on (km/h)
```

### Smoke Settings
```lua
EnableSmoke = false, -- Enable/disable smoke effect
SmokeInterval = 500, -- Smoke appearance interval (milliseconds)
```

### Service Station Settings
```lua
ServiceStation = {
    x = 1940,
    y = -1767,
    z = 14,
    radius = 5, -- Activation radius (meters)
}
```

## Usage

### 1. Installation
- Place the `vehicle-speed-limit` folder in the `resources` directory
- Add `vehicle-speed-limit` to `mtaserver.conf`

### 2. Starting the System
```
start vehicle-speed-limit
```

### 3. Using the System
1. Enter a vehicle
2. Start the engine
3. Wait for the specified time (15 minutes by default)
4. Check Engine warning will appear
5. Speed will be limited to 30 km/h
6. Go to service station (1940, -1767, 14)
7. Vehicle will be automatically repaired

## Technical Details

### Events Used
- `onResourceStart`: When resource starts
- `onVehicleRespawn`: When vehicle respawns
- `onElementDestroy`: When element is destroyed
- `onClientRender`: When rendering on screen
- `onClientResourceStart`: When resource starts on client

### Functions Used
- `getVehicleEngineState`: Get engine state
- `getVehicleController`: Get vehicle driver
- `getElementVelocity`: Get velocity
- `setElementVelocity`: Set velocity
- `createExplosion`: Create explosion (smoke)
- `setElementFrozen`: Freeze element
- `fixVehicle`: Repair vehicle
- `dxDrawText`: Draw text
- `dxDrawRectangle`: Draw rectangle

### Local Variables
- `vehicleRunTime`: Track runtime of each vehicle
- `vehicleCheckEngine`: Track Check Engine state of each vehicle
- `repairingVehicles`: Track vehicles being repaired

## Customization

### Change Check Engine Time
```lua
-- In config.lua
EngineRunTime = 900000, -- 15 minutes (900000 milliseconds)
-- Or
EngineRunTime = 300000, -- 5 minutes (300000 milliseconds)
```

### Change Maximum Speed
```lua
-- In config.lua
MaxSpeed = 30, -- 30 km/h
-- Or
MaxSpeed = 50, -- 50 km/h
```

### Change Service Station Location
```lua
-- In config.lua
ServiceStation = {
    x = 1940,
    y = -1767,
    z = 14,
    radius = 5,
}
```

### Enable Smoke Effect
```lua
-- In config.lua
EnableSmoke = true, -- Enable smoke effect
```

## Common Issues

### 1. Check Engine Not Appearing
- Make sure engine is running
- Make sure the specified time has passed
- Check the config file

### 2. Speed Not Being Limited
- Make sure Check Engine is active
- Check `MaxSpeed` value in config file

### 3. Repair Not Working
- Make sure you are at the service station
- Check service station location in config file
- Make sure `radius` is large enough

## Support

For help or inquiries, please refer to the files or contact the developer.

## Version

Current Version: 1.0

## Author

En-Hussain

## License

This system is free to use and modify.

