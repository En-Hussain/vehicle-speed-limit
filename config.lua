-- إعدادات نظام صيانة السيارات

VehicleMaintenanceConfig = {
    -- فاصل التحقق
    CheckInterval = 1000,
    
    -- إعدادات Check Engine
    EngineRunTime = 900000,
    EnableCheckEngine = true,
    
    -- محطة الصيانة
    ServiceStation = {
        x = 1940,
        y = -1767,
        z = 14,
        radius = 5,
    },
    
    -- إعدادات الإصلاح
    AutoRepair = true,
    RepairTime = 3000,
    
    -- تحديد السرعة (عند تفعيل Check Engine)
    MaxSpeed = 30,
    
    -- إعدادات الدخان
    EnableSmoke = false,
    SmokeInterval = 500,
}
