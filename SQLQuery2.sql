USE PerformanceGarageDB;
GO

/* 1. Add missing columns & rename Compatible_Engine if still underscored */
IF COL_LENGTH('dbo.CAR_PART', 'IsCustom') IS NULL
    ALTER TABLE dbo.CAR_PART ADD IsCustom BIT NOT NULL CONSTRAINT DF_CarPart_IsCustom DEFAULT 0, CustomSpec NVARCHAR(500) NULL;

IF COL_LENGTH('dbo.ENGINE_PART', 'Compatible_Engine') IS NOT NULL
    EXEC sp_rename 'dbo.ENGINE_PART.Compatible_Engine', 'CompatibleEngine', 'COLUMN';
GO

/* 2. Insert the 30 new parts into CAR_PART */
DECLARE @SupApex  INT = (SELECT TOP 1 SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'Apex Motorsport Supply');
DECLARE @SupVolt  INT = (SELECT TOP 1 SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'VoltDrive EV Systems');
DECLARE @SupStrut INT = (SELECT TOP 1 SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'StrutForge Dynamics');
DECLARE @SupTurbo INT = (SELECT TOP 1 SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'TurboCore Performance');
DECLARE @SupAero  INT = (SELECT TOP 1 SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'AeroCarbon Composites');

/* 10 Engine Parts */
INSERT INTO CAR_PART (SupplierID, PartName, PartNumber, Brand, PartType, Description, StockQuantity, ReorderLevel, UnitCost, CustomSpec, IsCustom)
VALUES
(@SupTurbo, 'Hybrid Ball-Bearing Turbocharger', 'TRB-HYB-B58-01', 'PureTurbos', 'Engine', 'Upgraded billet compressor wheel turbo.', 6, 2, 68000.00, 0, NULL),
(@SupApex,  '3.5-Inch Catless Downpipe',        'APX-DP-S58-02',  'Akrapovic',  'Engine', 'Stainless steel high-flow turbo downpipe.', 14, 4, 19500.00, 0, NULL),
(@SupTurbo, 'Forged Piston & Rod Kit',          'TRB-FRG-EA8-03', 'JE Pistons', 'Engine', 'High-boost forged internal engine kit.', 4, 2, 54000.00, 1, 'Custom 9.5:1 compression ratio'),
(@SupApex,  'High-Pressure Fuel Pump Upgrade',  'APX-HPFP-B58-04','Dorch',      'Engine', 'Stage 2 HPFP supporting E85 ethanol blends.', 9, 3, 27500.00, 0, NULL),
(@SupTurbo, 'Twin-Scroll Tubular Manifold',     'TRB-MAN-VR38-05','AMS',        'Engine', 'Equal-length inconel exhaust manifold.', 5, 2, 49000.00, 1, 'Ceramic thermal barrier coated'),
(@SupApex,  'Billet Aluminum Intake Plenum',    'APX-PLN-S55-06', 'CSF',        'Engine', 'Integrated air-to-water charge cooler plenum.', 7, 2, 36000.00, 0, NULL),
(@SupTurbo, 'Dual-Core Auxiliary Oil Cooler',   'TRB-OIL-992-07', 'Mishimoto',  'Engine', 'Thermostatic track oil cooling radiator.', 11, 3, 15500.00, 0, NULL),
(@SupApex,  'Titanium Valved Cat-Back Exhaust', 'APX-EXH-G82-08', 'Fi Exhaust', 'Engine', 'Lightweight titanium exhaust with valves.', 5, 2, 62000.00, 0, NULL),
(@SupTurbo, 'Port Injection Rail & Controller', 'TRB-PI-MQB-09',  'Precision',  'Engine', 'Auxiliary port fueling kit for high boost.', 8, 3, 23000.00, 0, NULL),
(@SupApex,  'Cold-Air Ram Induction Scoop',     'APX-RAM-FL5-10', 'GruppeM',    'Engine', 'Kevlar-carbon sealed airbox system.', 10, 3, 25000.00, 0, NULL);

/* 10 Suspension & Body Parts */
INSERT INTO CAR_PART (SupplierID, PartName, PartNumber, Brand, PartType, Description, StockQuantity, ReorderLevel, UnitCost, IsCustom, CustomSpec)
VALUES
(@SupStrut, '3-Way Motorsport Coilover Set',    'STR-3WAY-G82-01','Ohlins',     'SuspensionBody', 'External reservoir track coilover kit.', 4, 2, 74000.00, 0, NULL),
(@SupAero,  'Dry-Carbon GT Rear Wing',          'AER-WNG-992-02', 'APR',        'SuspensionBody', 'Adjustable swan-neck carbon fiber wing.', 6, 2, 39000.00, 1, 'Custom 1650mm span with endplates'),
(@SupStrut, 'Front & Rear Adjustable Sway Bars','STR-ARB-RS3-03', 'Eibach',     'SuspensionBody', 'Tubular chromoly anti-roll bar pair.', 12, 4, 14000.00, 0, NULL),
(@SupAero,  'Carbon Fiber Vented Hood',         'AER-HOD-SUP-04', 'Seibon',     'SuspensionBody', 'Autoclave carbon hood with heat extractors.', 5, 2, 33000.00, 0, NULL),
(@SupStrut, 'Billet Aluminum Camber Plates',    'STR-CMB-F87-05', 'Millway',    'SuspensionBody', 'Uniball street/track front camber mounts.', 15, 5, 11500.00, 0, NULL),
(@SupStrut, '6-Piston Monoblock Big Brake Kit', 'STR-BBK-M34-06', 'Brembo',     'SuspensionBody', '380mm slotted floating rotors & calipers.', 4, 2, 69000.00, 0, NULL),
(@SupAero,  'Carbon Front Splitter & Canards',  'AER-SPL-M2-07',  'Vorsteiner', 'SuspensionBody', 'High-downforce front aerodynamic lip.', 8, 3, 22500.00, 0, NULL),
(@SupStrut, 'Spherical Rear Control Arm Kit',   'STR-ARM-718-08', 'Tarett',     'SuspensionBody', 'Adjustable toe and camber rear links.', 9, 3, 18500.00, 0, NULL),
(@SupAero,  'Carbon Ceramic Rear Diffuser',     'AER-DIF-RS6-09', 'Eventuri',   'SuspensionBody', 'Underbody venturi aerodynamic diffuser.', 6, 2, 29000.00, 0, NULL),
(@SupStrut, 'Titanium Strut Tower Brace',       'STR-STB-FL5-10', 'Spoon',      'SuspensionBody', 'Front shock tower rigidity cross-brace.', 13, 4, 12000.00, 0, NULL);

/* 10 Electric / Hybrid Parts */
INSERT INTO CAR_PART (SupplierID, PartName, PartNumber, Brand, PartType, Description, StockQuantity, ReorderLevel, UnitCost, IsCustom, CustomSpec)
VALUES
(@SupVolt,  'Silicon-Carbide Pulse Inverter',   'VLT-SIC-900-01', 'VoltDrive',  'ElectricHybrid', 'High-efficiency SiC traction inverter.', 5, 2, 52000.00, 0, NULL),
(@SupVolt,  'Lithium-Titanate Buffer Pack',     'VLT-LTO-400-02', 'VoltDrive',  'ElectricHybrid', 'Rapid-discharge hybrid kinetic buffer.', 6, 2, 44000.00, 1, 'Custom 48V/400V busbar interface'),
(@SupVolt,  'Chiller-Linked Battery Plate',     'VLT-CHL-800-03', 'VoltDrive',  'ElectricHybrid', 'Sub-zero glycol battery cooling plate.', 9, 3, 19000.00, 0, NULL),
(@SupVolt,  'High-Output Rear Axial Flux Motor','VLT-MTR-AXL-04', 'YASA-Spec',  'ElectricHybrid', 'Compact high-torque electric drive unit.', 3, 1, 88000.00, 1, 'Custom spline adapter for hybrid AWD'),
(@SupVolt,  '800V Solid-State Contactor Box',   'VLT-CNT-800-05', 'VoltDrive',  'ElectricHybrid', 'High-current HV junction and fuse box.', 11, 3, 16500.00, 0, NULL),
(@SupVolt,  'Regenerative Brake Bias Module',   'VLT-RGN-400-06', 'Bosch-EV',   'ElectricHybrid', 'Programmable regen torque vectoring ECU.', 8, 2, 28000.00, 0, NULL),
(@SupVolt,  '22kW Bi-Directional Onboard Charger','VLT-OBC-22K-07','VoltDrive',  'ElectricHybrid', 'Fast AC charging and V2L discharge unit.', 7, 2, 31000.00, 0, NULL),
(@SupVolt,  'HV Braided Shielded Harness Kit',  'VLT-HRN-800-08', 'Amphenol',   'ElectricHybrid', 'Orange IP69K high-voltage cabling set.', 15, 5, 11000.00, 0, NULL),
(@SupVolt,  'Hybrid P2 Motor-Generator Unit',   'VLT-MGU-P2-09',  'ZF-Hybrid',  'ElectricHybrid', 'Bellhousing-mounted electric assist motor.', 4, 2, 64000.00, 0, NULL),
(@SupVolt,  'Cell-Level BMS Telemetry Module',  'VLT-BMS-PRO-10', 'OrionBMS',   'ElectricHybrid', 'High-speed CAN-bus cell voltage monitor.', 10, 3, 17500.00, 0, NULL);
GO

/* 3. Populate the 3 Subtype Tables */
INSERT INTO ENGINE_PART (PartID, PartCategory, CompatibleEngine, HorsePowerBoostRating, FuelTypeCompatibility)
SELECT PartID,
       CASE PartNumber
           WHEN 'TRB-HYB-B58-01'  THEN 'Turbocharger'
           WHEN 'APX-DP-S58-02'   THEN 'Exhaust'
           WHEN 'TRB-FRG-EA8-03'  THEN 'Internals'
           WHEN 'APX-HPFP-B58-04' THEN 'Fuel System'
           WHEN 'TRB-MAN-VR38-05' THEN 'Manifold'
           WHEN 'APX-PLN-S55-06'  THEN 'Intake'
           WHEN 'TRB-OIL-992-07'  THEN 'Cooling'
           WHEN 'APX-EXH-G82-08'  THEN 'Exhaust'
           WHEN 'TRB-PI-MQB-09'   THEN 'Fuel System'
           ELSE 'Air Intake'
       END,
       CASE PartNumber
           WHEN 'TRB-HYB-B58-01'  THEN 'B58 / S58'
           WHEN 'APX-DP-S58-02'   THEN 'S58 / B58'
           WHEN 'TRB-FRG-EA8-03'  THEN 'EA888 Gen4'
           WHEN 'APX-HPFP-B58-04' THEN 'B58 / S58'
           WHEN 'TRB-MAN-VR38-05' THEN 'VR38DETT'
           WHEN 'APX-PLN-S55-06'  THEN 'S55 / N55'
           WHEN 'TRB-OIL-992-07'  THEN '9A2 Evo'
           WHEN 'APX-EXH-G82-08'  THEN 'S58'
           WHEN 'TRB-PI-MQB-09'   THEN 'EA888 / DNWA'
           ELSE 'K20C1'
       END,
       CASE PartNumber
           WHEN 'TRB-HYB-B58-01'  THEN 115.00
           WHEN 'APX-DP-S58-02'   THEN 28.00
           WHEN 'TRB-FRG-EA8-03'  THEN 85.00
           WHEN 'APX-HPFP-B58-04' THEN 45.00
           WHEN 'TRB-MAN-VR38-05' THEN 60.00
           WHEN 'APX-PLN-S55-06'  THEN 32.00
           WHEN 'TRB-OIL-992-07'  THEN 12.00
           WHEN 'APX-EXH-G82-08'  THEN 24.00
           WHEN 'TRB-PI-MQB-09'   THEN 55.00
           ELSE 18.50
       END,
       'Petrol'
FROM CAR_PART
WHERE PartType = 'Engine'
  AND PartID NOT IN (SELECT PartID FROM ENGINE_PART);

INSERT INTO SUSPENSION_BODY_PART (PartID, ComponentType, LoadRatingKg, WeightKg, MaterialType)
SELECT PartID,
       CASE PartNumber
           WHEN 'STR-3WAY-G82-01' THEN 'Coilovers'
           WHEN 'AER-WNG-992-02'  THEN 'Rear Wing'
           WHEN 'STR-ARB-RS3-03'  THEN 'Sway Bar'
           WHEN 'AER-HOD-SUP-04'  THEN 'Body Panel'
           WHEN 'STR-CMB-F87-05'  THEN 'Camber Mounts'
           WHEN 'STR-BBK-M34-06'  THEN 'Brake Kit'
           WHEN 'AER-SPL-M2-07'   THEN 'Front Splitter'
           WHEN 'STR-ARM-718-08'  THEN 'Control Arms'
           WHEN 'AER-DIF-RS6-09'  THEN 'Rear Diffuser'
           ELSE 'Strut Brace'
       END,
       1250.00,
       12.50,
       CASE WHEN PartNumber LIKE 'AER-%' THEN 'Autoclave Carbon Fiber' ELSE 'Billet 7075 Aluminum' END
FROM CAR_PART
WHERE PartType = 'SuspensionBody'
  AND PartID NOT IN (SELECT PartID FROM SUSPENSION_BODY_PART);

INSERT INTO ELECTRIC_HYBRID_PART (PartID, ComponentType, VoltageCapacity, BatteryKWh, RangeGainKm)
SELECT PartID,
       CASE PartNumber
           WHEN 'VLT-SIC-900-01'  THEN 'SiC Inverter'
           WHEN 'VLT-LTO-400-02'  THEN 'Buffer Battery'
           WHEN 'VLT-CHL-800-03'  THEN 'Thermal Plate'
           WHEN 'VLT-MTR-AXL-04'  THEN 'Axial Drive Motor'
           WHEN 'VLT-CNT-800-05'  THEN 'HV Contactor'
           WHEN 'VLT-RGN-400-06'  THEN 'Regen Controller'
           WHEN 'VLT-OBC-22K-07'  THEN 'Onboard Charger'
           WHEN 'VLT-HRN-800-08'  THEN 'HV Harness'
           WHEN 'VLT-MGU-P2-09'   THEN 'P2 Hybrid Motor'
           ELSE 'BMS Module'
       END,
       800.00,
       18.50,
       42.00
FROM CAR_PART
WHERE PartType = 'ElectricHybrid'
  AND PartID NOT IN (SELECT PartID FROM ELECTRIC_HYBRID_PART);
GO

/* 4. Final Row Count Verification */
SELECT t.name AS TableName, SUM(p.rows) AS TotalRows
FROM sys.tables t
JOIN sys.partitions p ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY t.name
ORDER BY TotalRows DESC, t.name ASC;
GO