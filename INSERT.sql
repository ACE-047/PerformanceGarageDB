USE PerformanceGarageDB;
GO

/* 1. USER_ACCOUNT */
INSERT INTO USER_ACCOUNT (UserID, Username, PasswordHash, Email, FullName, Phone, Address, Role, IsActive, CreatedAt)
VALUES
(1,  'admin_omar',   'hash_9f8a7b6c5d4e3f2a1b0c', 'omar.admin@perfgarage.eg',   'Omar Hassan',       '+201001112201', '14 El-Tahrir St, Dokki, Giza',          'Admin',    1, '2025-09-01 09:00:00'),
(2,  'eng_salma',    'hash_2c4e6a8b0d1f3e5a7c9b', 'salma.eng@perfgarage.eg',    'Salma Mansour',     '+201001112202', '28 Narges Dist, New Cairo, Cairo',     'Engineer', 1, '2025-09-02 10:15:00'),
(3,  'eng_tarek',    'hash_7a1b3c5d7e9f0a2b4c6d', 'tarek.eng@perfgarage.eg',    'Tarek El-Sayed',    '+201001112203', '9 Maadi Corniche, Maadi, Cairo',       'Engineer', 1, '2025-09-02 10:30:00'),
(4,  'mech_karim',   'hash_5e4d3c2b1a0f9e8d7c6b', 'karim.mech@perfgarage.eg',   'Karim Abdelrahman', '+201001112204', '51 Ramses St, Heliopolis, Cairo',      'Mechanic', 1, '2025-09-03 08:45:00'),
(5,  'mech_youssef', 'hash_1a2s3d4f5g6h7j8k9l0z', 'youssef.mech@perfgarage.eg', 'Youssef Ibrahim',   '+201001112205', '19 Rehab City, New Cairo, Cairo',      'Mechanic', 1, '2025-09-03 11:00:00'),
(6,  'cust_nour',    'hash_q1w2e3r4t5y6u7i8o9p0', 'nour.khaled@gmail.com',      'Nour Khaled',       '+201001112206', '7 Sheikh Zayed Rd, 6th of October',    'Customer', 1, '2025-09-05 14:20:00'),
(7,  'cust_farida',  'hash_z9x8c7v6b5n4m3l2k1j0', 'farida.adel@gmail.com',      'Farida Adel',       '+201001112207', '33 Zamalek St, Zamalek, Cairo',        'Customer', 1, '2025-09-06 16:10:00'),
(8,  'cust_ziad',    'hash_m1n2b3v4c5x6z7l8k9j0', 'ziad.mahmoud@gmail.com',     'Ziad Mahmoud',      '+201001112208', '82 Fifth Settlement, New Cairo',       'Customer', 1, '2025-09-08 12:05:00'),
(9,  'cust_mona',    'hash_p0o9i8u7y6t5r4e3w2q1', 'mona.samir@gmail.com',       'Mona Samir',        '+201001112209', '22 Mohandessin Sq, Giza',              'Customer', 1, '2025-09-10 15:40:00'),
(10, 'cust_hany',    'hash_l0k9j8h7g6f5d4s3a2p1', 'hany.mostafa@gmail.com',     'Hany Mostafa',      '+201001112210', '40 Nasr City, Abbas El-Akkad, Cairo',  'Customer', 1, '2025-09-12 17:00:00');
GO

/* 2. STAFF_PROFILE */
INSERT INTO STAFF_PROFILE (UserID, Specialty, SkillLevel, HourlyRate, HireDate)
VALUES
(2, 'ECU Calibration & Forced Induction', 'Senior', 450.00, '2023-03-15'),
(3, 'Hybrid Powertrain & Telemetry',      'Lead',   520.00, '2022-07-01'),
(4, 'Engine Assembly & Drivetrain',       'Senior', 320.00, '2023-09-10'),
(5, 'Suspension, Brakes & Chassis',       'Mid',    260.00, '2024-02-01');
GO

/* 3. CUSTOMER_CAR */
INSERT INTO CUSTOMER_CAR (CarID, OwnerID, Brand, Model, Year, LicensePlate, VIN, FuelType, Color)
VALUES
(101, 6,  'BMW',        'M340i xDrive',   2022, 'EGY-9481', 'WBA5U7C09NFM10001', 'Petrol',   'Portimao Blue'),
(102, 7,  'Porsche',    '911 Carrera S',  2021, 'EGY-7720', 'WP0AB2A95MS20002', 'Petrol',   'GT Silver'),
(103, 8,  'Toyota',     'GR Supra',       2023, 'EGY-5519', 'WZ1DB0C04PW30003', 'Petrol',   'Renaissance Red'),
(104, 9,  'Hyundai',    'Ioniq 5 AWD',    2023, 'EGY-3044', 'KM8KRDAF5PU40004', 'Electric', 'Cyber Gray'),
(105, 10, 'Volkswagen', 'Golf R',         2021, 'EGY-8812', 'WVWKB7AU7MW50005', 'Petrol',   'Lapiz Blue');
GO

/* 4. UPGRADE_PROJECT */
INSERT INTO UPGRADE_PROJECT (
    ProjectID, CarID, ManagerID, Title, GoalDescription, RequestDate, StartDate,
    TargetCompletionDate, ActualCompletionDate, Status, TotalEstimate,
    FinalCheckResult, FinalCheckDate, FinalCheckNotes
)
VALUES
(201, 101, 1, 'Stage 2 B58 Street & Track Build',
 'Upgrade intake, intercooler, coilovers, and custom ECU calibration for track days.',
 '2025-09-15', '2025-09-20', '2025-11-15', '2025-11-12', 'Completed', 85000.00,
 'Passed', '2025-11-12', 'All telemetry and safety checks passed within target limits.'),

(202, 102, 1, '992 Chassis & Exhaust Performance Package',
 'Improve cornering balance with coilovers and high-flow exhaust tuning.',
 '2025-09-25', '2025-10-01', '2025-12-05', NULL, 'In Progress', 120000.00,
 NULL, NULL, NULL),

(203, 103, 1, 'GR Supra High-Output Boost Setup',
 'Boost upgrade, suspension reinforcement, and stage 2+ software map.',
 '2025-10-05', '2025-10-10', '2025-12-20', NULL, 'In Progress', 98000.00,
 NULL, NULL, NULL),

(204, 104, 1, 'Ioniq 5 Performance Inverter & Suspension',
 'Upgrade high-voltage inverter cooling/battery pack support and sport suspension.',
 '2025-10-12', '2025-10-18', '2025-12-15', NULL, 'Testing', 74000.00,
 NULL, NULL, NULL),

(205, 105, 1, 'Golf R Daily Fast-Road Refresh',
 'Coilover setup, sway bars, and conservative stage 1 tune.',
 '2025-10-20', NULL, '2025-12-28', NULL, 'Pending', 54000.00,
 NULL, NULL, NULL);
GO

/* 5. PROJECT_STAGE */
INSERT INTO PROJECT_STAGE (
    StageID, ProjectID, StageNumber, StageName, Description, EstimatedCost,
    QuoteStatus, QuoteDecisionDate, Status, StartDate, EndDate,
    AssignedMechanicID, AssignedEngineerID
)
VALUES
(301, 201, 1, 'Engine & Airflow Hardware', 'Install high-flow intake and performance intercooler.', 35000.00,
 'Approved', '2025-09-18', 'Completed', '2025-09-20', '2025-10-05', 4, 2),

(302, 201, 2, 'Suspension & Dyno Tune',    'Install coilover kit and perform ECU remap + dyno run.', 50000.00,
 'Approved', '2025-09-18', 'Completed', '2025-10-06', '2025-11-12', 5, 2),

(303, 202, 1, 'Suspension & Chassis Setup',  'Fit track coilovers and corner-weight alignment.',       65000.00,
 'Approved', '2025-09-29', 'Completed', '2025-10-01', '2025-10-25', 5, 3),

(304, 202, 2, 'Powertrain Calibration',      'Engine bay heat management and software tuning.',        55000.00,
 'Approved', '2025-09-29', 'In Progress', '2025-10-26', NULL, 4, 3),

(305, 203, 1, 'Engine & Boost Hardware',     'Install upgraded turbo manifold and cooling parts.',     58000.00,
 'Approved', '2025-10-08', 'In Progress', '2025-10-10', NULL, 4, 2),

(306, 203, 2, 'ECU Calibration & Testing',   'Custom boost map and speed/dyno validation.',          40000.00,
 'Pending',  NULL, 'Not Started', NULL, NULL, 4, 2),

(307, 204, 1, 'EV Power & Suspension Pack',  'Install EV range/battery pack module and damper kit.',  74000.00,
 'Approved', '2025-10-15', 'Completed', '2025-10-18', '2025-11-20', 5, 3),

(308, 205, 1, 'Suspension & Alignment',      'Install sport coilovers and complete alignment.',       54000.00,
 'Pending',  NULL, 'Not Started', NULL, NULL, 5, 2);
GO

/* 6. PART_SUPPLIER */
INSERT INTO PART_SUPPLIER (SupplierName, ContactPerson, Phone, Email, Address, LeadTimeDays)
VALUES
('Apex Motorsport Supply', 'Layla Nabil',  '+201112223301', 'sales@apexmotorsport.com', 'Industrial Zone B4, 10th of Ramadan', 7),
('VoltDrive EV Systems',   'Rami Kamel',   '+201112223302', 'orders@voltdrive-ev.com',  'Smart Village, Building 12, Giza',    10),
('StrutForge Dynamics',    'Dina Farouk',  '+201112223303', 'info@strutforge.com',      'Port Said Free Zone, Alexandria',     5);
GO

/* 7. CAR_PART */
DECLARE @SupApex  INT = (SELECT SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'Apex Motorsport Supply');
DECLARE @SupVolt  INT = (SELECT SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'VoltDrive EV Systems');
DECLARE @SupStrut INT = (SELECT SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'StrutForge Dynamics');

INSERT INTO CAR_PART (SupplierID, PartName, PartNumber, Brand, Parttype, Description, StockQuantity, ReorderLevel, UnitCost)
VALUES
(@SupApex,  'High-Flow Carbon Intake Kit',     'APX-INT-B58-01',  'Eventuri',  'Engine',            'Low-restriction carbon air intake system.',   12, 4, 14500.00),
(@SupApex,  'Stage 2 Charge Pipe & Intercooler', 'APX-IC-SUP-02',   'Wagner',    'Engine',            'High-density bar-and-plate intercooler kit.',  8, 3, 21000.00),
(@SupStrut, 'Clubsport 2-Way Coilover Kit',    'STR-COIL-992-01', 'KW',        'Suspension & Body', 'Adjustable damper coilover suspension set.',   6, 2, 42000.00),
(@SupStrut, 'Forged Front Anti-Roll Bar Kit',  'STR-ARB-GLF-04',  'H&R',       'Suspension & Body', 'Stiffened front sway bar with bushings.',      10, 3,  9500.00),
(@SupVolt,  '800V Performance Battery Module', 'VLT-BAT-EV-800',  'VoltDrive', 'Electric/Hybrid',   'High-discharge auxiliary performance pack.',    5, 2, 38000.00),
(@SupVolt,  'Dual-Inverter Thermal Boost Unit','VLT-INV-EV-202',  'VoltDrive', 'Electric/Hybrid',   'Liquid-cooled inverter power module.',          7, 2, 24500.00);
GO

/* 8. ENGINE_PART */
DECLARE @PartIntake INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'APX-INT-B58-01');
DECLARE @PartIC     INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'APX-IC-SUP-02');

INSERT INTO ENGINE_PART (PartID, PartCategory, Compatible_Engine, HorsePowerBoostRating, FuelTypeCompatibility)
VALUES
(@PartIntake, 'Air Intake',  'B58 / B48',   22.50, 'Petrol'),
(@PartIC,     'Intercooler', 'B58 / EA888', 35.00, 'Petrol');
GO

/* 9. SUSPENSION_BODY_PART */
DECLARE @PartCoil INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'STR-COIL-992-01');
DECLARE @PartARB  INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'STR-ARB-GLF-04');

INSERT INTO SUSPENSION_BODY_PART (PartID, ComponentType, LoadRatingKg, WeightKg, MaterialType)
VALUES
(@PartCoil, 'Coilovers', 1150.00, 18.40, 'Forged Aluminum'),
(@PartARB,  'Sway Bar',   950.00,  6.20, 'Chromoly Steel');
GO

/* 10. ELECTRIC_HYBRID_PART */
DECLARE @PartBat INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'VLT-BAT-EV-800');
DECLARE @PartInv INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'VLT-INV-EV-202');

INSERT INTO ELECTRIC_HYBRID_PART (PartID, ComponentType, VoltageCapacity, BatteryKWh, RangeGainKm)
VALUES
(@PartBat, 'Battery Pack', 800.00, 14.50, 65.00),
(@PartInv, 'Inverter',     800.00,  0.00, 18.00);
GO

/* 11. PART_ORDER */
DECLARE @OrdSupApex  INT = (SELECT SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'Apex Motorsport Supply');
DECLARE @OrdSupVolt  INT = (SELECT SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'VoltDrive EV Systems');
DECLARE @OrdSupStrut INT = (SELECT SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'StrutForge Dynamics');
DECLARE @OrdPart1    INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'APX-INT-B58-01');
DECLARE @OrdPart3    INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'STR-COIL-992-01');
DECLARE @OrdPart5    INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'VLT-BAT-EV-800');

INSERT INTO PART_ORDER (OrderID, SupplierID, PartID, OrderDate, Quantity, UnitCost, OrderStatus)
VALUES
(501, @OrdSupApex,  @OrdPart1, '2025-09-10', 10, 14500.00, 'Delivered'),
(502, @OrdSupStrut, @OrdPart3, '2025-09-22', 6,  42000.00, 'Delivered'),
(503, @OrdSupVolt,  @OrdPart5, '2025-10-05', 5,  38000.00, 'Shipped');
GO

/* 12. STAGE_INVOICE */
INSERT INTO STAGE_INVOICE (
    StageID, IssueDate, DueDate, Subtotal, TaxAmount, TotalAmount,
    PaymentStatus, PaidDate, PaymentMethod, TransactionRef
)
VALUES
(301, '2025-10-06', '2025-10-20', 35000.00,  4900.00, 39900.00, 'Paid',   '2025-10-12', 'Bank Transfer', 'TXN-900101'),
(302, '2025-11-12', '2025-11-26', 50000.00,  7000.00, 57000.00, 'Paid',   '2025-11-13', 'Card',          'TXN-900102'),
(303, '2025-10-26', '2025-11-09', 65000.00,  9100.00, 74100.00, 'Paid',   '2025-10-30', 'Bank Transfer', 'TXN-900103'),
(307, '2025-11-21', '2025-12-05', 74000.00, 10360.00, 84360.00, 'Unpaid', NULL, NULL, NULL);
GO

/* 13. INSTALLED_PART */
DECLARE @InstIntake INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'APX-INT-B58-01');
DECLARE @InstIC     INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'APX-IC-SUP-02');
DECLARE @InstCoil   INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'STR-COIL-992-01');
DECLARE @InstARB    INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'STR-ARB-GLF-04');
DECLARE @InstBat    INT = (SELECT PartID FROM CAR_PART WHERE PartNumber = 'VLT-BAT-EV-800');

INSERT INTO INSTALLED_PART (StageID, PartID, QuantityUsed, HoursSpent, InstallationDate, UnitPriceAtInstall)
VALUES
(301, @InstIntake, 1, 3.50, '2025-09-22', 14500.00),
(301, @InstIC,     1, 5.00, '2025-09-28', 21000.00),
(302, @InstARB,    1, 4.00, '2025-10-08',  9500.00),
(303, @InstCoil,   1, 8.50, '2025-10-10', 42000.00),
(307, @InstBat,    1, 6.00, '2025-10-24', 38000.00);
GO

/* 14. SPEED_TEST_RUN */
INSERT INTO SPEED_TEST_RUN (
    ProjectID, EngineerID, TestType, TestDate, Horsepower, TopSpeedKmh, TorqueNm, SafetyCheckPassed, Notes
)
VALUES
(201, 2, 'Dyno Pull', '2025-11-10', 442, 268.50, 615, 1, 'Clean AFR curve and steady boost up to 6,500 RPM.'),
(202, 3, 'Track Run', '2025-11-02', 455, 294.00, 540, 1, 'Strong lateral grip through high-speed chicane.'),
(204, 3, 'Dyno Pull', '2025-11-25', 368, 212.00, 680, 1, 'Inverter and battery pack temperatures stayed nominal.');
GO

/* 15. SOFTWARE_TUNE_FILE */
INSERT INTO SOFTWARE_TUNE_FILE (
    ProjectID, EngineerID, ProfileName, VersionNumber, FileBlobURL, Description, UploadDate, IsActive, Notes
)
VALUES
(201, 2, 'B58 Stage2 95RON Track', 'v1.0', 'https://storage.perfgarage.eg/tunes/p201_v1_0.bin', 'Initial stage 2 ignition and boost map.', '2025-10-20', 0, 'Superseded by v1.2.'),
(201, 2, 'B58 Stage2 95RON Track', 'v1.2', 'https://storage.perfgarage.eg/tunes/p201_v1_2.bin', 'Refined throttle response and gear shift limits.', '2025-11-09', 1, 'Active final calibration.'),
(203, 2, 'GR Supra Stage2 Safe',   'v0.9', 'https://storage.perfgarage.eg/tunes/p203_v0_9.bin', 'Base boost test map for initial shakedown.',  '2025-11-18', 1, 'Awaiting dyno verification.');
GO

/* 16. DEFECT_REPORT */
DECLARE @InstallICID INT = (
    SELECT ip.InstallID
    FROM INSTALLED_PART ip
    JOIN CAR_PART cp ON ip.PartID = cp.PartID
    WHERE ip.StageID = 301 AND cp.PartNumber = 'APX-IC-SUP-02'
);

INSERT INTO DEFECT_REPORT (
    ReporterID, ProjectID, InstallID, ReportDate, IssueType, Description,
    Status, ResolvedDate, ResolutionNotes
)
VALUES
(4, 201, @InstallICID, '2025-10-02', 'Boost Leak', 'Minor coupler clamp slip detected under 1.4 bar pressure test.',
 'Resolved', '2025-10-03', 'Replaced T-bolt clamp and re-tested pressure hold.'),
(3, 202, NULL,         '2025-11-05', 'Sensor Warning', 'Intermittent wheel speed sensor telemetry drop during hard braking.',
 'Open', NULL, NULL);
GO

/* 17. DEFECT_STATUS_HISTORY */
DECLARE @Defect1 INT = (SELECT TOP 1 ReportID FROM DEFECT_REPORT ORDER BY ReportID ASC);
DECLARE @Defect2 INT = (SELECT TOP 1 ReportID FROM DEFECT_REPORT ORDER BY ReportID DESC);

INSERT INTO DEFECT_STATUS_HISTORY (ReportID, ChangedBy, OldStatus, NewStatus, ChangedAt, Note)
VALUES
(@Defect1, 4, NULL,        'Open',     '2025-10-02 11:15:00', 'Defect logged after pressure check.'),
(@Defect1, 2, 'Open',      'Resolved', '2025-10-03 15:40:00', 'Clamp torqued and leak test passed.'),
(@Defect2, 3, NULL,        'Open',     '2025-11-05 09:20:00', 'Logged during telemetry review.');
GO