/* ==========================================================================
   seed_40_rows.sql - PerformanceGarageDB Phase 1 Data Expansion
   Expands all major tables to 35-45+ rows to satisfy CSAI 202 Phase 1
   minimum tuple requirements (30-40 tuples per major table) before .bak export.
   Safe to run directly in SSMS after the initial 10-user / 5-project seed.
   ========================================================================== */
USE PerformanceGarageDB;
GO

/* ==========================================================================
   1. EXPAND USER_ACCOUNT (Adds 32 users -> Total 42 users)
      - 2 new Managers (IDs 11-12)
      - 4 new Engineers (IDs 13-16)
      - 4 new Mechanics (IDs 17-20)
      - 22 new Customers (IDs 21-42)
   ========================================================================== */
SET IDENTITY_INSERT dbo.USER_ACCOUNT ON;
INSERT INTO USER_ACCOUNT (UserID, Username, PasswordHash, Email, FullName, Phone, Address, Role, IsActive, CreatedAt)
VALUES
(11, 'mgr_khaled',    '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'khaled.mgr@perfgarage.eg',    'Khaled El-Masry',    '+201002220011', '12 Dokki St, Giza',                  'Manager',  1, '2025-09-02 09:00:00'),
(12, 'mgr_nadia',     '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'nadia.mgr@perfgarage.eg',     'Nadia Fathy',        '+201002220012', '45 Heliopolis Sq, Cairo',            'Manager',  1, '2025-09-02 09:15:00'),
(13, 'eng_amro',      '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'amro.eng@perfgarage.eg',      'Amro Lotfy',         '+201002220013', '8 Maadi Degla, Cairo',               'Engineer', 1, '2025-09-03 10:00:00'),
(14, 'eng_dina',      '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'dina.eng@perfgarage.eg',      'Dina Shawky',        '+201002220014', '19 Tagamoa 5, New Cairo',            'Engineer', 1, '2025-09-03 10:20:00'),
(15, 'eng_mostafa',   '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'mostafa.eng@perfgarage.eg',   'Mostafa Naguib',     '+201002220015', '33 Sheikh Zayed, Giza',              'Engineer', 1, '2025-09-04 11:00:00'),
(16, 'eng_rana',      '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'rana.eng@perfgarage.eg',      'Rana Helmy',         '+201002220016', '7 Zamalek Island, Cairo',            'Engineer', 1, '2025-09-04 11:30:00'),
(17, 'mech_ibrahim',  '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'ibrahim.mech@perfgarage.eg',  'Ibrahim Saad',       '+201002220017', '60 Shubra St, Cairo',                'Mechanic', 1, '2025-09-05 08:30:00'),
(18, 'mech_mahmoud',  '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'mahmoud.mech@perfgarage.eg',  'Mahmoud Soliman',    '+201002220018', '14 Haram St, Giza',                  'Mechanic', 1, '2025-09-05 09:00:00'),
(19, 'mech_sherif',   '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'sherif.mech@perfgarage.eg',   'Sherif Kamal',       '+201002220019', '25 Nasr City, Cairo',                'Mechanic', 1, '2025-09-06 09:15:00'),
(20, 'mech_walid',    '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'walid.mech@perfgarage.eg',    'Walid Metwally',     '+201002220020', '90 6th of October, Giza',            'Mechanic', 1, '2025-09-06 09:45:00'),
(21, 'cust_ahmed',    '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'ahmed.ramadan@gmail.com',     'Ahmed Ramadan',      '+201002220021', '11 Mohandessin, Giza',               'Customer', 1, '2025-09-07 12:00:00'),
(22, 'cust_sara',     '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'sara.magdy@gmail.com',        'Sara Magdy',         '+201002220022', '44 New Cairo, Cairo',                'Customer', 1, '2025-09-07 13:10:00'),
(23, 'cust_ali',      '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'ali.tamer@gmail.com',         'Ali Tamer',          '+201002220023', '5 Maadi, Cairo',                     'Customer', 1, '2025-09-08 14:20:00'),
(24, 'cust_mariam',   '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'mariam.essam@gmail.com',      'Mariam Essam',       '+201002220024', '18 Sheikh Zayed, Giza',              'Customer', 1, '2025-09-08 15:30:00'),
(25, 'cust_yassin',   '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'yassin.adel@gmail.com',       'Yassin Adel',        '+201002220025', '72 Heliopolis, Cairo',               'Customer', 1, '2025-09-09 16:00:00'),
(26, 'cust_layla',    '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'layla.hassan@gmail.com',      'Layla Hassan',       '+201002220026', '30 Zamalek, Cairo',                  'Customer', 1, '2025-09-09 17:10:00'),
(27, 'cust_seif',     '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'seif.eldin@gmail.com',        'Seif El-Din',        '+201002220027', '15 Katameya Heights, New Cairo',     'Customer', 1, '2025-09-10 11:00:00'),
(28, 'cust_habiba',   '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'habiba.osama@gmail.com',      'Habiba Osama',       '+201002220028', '88 Rehab City, New Cairo',           'Customer', 1, '2025-09-10 12:30:00'),
(29, 'cust_marwan',   '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'marwan.walled@gmail.com',     'Marwan Walled',      '+201002220029', '21 October Gardens, Giza',           'Customer', 1, '2025-09-11 13:45:00'),
(30, 'cust_nada',     '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'nada.ashraf@gmail.com',       'Nada Ashraf',        '+201002220030', '64 Nasr City, Cairo',                'Customer', 1, '2025-09-11 14:50:00'),
(31, 'cust_rami',     '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'rami.galal@gmail.com',        'Rami Galal',         '+201002220031', '9 Garden City, Cairo',               'Customer', 1, '2025-09-12 10:15:00'),
(32, 'cust_yasmin',   '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'yasmin.fawzy@gmail.com',      'Yasmin Fawzy',       '+201002220032', '53 Madinaty, New Cairo',             'Customer', 1, '2025-09-12 11:40:00'),
(33, 'cust_mohamed',  '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'mohamed.sherif@gmail.com',    'Mohamed Sherif',     '+201002220033', '17 Dokki, Giza',                     'Customer', 1, '2025-09-13 12:20:00'),
(34, 'cust_aya',      '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'aya.nasser@gmail.com',        'Aya Nasser',         '+201002220034', '41 Agouza, Giza',                    'Customer', 1, '2025-09-13 15:10:00'),
(35, 'cust_bassem',   '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'bassem.refaat@gmail.com',     'Bassem Refaat',      '+201002220035', '29 Smouha, Alexandria',              'Customer', 1, '2025-09-14 16:30:00'),
(36, 'cust_reem',     '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'reem.hisham@gmail.com',       'Reem Hisham',        '+201002220036', '10 Kafr Abdo, Alexandria',           'Customer', 1, '2025-09-14 17:45:00'),
(37, 'cust_hazem',    '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'hazem.salah@gmail.com',       'Hazem Salah',        '+201002220037', '77 Mokattam, Cairo',                 'Customer', 1, '2025-09-15 09:30:00'),
(38, 'cust_salma_a',  '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'salma.amin@gmail.com',        'Salma Amin',         '+201002220038', '36 Shorouk City, Cairo',             'Customer', 1, '2025-09-15 10:50:00'),
(39, 'cust_fady',     '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'fady.george@gmail.com',       'Fady George',        '+201002220039', '13 Korba, Heliopolis, Cairo',        'Customer', 1, '2025-09-16 12:15:00'),
(40, 'cust_menna',    '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'menna.khaled@gmail.com',      'Menna Khaled',       '+201002220040', '49 Maadi Sarayat, Cairo',            'Customer', 1, '2025-09-16 14:00:00'),
(41, 'cust_adham',    '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'adham.mostafa@gmail.com',     'Adham Mostafa',      '+201002220041', '85 Sheikh Zayed, Giza',              'Customer', 1, '2025-09-17 15:25:00'),
(42, 'cust_malak',    '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.', 'malak.ibrahim@gmail.com',     'Malak Ibrahim',      '+201002220042', '24 New Cairo, 1st Settlement',       'Customer', 1, '2025-09-17 16:40:00');
SET IDENTITY_INSERT dbo.USER_ACCOUNT OFF;
GO

/* ==========================================================================
   2. EXPAND STAFF_PROFILE (Adds 10 staff profiles -> Total 14 staff profiles)
   ========================================================================== */
INSERT INTO STAFF_PROFILE (UserID, Specialty, SkillLevel, HourlyRate, HireDate)
VALUES
(11, 'Workshop Operations & Project Scheduling', 'Master', 600.00, '2021-05-10'),
(12, 'Customer Relations & Quality Assurance',   'Senior', 550.00, '2022-01-20'),
(13, 'Turbocharger Systems & Dyno Tuning',       'Senior', 470.00, '2022-11-12'),
(14, 'EV High-Voltage Battery Architecture',     'Master', 540.00, '2022-04-03'),
(15, 'Aerodynamics & Track Telemetry',           'Mid',    390.00, '2023-08-19'),
(16, 'ECU Firmware & Exhaust Acoustics',         'Junior', 310.00, '2024-06-01'),
(17, 'Transmission & Differential Rebuilds',     'Master', 360.00, '2021-09-14'),
(18, 'Brake Systems & Corner-Weight Alignment',  'Senior', 310.00, '2023-02-28'),
(19, 'Custom Fabrication & TIG Welding',         'Senior', 340.00, '2023-05-15'),
(20, 'EV Thermal & Cooling Loop Assembly',       'Mid',    270.00, '2024-03-11');
GO

/* ==========================================================================
   3. EXPAND CUSTOMER_CAR (Adds 35 vehicles -> Total 40 cars)
   ========================================================================== */
SET IDENTITY_INSERT dbo.CUSTOMER_CAR ON;
INSERT INTO CUSTOMER_CAR (CarID, OwnerID, Brand, Model, Year, LicensePlate, VIN, FuelType, Color)
VALUES
(106, 21, 'Mercedes-AMG', 'C43 4MATIC',       2022, 'EGY-1006', 'W1K2050641F100006', 'Petrol',   'Obsidian Black'),
(107, 22, 'Audi',         'RS3 Sportback',    2023, 'EGY-1007', 'WAUZZZ8Y4PA100007', 'Petrol',   'Kyalami Green'),
(108, 23, 'BMW',          'M4 Competition',   2022, 'EGY-1008', 'WBS33AZ09NC100008', 'Petrol',   'Isle of Man Green'),
(109, 24, 'Tesla',        'Model 3 Perf',     2023, 'EGY-1009', '5YJ3E1EC8PF100009', 'Electric', 'Pearl White'),
(110, 25, 'Porsche',      'Taycan 4S',        2022, 'EGY-1010', 'WP0AA2Y16NS100010', 'Electric', 'Frozen Blue'),
(111, 26, 'Ford',         'Mustang GT',       2021, 'EGY-1011', '1FA6P8CF5M5100011', 'Petrol',   'Race Red'),
(112, 27, 'Nissan',       'GT-R Premium',     2020, 'EGY-1012', 'JN1AR5EF4LM100012', 'Petrol',   'Bayside Blue'),
(113, 28, 'BMW',          '330e M Sport',     2023, 'EGY-1013', 'WBA5P9C04PF100013', 'Hybrid',   'Alpine White'),
(114, 29, 'Audi',         'S5 Coupe',         2021, 'EGY-1014', 'WAUP4AF56MA100014', 'Petrol',   'Navarra Blue'),
(115, 30, 'Mercedes-AMG', 'A45 S',            2023, 'EGY-1015', 'W1K1770541J100015', 'Petrol',   'Sun Yellow'),
(116, 31, 'Chevrolet',    'Camaro SS',        2021, 'EGY-1016', '1G1FH1R74M0100016', 'Petrol',   'Shadow Gray'),
(117, 32, 'Kia',          'EV6 GT',           2023, 'EGY-1017', 'KNDC44LA8P5100017', 'Electric', 'Runway Red'),
(118, 33, 'BMW',          'M240i Coupe',      2022, 'EGY-1018', '3MW53CM06N8100018', 'Petrol',   'Thundernight'),
(119, 34, 'Volkswagen',   'GTI Clubsport',    2022, 'EGY-1019', 'WVWZZZCDZNW100019', 'Petrol',   'Kings Red'),
(120, 35, 'Subaru',       'WRX STI',          2021, 'EGY-1020', 'JF1VA2S62M9100020', 'Petrol',   'WR Blue Pearl'),
(121, 36, 'Lexus',        'LC 500h',          2022, 'EGY-1021', 'JTHHY5AY9NA100021', 'Hybrid',   'Infrared'),
(122, 37, 'Audi',         'RS6 Avant',        2023, 'EGY-1022', 'WUAPVBF27PN100022', 'Petrol',   'Nardo Gray'),
(123, 38, 'Porsche',      '718 Cayman GTS',   2022, 'EGY-1023', 'WP0AB2A89NS100023', 'Petrol',   'Carmine Red'),
(124, 39, 'Hyundai',      'Elantra N',        2023, 'EGY-1024', 'KMHLW4AK8PU100024', 'Petrol',   'Performance Blue'),
(125, 40, 'Mercedes-AMG', 'E53 Hybrid',       2023, 'EGY-1025', 'W1K2130611A100025', 'Hybrid',   'Graphite Gray'),
(126, 41, 'BMW',          'M2 Coupe',         2023, 'EGY-1026', '3MF13DM04P8100026', 'Petrol',   'Zandvoort Blue'),
(127, 42, 'Toyota',       'GR Yaris',         2022, 'EGY-1027', 'JTDAF4E3600100027', 'Petrol',   'Precious Black'),
(128, 6,  'BMW',          'X3 M40i',          2023, 'EGY-1028', '5UX83DP02P9100028', 'Petrol',   'Brooklyn Gray'),
(129, 7,  'Porsche',      'Macan GTS',        2022, 'EGY-1029', 'WP1AF2A55NL100029', 'Petrol',   'Chalk'),
(130, 8,  'Lexus',        'RC F Track',       2021, 'EGY-1030', 'JTHHP5BC8M5100030', 'Petrol',   'Matte Nebula'),
(131, 9,  'Polestar',     'Polestar 2 BST',   2023, 'EGY-1031', 'LPSVSEDE7PL100031', 'Electric', 'Thunder'),
(132, 10, 'Audi',         'S3 Sedan',         2022, 'EGY-1032', 'WAUB4GGY4NA100032', 'Petrol',   'Mythos Black'),
(133, 21, 'Mercedes-AMG', 'CLA 45',           2021, 'EGY-1033', 'W1K5J5DB6MN100033', 'Petrol',   'Digital White'),
(134, 22, 'Mini',         'John Cooper Works',2023, 'EGY-1034', 'WMW33DH05P2100034', 'Petrol',   'British Racing Green'),
(135, 23, 'BMW',          'i4 M50',           2023, 'EGY-1035', 'WBY33AW01PF100035', 'Electric', 'Tanzanite Blue'),
(136, 24, 'Volvo',        'S60 T8 Recharge',  2022, 'EGY-1036', '7JRBR0FM5NG100036', 'Hybrid',   'Crystal White'),
(137, 25, 'Alfa Romeo',   'Giulia Quadrifoglio',2021,'EGY-1037','ZARFAEAV9M7100037', 'Petrol',   'Rosso Competizione'),
(138, 26, 'Cupra',        'Formentor VZ5',    2023, 'EGY-1038', 'VSSZZZKMZPR100038', 'Petrol',   'Petrol Blue Matte'),
(139, 27, 'Ford',         'Focus ST',         2022, 'EGY-1039', 'WF0NXXGCHN100039', 'Petrol',   'Mean Green'),
(140, 28, 'Honda',        'Civic Type R FL5', 2023, 'EGY-1040', 'JHMFL5G47PX100040', 'Petrol',   'Championship White');
SET IDENTITY_INSERT dbo.CUSTOMER_CAR OFF;
GO

/* ==========================================================================
   4. EXPAND UPGRADE_PROJECT (Adds 35 projects -> Total 40 projects)
   ========================================================================== */
SET IDENTITY_INSERT dbo.UPGRADE_PROJECT ON;
INSERT INTO UPGRADE_PROJECT (
    ProjectID, CarID, ManagerID, Title, GoalDescription, RequestDate, StartDate,
    TargetCompletionDate, ActualCompletionDate, Status, TotalEstimate,
    FinalCheckResult, FinalCheckDate, FinalCheckNotes
)
VALUES
(206, 106, 11, 'C43 Stage 2 Downpipe & Tune', 'High-flow downpipes, intercooler, and ECU calibration.', '2025-09-18', '2025-09-22', '2025-11-10', '2025-11-08', 'Completed', 92000.00, 'Passed', '2025-11-08', 'Dyno verified 465 HP.'),
(207, 107, 11, 'RS3 5-Cylinder Track Package', 'Intake, intercooler, coilovers, and E85 flex map.', '2025-09-20', '2025-09-25', '2025-11-20', '2025-11-18', 'Completed', 115000.00, 'Passed', '2025-11-18', 'Track alignment and safety check cleared.'),
(208, 108, 12, 'G82 M4 CS Software & Suspension', 'KW Clubsport coilovers and CS transmission/engine flash.', '2025-09-22', '2025-09-28', '2025-11-25', '2025-11-24', 'Completed', 135000.00, 'Passed', '2025-11-24', 'Zero fault codes on telemetry.'),
(209, 109, 12, 'Model 3 Performance Track Cooling', 'Dual-inverter thermal upgrade and track brake/coilover kit.', '2025-09-24', '2025-09-30', '2025-11-28', '2025-11-27', 'Completed', 88000.00, 'Passed', '2025-11-27', 'HV battery thermal loop nominal.'),
(210, 110, 1,  'Taycan 4S 800V Inverter & Aero', '800V inverter boost unit and lowered air suspension calibration.', '2025-09-26', '2025-10-02', '2025-12-01', '2025-11-30', 'Completed', 142000.00, 'Passed', '2025-11-30', 'Full HV isolation test passed.'),
(211, 111, 11, 'Mustang GT Coyote Supercharger Prep', 'Cooling upgrades, sway bars, and 95RON dyno tune.', '2025-09-28', '2025-10-04', '2025-12-05', NULL, 'In Progress', 110000.00, NULL, NULL, NULL),
(212, 112, 12, 'R35 GT-R Stage 3 Boost & Gearbox', 'Upgraded intakes, intercooler, and TCU clutch pressure map.', '2025-10-01', '2025-10-06', '2025-12-12', NULL, 'In Progress', 165000.00, NULL, NULL, NULL),
(213, 113, 1,  '330e Hybrid Battery & Chassis Tune', 'Auxiliary hybrid battery module and M-Performance coilovers.', '2025-10-02', '2025-10-08', '2025-12-10', NULL, 'Testing', 79000.00, NULL, NULL, NULL),
(214, 114, 11, 'S5 B9 Street Performance Build', 'Front-mount intercooler, intake, and Stage 2 ECU tune.', '2025-10-04', '2025-10-09', '2025-12-14', NULL, 'In Progress', 84000.00, NULL, NULL, NULL),
(215, 115, 12, 'A45 S Hot-Hatch Track Setup', 'Coilover suspension, anti-roll bars, and boost controller map.', '2025-10-06', '2025-10-11', '2025-12-15', NULL, 'In Progress', 91000.00, NULL, NULL, NULL),
(216, 116, 1,  'Camaro SS LT1 Naturally Aspirated Build', 'Cold air intake, headers, and chassis stiffening bars.', '2025-10-08', '2025-10-14', '2025-12-18', NULL, 'In Progress', 76000.00, NULL, NULL, NULL),
(217, 117, 11, 'EV6 GT High-Discharge Module & Damper', '800V performance pack and forged sway bar kit.', '2025-10-10', '2025-10-15', '2025-12-19', NULL, 'Testing', 96000.00, NULL, NULL, NULL),
(218, 118, 12, 'M240i B58 Daily & Weekend Package', 'Carbon intake, charge pipe, and Stage 1+ map.', '2025-10-12', '2025-10-17', '2025-12-20', NULL, 'In Progress', 68000.00, NULL, NULL, NULL),
(219, 119, 1,  'GTI Clubsport Nurburgring Spec', '2-way coilovers, front sway bar, and Stage 2 ECU map.', '2025-10-14', '2025-10-19', '2025-12-21', NULL, 'In Progress', 82000.00, NULL, NULL, NULL),
(220, 120, 11, 'WRX STI Rally-Tarmac Setup', 'Forged coilovers, intercooler upgrade, and boost calibration.', '2025-10-15', '2025-10-20', '2025-12-22', NULL, 'In Progress', 89000.00, NULL, NULL, NULL),
(221, 121, 12, 'LC 500h Hybrid Grand Tourer Refresh', 'Hybrid inverter cooling module and chassis bracing.', '2025-10-16', '2025-10-22', '2025-12-23', NULL, 'Approved', 105000.00, NULL, NULL, NULL),
(222, 122, 1,  'RS6 Avant Autobahn Spec', 'Twin-turbo intake system, intercoolers, and Stage 2 tune.', '2025-10-18', '2025-10-24', '2025-12-26', NULL, 'In Progress', 175000.00, NULL, NULL, NULL),
(223, 123, 11, '718 Cayman GTS Mid-Engine Track Build', 'Clubsport coilovers, anti-roll bars, and throttle map.', '2025-10-19', '2025-10-25', '2025-12-27', NULL, 'Testing', 112000.00, NULL, NULL, NULL),
(224, 124, 12, 'Elantra N Autocross Package', 'Suspension geometry kit, intake, and octane-learned map.', '2025-10-21', '2025-10-26', '2025-12-28', NULL, 'In Progress', 59000.00, NULL, NULL, NULL),
(225, 125, 1,  'E53 AMG Hybrid Power & Ride Tune', 'Dual-inverter boost module and air-suspension lowering.', '2025-10-22', '2025-10-28', '2025-12-29', NULL, 'Approved', 118000.00, NULL, NULL, NULL),
(226, 126, 11, 'G87 M2 Track-Day Weapon', 'Carbon intake, intercooler, KW coilovers, and dyno tune.', '2025-10-24', '2025-10-29', '2025-12-30', NULL, 'In Progress', 128000.00, NULL, NULL, NULL),
(227, 127, 12, 'GR Yaris Circuit Pack Upgrade', 'Intercooler, coilover suspension, and 1.6T boost map.', '2025-10-25', NULL, '2026-01-05', NULL, 'Quoted', 77000.00, NULL, NULL, NULL),
(228, 128, 1,  'X3 M40i Fast Family SUV Build', 'B58 intake, sway bars, and Stage 1 calibration.', '2025-10-26', NULL, '2026-01-08', NULL, 'Approved', 64000.00, NULL, NULL, NULL),
(229, 129, 11, 'Macan GTS Handling & Boost Package', 'Coilovers, anti-roll bars, and ECU remap.', '2025-10-27', NULL, '2026-01-10', NULL, 'Quoted', 95000.00, NULL, NULL, NULL),
(230, 130, 12, 'RC F V8 Track Aerodynamics & Chassis', 'Suspension stiffening and intake airflow optimization.', '2025-10-28', NULL, '2026-01-12', NULL, 'Requested', 86000.00, NULL, NULL, NULL),
(231, 131, 1,  'Polestar 2 BST Thermal & Suspension', 'Inverter cooling upgrade and Ohlins damper setup.', '2025-10-29', NULL, '2026-01-14', NULL, 'Approved', 81000.00, NULL, NULL, NULL),
(232, 132, 11, 'S3 8Y Stage 2 Street Build', 'Intake, intercooler, sway bar, and Stage 2 ECU/TCU.', '2025-10-30', NULL, '2026-01-15', NULL, 'Quoted', 73000.00, NULL, NULL, NULL),
(233, 133, 12, 'CLA 45 AMG Aero & Boost Tune', 'Charge pipe, intercooler, and dyno calibration.', '2025-11-01', NULL, '2026-01-18', NULL, 'Requested', 85000.00, NULL, NULL, NULL),
(234, 134, 1,  'Mini JCW Go-Kart Handling Build', 'Coilover kit, front sway bar, and Stage 1 tune.', '2025-11-02', NULL, '2026-01-20', NULL, 'Approved', 56000.00, NULL, NULL, NULL),
(235, 135, 11, 'BMW i4 M50 EV Performance Pack', '800V auxiliary battery module and M-sport suspension.', '2025-11-03', NULL, '2026-01-22', NULL, 'Quoted', 102000.00, NULL, NULL, NULL),
(236, 136, 12, 'Volvo S60 T8 Polestar Engineered', 'Hybrid inverter thermal boost and chassis brace.', '2025-11-04', NULL, '2026-01-24', NULL, 'Requested', 78000.00, NULL, NULL, NULL),
(237, 137, 1,  'Giulia Quadrifoglio Carbon & Tune', 'Twin-turbo intake, coilovers, and Race-mode ECU map.', '2025-11-05', NULL, '2026-01-26', NULL, 'Approved', 139000.00, NULL, NULL, NULL),
(238, 138, 11, 'Cupra Formentor VZ5 5-Cyl Build', 'Carbon intake, intercooler, and Stage 2 calibration.', '2025-11-06', NULL, '2026-01-28', NULL, 'Quoted', 94000.00, NULL, NULL, NULL),
(239, 139, 12, 'Focus ST Track-Day Suspension & Map', 'Coilovers, anti-roll bar, and Stage 1+ map.', '2025-11-07', NULL, '2026-01-30', NULL, 'Requested', 52000.00, NULL, NULL, NULL),
(240, 140, 1,  'Civic Type R FL5 Time-Attack Spec', 'Intercooler, coilovers, sway bar, and custom dyno tune.', '2025-11-08', NULL, '2026-02-02', NULL, 'Approved', 99000.00, NULL, NULL, NULL);
SET IDENTITY_INSERT dbo.UPGRADE_PROJECT OFF;
GO

/* ==========================================================================
   5. EXPAND PROJECT_STAGE (Adds 37 stages -> Total 45 stages)
   ========================================================================== */
SET IDENTITY_INSERT dbo.PROJECT_STAGE ON;
INSERT INTO PROJECT_STAGE (
    StageID, ProjectID, StageNumber, StageName, Description, EstimatedCost,
    QuoteStatus, QuoteDecisionDate, Status, StartDate, EndDate,
    AssignedMechanicID, AssignedEngineerID
)
VALUES
(309, 206, 1, 'Airflow & Intercooler Install', 'Fit high-flow intake and charge cooler.', 47000.00, 'Approved', '2025-09-20', 'Completed', '2025-09-22', '2025-10-15', 17, 13),
(310, 206, 2, 'Stage 2 ECU Remap & Dyno',      'Custom 95RON boost calibration.',       45000.00, 'Approved', '2025-09-20', 'Completed', '2025-10-16', '2025-11-08', 17, 13),
(311, 207, 1, '5-Cyl Intake & Cooling',        'Install carbon intake and intercooler.',60000.00, 'Approved', '2025-09-23', 'Completed', '2025-09-25', '2025-10-20', 4,  2),
(312, 207, 2, 'Coilovers & Flex Tune',         'Suspension setup and dyno validation.', 55000.00, 'Approved', '2025-09-23', 'Completed', '2025-10-21', '2025-11-18', 18, 2),
(313, 208, 1, 'KW Clubsport Installation',     'Fit 2-way coilovers and sway bars.',    75000.00, 'Approved', '2025-09-26', 'Completed', '2025-09-28', '2025-10-28', 18, 15),
(314, 208, 2, 'CS ECU & TCU Calibration',      'Flash CS engine and gearbox maps.',     60000.00, 'Approved', '2025-09-26', 'Completed', '2025-10-29', '2025-11-24', 17, 16),
(315, 209, 1, 'Inverter Cooling Loop Upgrade', 'Install dual-inverter thermal unit.',  48000.00, 'Approved', '2025-09-28', 'Completed', '2025-09-30', '2025-10-25', 20, 14),
(316, 209, 2, 'Track Suspension Alignment',    'Coilovers and corner-weight balance.',  40000.00, 'Approved', '2025-09-28', 'Completed', '2025-10-26', '2025-11-27', 18, 14),
(317, 210, 1, '800V Battery & Inverter Pack',  'Install HV battery & inverter units.',  92000.00, 'Approved', '2025-09-30', 'Completed', '2025-10-02', '2025-11-05', 20, 14),
(318, 210, 2, 'Chassis & Telemetry Check',     'Lowering links and dyno verification.', 50000.00, 'Approved', '2025-09-30', 'Completed', '2025-11-06', '2025-11-30', 5,  3),
(319, 211, 1, 'Coyote Airflow & Sway Bars',    'Install intake and front sway bar.',    55000.00, 'Approved', '2025-10-02', 'Completed', '2025-10-04', '2025-11-02', 19, 13),
(320, 211, 2, 'V8 Dyno Calibration',           'Custom ignition and throttle tune.',    55000.00, 'Approved', '2025-10-02', 'In Progress','2025-11-03', NULL,       19, 13),
(321, 212, 1, 'Twin-Turbo Intake & Cooling',   'Fit high-flow intakes & intercooler.',  95000.00, 'Approved', '2025-10-04', 'Completed', '2025-10-06', '2025-11-10', 17, 2),
(322, 212, 2, 'Boost Map & Gearbox Tune',      'Stage 3 ECU & TCU calibration.',        70000.00, 'Approved', '2025-10-04', 'In Progress','2025-11-11', NULL,       17, 2),
(323, 213, 1, 'Hybrid Battery & Coilover Kit', 'Install auxiliary EV pack & dampers.',  79000.00, 'Approved', '2025-10-06', 'Completed', '2025-10-08', '2025-11-19', 20, 14),
(324, 214, 1, 'B9 Intercooler & Intake',       'Install front-mount intercooler.',      48000.00, 'Approved', '2025-10-07', 'Completed', '2025-10-09', '2025-11-04', 4,  16),
(325, 214, 2, 'Stage 2 Software Flash',        'ECU remap and road diagnostics.',       36000.00, 'Approved', '2025-10-07', 'In Progress','2025-11-05', NULL,       4,  16),
(326, 215, 1, 'A45 S Suspension & Sway Bars',  'Fit coilovers and anti-roll bar.',     51000.00, 'Approved', '2025-10-09', 'Completed', '2025-10-11', '2025-11-08', 18, 15),
(327, 215, 2, 'M139 Boost Calibration',        'Custom boost curve on dyno.',           40000.00, 'Approved', '2025-10-09', 'In Progress','2025-11-09', NULL,       18, 15),
(328, 216, 1, 'LT1 Intake & Chassis Bars',     'Install intake and sway bar kit.',      76000.00, 'Approved', '2025-10-12', 'In Progress','2025-10-14', NULL,       19, 13),
(329, 217, 1, '800V EV Pack & Sway Bar',       'Install HV battery module & sway bar.', 96000.00, 'Approved', '2025-10-13', 'Completed', '2025-10-15', '2025-11-22', 20, 14),
(330, 218, 1, 'B58 Intake & Charge Pipe',      'Install carbon intake hardware.',       68000.00, 'Approved', '2025-10-15', 'In Progress','2025-10-17', NULL,       4,  16),
(331, 219, 1, 'Clubsport Coilovers & ARB',     'Install 2-way dampers & sway bar.',     82000.00, 'Approved', '2025-10-17', 'In Progress','2025-10-19', NULL,       5,  15),
(332, 220, 1, 'STI Intercooler & Coilovers',   'Install top-mount cooler & coilovers.', 89000.00, 'Approved', '2025-10-18', 'In Progress','2025-10-20', NULL,       18, 13),
(333, 221, 1, 'LC 500h Inverter Cooling',      'Install dual-inverter thermal unit.',  105000.00,'Approved', '2025-10-20', 'Pending',    NULL,         NULL,       20, 3),
(334, 222, 1, 'RS6 Twin-Turbo Airflow',        'Install dual carbon intakes.',          95000.00, 'Approved', '2025-10-22', 'Completed', '2025-10-24', '2025-11-18', 17, 2),
(335, 222, 2, 'V8 Biturbo Stage 2 Tune',       'Custom 720 HP dyno calibration.',      80000.00, 'Approved', '2025-10-22', 'In Progress','2025-11-19', NULL,       17, 2),
(336, 223, 1, '718 GTS Chassis & Alignment',   'Fit Clubsport coilovers & sway bars.', 112000.00,'Approved', '2025-10-23', 'Completed', '2025-10-25', '2025-11-23', 18, 15),
(337, 224, 1, 'Elantra N Handling & Intake',   'Install sway bar and air intake.',      59000.00, 'Approved', '2025-10-24', 'In Progress','2025-10-26', NULL,       5,  16),
(338, 225, 1, 'E53 Hybrid Boost Module',       'Install inverter thermal boost unit.', 118000.00,'Approved', '2025-10-26', 'Pending',    NULL,         NULL,       20, 14),
(339, 226, 1, 'G87 M2 Hardware & Coilovers',   'Install intercooler and KW coilovers.', 78000.00, 'Approved', '2025-10-27', 'In Progress','2025-10-29', NULL,       4,  2),
(340, 226, 2, 'S58 Stage 2 Dyno Calibration',  'Custom ECU map and safety validation.', 50000.00, 'Pending',  NULL,         'Pending',    NULL,         NULL,       4,  2),
(341, 227, 1, 'GR Yaris Intercooler & Damper', 'Install front-mount intercooler.',      77000.00, 'Pending',  NULL,         'Pending',    NULL,         NULL,       18, 13),
(342, 228, 1, 'X3 M40i Intake & Sway Bar',     'Install intake and front anti-roll bar.',64000.00,'Approved', '2025-10-28', 'Pending',    NULL,         NULL,       5,  16),
(343, 231, 1, 'Polestar 2 Inverter & Dampers', 'Install thermal boost module.',         81000.00, 'Approved', '2025-10-30', 'Pending',    NULL,         NULL,       20, 14),
(344, 234, 1, 'Mini JCW Coilover Setup',       'Install coilovers and sway bar.',       56000.00, 'Approved', '2025-11-03', 'Pending',    NULL,         NULL,       18, 15),
(345, 240, 1, 'FL5 Type R Time-Attack Build',  'Install intercooler, coilovers & map.', 99000.00, 'Approved', '2025-11-09', 'Pending',    NULL,         NULL,       19, 13);
SET IDENTITY_INSERT dbo.PROJECT_STAGE OFF;
GO

/* ==========================================================================
   6. EXPAND PART_SUPPLIER & CAR_PART (Adds 30 parts -> Total 36 parts)
      - 10 new ENGINE_PART rows
      - 10 new SUSPENSION_BODY_PART rows
      - 10 new ELECTRIC_HYBRID_PART rows
   ========================================================================== */
INSERT INTO PART_SUPPLIER (SupplierName, ContactPerson, Phone, Email, Address, LeadTimeDays)
VALUES
('TurboCore Performance',  'Tamer Hegazy', '+201112223304', 'orders@turbocore.eg',      '6th of October Industrial Zone 3', 6),
('AeroCarbon Composites',  'Nourhan Adel', '+201112223305', 'sales@aerocarbon.eg',      'Obour City Industrial Area, Cairo', 8);
GO

DECLARE @SupApex  INT = (SELECT TOP 1 SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'Apex Motorsport Supply');
DECLARE @SupVolt  INT = (SELECT TOP 1 SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'VoltDrive EV Systems');
DECLARE @SupStrut INT = (SELECT TOP 1 SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'StrutForge Dynamics');
DECLARE @SupTurbo INT = (SELECT TOP 1 SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'TurboCore Performance');
DECLARE @SupAero  INT = (SELECT TOP 1 SupplierID FROM PART_SUPPLIER WHERE SupplierName = 'AeroCarbon Composites');

/* 10 Engine Parts */
INSERT INTO CAR_PART (SupplierID, PartName, PartNumber, Brand, PartType, Description, StockQuantity, ReorderLevel, UnitCost, IsCustom, CustomSpec)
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

/* Populate Subtype Tables for the 30 new parts */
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
GO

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
GO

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

/* ==========================================================================
   7. EXPAND PART_ORDER (Adds 32 orders -> Total 35 orders)
   ========================================================================== */
DECLARE @p INT = 1;
DECLARE @maxPart INT = (SELECT MAX(PartID) FROM CAR_PART);
WHILE @p <= 32
BEGIN
    DECLARE @targetPart INT = ((@p - 1) % @maxPart) + 1;
    DECLARE @sup INT = (SELECT SupplierID FROM CAR_PART WHERE PartID = @targetPart);
    DECLARE @cost DECIMAL(10,2) = (SELECT UnitCost FROM CAR_PART WHERE PartID = @targetPart);

    IF @sup IS NOT NULL
    BEGIN
        INSERT INTO PART_ORDER (SupplierID, PartID, OrderDate, Quantity, UnitCost, OrderStatus)
        VALUES (
            @sup,
            @targetPart,
            DATEADD(DAY, @p, '2025-09-12'),
            (@p % 6) + 2,
            @cost,
            CASE (@p % 4)
                WHEN 0 THEN 'Delivered'
                WHEN 1 THEN 'Delivered'
                WHEN 2 THEN 'Shipped'
                ELSE 'Pending'
            END
        );
    END;
    SET @p = @p + 1;
END;
GO

/* ==========================================================================
   8. EXPAND INSTALLED_PART (Adds 32 installations -> Total 37 installations)
   ========================================================================== */
DECLARE @i INT = 1;
DECLARE @maxP INT = (SELECT MAX(PartID) FROM CAR_PART);
WHILE @i <= 32
BEGIN
    DECLARE @stID INT = 308 + @i; -- Stages 309 to 340
    DECLARE @ptID INT = ((@i * 3) % @maxP) + 1;
    DECLARE @uPrice DECIMAL(12,2) = (SELECT UnitCost FROM CAR_PART WHERE PartID = @ptID);

    IF EXISTS (SELECT 1 FROM PROJECT_STAGE WHERE StageID = @stID)
       AND @uPrice IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM INSTALLED_PART WHERE StageID = @stID AND PartID = @ptID)
    BEGIN
        INSERT INTO INSTALLED_PART (StageID, PartID, QuantityUsed, HoursSpent, InstallationDate, UnitPriceAtInstall)
        VALUES (
            @stID,
            @ptID,
            1,
            CAST(3.5 + (@i % 7) AS DECIMAL(6,2)),
            DATEADD(DAY, @i, '2025-10-01'),
            @uPrice
        );
    END;
    SET @i = @i + 1;
END;
GO

/* ==========================================================================
   9. EXPAND STAGE_INVOICE (Adds 31 invoices -> Total 35 invoices)
   ========================================================================== */
DECLARE @inv INT = 1;
WHILE @inv <= 31
BEGIN
    DECLARE @invStage INT = 308 + @inv; -- Stages 309 to 339
    DECLARE @sub DECIMAL(12,2) = (SELECT EstimatedCost FROM PROJECT_STAGE WHERE StageID = @invStage);

    IF @sub IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM STAGE_INVOICE WHERE StageID = @invStage)
    BEGIN
        DECLARE @tax DECIMAL(12,2) = ROUND(@sub * 0.14, 2);
        DECLARE @isPaid BIT = CASE WHEN @inv <= 20 THEN 1 ELSE 0 END;

        INSERT INTO STAGE_INVOICE (
            StageID, IssueDate, DueDate, Subtotal, TaxAmount,
            PaymentStatus, PaidDate, PaymentMethod, TransactionRef
        )
        VALUES (
            @invStage,
            DATEADD(DAY, @inv, '2025-10-10'),
            DATEADD(DAY, @inv + 14, '2025-10-10'),
            @sub,
            @tax,
            CASE WHEN @isPaid = 1 THEN 'Paid' ELSE 'Unpaid' END,
            CASE WHEN @isPaid = 1 THEN DATEADD(DAY, @inv + 4, '2025-10-10') ELSE NULL END,
            CASE WHEN @isPaid = 1 THEN CASE WHEN @inv % 2 = 0 THEN 'Card' ELSE 'Bank Transfer' END ELSE NULL END,
            CASE WHEN @isPaid = 1 THEN CONCAT('TXN-900', 110 + @inv) ELSE NULL END
        );
    END;
    SET @inv = @inv + 1;
END;
GO

/* ==========================================================================
   10. EXPAND SPEED_TEST_RUN (Adds 32 test runs -> Total 35 test runs)
   ========================================================================== */
DECLARE @t INT = 1;
WHILE @t <= 32
BEGIN
    DECLARE @tProj INT = 205 + @t; -- Projects 206 to 237
    DECLARE @tEng  INT = CASE (@t % 4) WHEN 0 THEN 2 WHEN 1 THEN 3 WHEN 2 THEN 13 ELSE 14 END;

    INSERT INTO SPEED_TEST_RUN (
        ProjectID, EngineerID, TestType, TestDate, Horsepower, TopSpeedKmh, TorqueNm, SafetyCheckPassed, Notes
    )
    VALUES (
        @tProj,
        @tEng,
        CASE (@t % 4) WHEN 0 THEN 'Dyno' WHEN 1 THEN 'Track' WHEN 2 THEN 'Road' ELSE 'Diagnostics' END,
        DATEADD(DAY, @t, '2025-10-15'),
        380 + (@t * 9),
        245.00 + (@t * 1.8),
        510 + (@t * 11),
        1,
        CONCAT('Telemetry run #', @t + 3, ': boost, AFR, and thermal thresholds verified.')
    );
    SET @t = @t + 1;
END;
GO

/* ==========================================================================
   11. EXPAND SOFTWARE_TUNE_FILE (Adds 32 tune files -> Total 35 tune files)
   ========================================================================== */
DECLARE @f INT = 1;
WHILE @f <= 32
BEGIN
    DECLARE @fProj INT = 205 + @f; -- Projects 206 to 237
    DECLARE @fEng  INT = CASE (@f % 3) WHEN 0 THEN 2 WHEN 1 THEN 13 ELSE 16 END;

    INSERT INTO SOFTWARE_TUNE_FILE (
        ProjectID, EngineerID, ProfileName, VersionNumber, FileBlobURL, Description, UploadDate, IsActive, Notes
    )
    VALUES (
        @fProj,
        @fEng,
        CONCAT('PerfGarage_P', @fProj, '_Map'),
        CONCAT('v1.', @f),
        CONCAT('https://storage.perfgarage.eg/tunes/p', @fProj, '_v1_', @f, '.bin'),
        'Custom ignition timing, boost target, and throttle response calibration.',
        DATEADD(DAY, @f, '2025-10-18'),
        1,
        'Validated on dyno with 95/98 RON fuel.'
    );
    SET @f = @f + 1;
END;
GO

/* ==========================================================================
   12. EXPAND DEFECT_REPORT (Adds 33 defect reports -> Total 35 defect reports)
       Note: trg_Defect_InitialHistory automatically populates DEFECT_STATUS_HISTORY!
   ========================================================================== */
DECLARE @d INT = 1;
WHILE @d <= 33
BEGIN
    DECLARE @dProj INT = 205 + @d; -- Projects 206 to 237
    DECLARE @dRep  INT = CASE (@d % 4) WHEN 0 THEN 4 WHEN 1 THEN 5 WHEN 2 THEN 17 ELSE 18 END;
    DECLARE @dInst INT = (
        SELECT TOP 1 ip.InstallID
        FROM INSTALLED_PART ip
        JOIN PROJECT_STAGE ps ON ip.StageID = ps.StageID
        WHERE ps.ProjectID = @dProj
    );
    DECLARE @repDate DATE = DATEADD(DAY, @d, '2025-10-12');
    DECLARE @isRes BIT = CASE WHEN @d <= 18 THEN 1 ELSE 0 END;

    INSERT INTO DEFECT_REPORT (
        ReporterID, ProjectID, InstallID, ReportDate, IssueType, Description,
        Status, ResolvedDate, ResolutionNotes
    )
    VALUES (
        @dRep,
        @dProj,
        @dInst,
        @repDate,
        CASE (@d % 5)
            WHEN 0 THEN 'Boost Pressure Drop'
            WHEN 1 THEN 'Alignment Drift'
            WHEN 2 THEN 'Thermal Sensor Fault'
            WHEN 3 THEN 'Exhaust Clamp Vibration'
            ELSE 'CAN-Bus Telemetry Warning'
        END,
        CONCAT('Inspection note #', @d + 2, ' logged during stage quality check.'),
        CASE WHEN @isRes = 1 THEN 'Resolved' ELSE 'Open' END,
        CASE WHEN @isRes = 1 THEN DATEADD(DAY, 2, @repDate) ELSE NULL END,
        CASE WHEN @isRes = 1 THEN 'Hardware re-torqued and verified under load test.' ELSE NULL END
    );
    SET @d = @d + 1;
END;
GO

/* ==========================================================================
   13. VERIFY ROW COUNTS ACROSS ALL 17 TABLES
   ========================================================================== */
SELECT t.name AS TableName, SUM(p.rows) AS TotalRows
FROM sys.tables t
JOIN sys.partitions p ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY t.name
ORDER BY TotalRows DESC, t.name ASC;
GO
