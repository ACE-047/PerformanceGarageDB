/* ==========================================================================
   queries.sql - PerformanceGarageDB Application & Analytical Queries
   CSAI 202 Phase 1 Deliverable | Team 85 (PerformanceGarageDB)
   Covers all 17 tables across:
     - Section A: Authentication & User / Staff Management
     - Section B: Customer Vehicles & Upgrade Project Workflow
     - Section C: Project Stages, Quotes & Task Assignment
     - Section D: Parts Catalog, Subtypes, Inventory & Procurement
     - Section E: Part Installation & Stage Billing / Invoicing
     - Section F: Dyno / Track Testing, ECU Tune Versioning & Defect Tracking
     - Section G: Managerial Analytics, Aggregations & Reporting Queries
   ========================================================================== */
USE PerformanceGarageDB;
GO


SELECT UserID, Username, PasswordHash, Email, FullName, Role, IsActive
FROM USER_ACCOUNT
WHERE (Username = 'cust_nour' OR Email = 'nour.khaled@gmail.com')
  AND IsActive = 1;

-- Q02: Register a new customer account
INSERT INTO USER_ACCOUNT (Username, PasswordHash, Email, FullName, Phone, Address, Role)
VALUES ('cust_tariq', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HS.iK2.',
        'tariq.nabil@gmail.com', 'Tariq Nabil', '+201009998877', '15 Degla, Maadi, Cairo', 'Customer');

-- Q03: List all active workshop staff with their specialties, skill levels, and hourly rates
SELECT u.UserID, u.FullName, u.Role, u.Email, u.Phone,
       sp.Specialty, sp.SkillLevel, sp.HourlyRate, sp.HireDate
FROM USER_ACCOUNT u
JOIN STAFF_PROFILE sp ON u.UserID = sp.UserID
WHERE u.IsActive = 1
ORDER BY u.Role, sp.HourlyRate DESC;

-- Q04: Update user contact details
UPDATE USER_ACCOUNT
SET Phone = '+201001119999',
    Address = '22 El-Gezira St, Zamalek, Cairo'
WHERE UserID = 6;


/* ==========================================================================
   SECTION B: CUSTOMER VEHICLES & UPGRADE PROJECTS
   ========================================================================== */

-- Q05: View all cars belonging to a specific customer along with active/completed project count
SELECT cc.CarID, cc.Brand, cc.Model, cc.Year, cc.LicensePlate, cc.VIN, cc.FuelType, cc.Color,
       COUNT(up.ProjectID) AS TotalProjects
FROM CUSTOMER_CAR cc
LEFT JOIN UPGRADE_PROJECT up ON cc.CarID = up.CarID
WHERE cc.OwnerID = 6
GROUP BY cc.CarID, cc.Brand, cc.Model, cc.Year, cc.LicensePlate, cc.VIN, cc.FuelType, cc.Color;

-- Q06: Register a new customer vehicle
INSERT INTO CUSTOMER_CAR (OwnerID, Brand, Model, Year, LicensePlate, VIN, FuelType, Color)
VALUES (6, 'BMW', 'M2 CS', 2021, 'EGY-9910', 'WBS1J5C59M7G99101', 'Petrol', 'Misano Blue');

-- Q07: Full project dashboard view joining Customer, Car, Manager, and Project details
SELECT up.ProjectID, up.Title, up.Status, up.RequestDate, up.StartDate, up.TargetCompletionDate,
       up.TotalEstimate, up.FinalCheckResult,
       cc.Brand + ' ' + cc.Model + ' (' + CAST(cc.Year AS NVARCHAR(4)) + ')' AS Vehicle,
       cc.LicensePlate, cc.FuelType,
       owner.FullName AS CustomerName, owner.Phone AS CustomerPhone,
       mgr.FullName AS ManagerName
FROM UPGRADE_PROJECT up
JOIN CUSTOMER_CAR cc ON up.CarID = cc.CarID
JOIN USER_ACCOUNT owner ON cc.OwnerID = owner.UserID
JOIN USER_ACCOUNT mgr ON up.ManagerID = mgr.UserID
ORDER BY up.RequestDate DESC;

-- Q08: Submit a new upgrade project request
INSERT INTO UPGRADE_PROJECT (CarID, ManagerID, Title, GoalDescription, RequestDate, TargetCompletionDate, Status, TotalEstimate)
VALUES (101, 1, 'Track Cooling & Brake Package',
        'Install auxiliary oil cooler and 6-piston front big brake kit.',
        CAST(SYSDATETIME() AS DATE), DATEADD(DAY, 30, CAST(SYSDATETIME() AS DATE)), 'Requested', 84500.00);

-- Q09: Approve a project and record its start date
UPDATE UPGRADE_PROJECT
SET Status = 'In Progress',
    StartDate = CAST(SYSDATETIME() AS DATE)
WHERE ProjectID = 205 AND Status = 'Requested';

-- Q10: Complete final quality inspection on a finished project
UPDATE UPGRADE_PROJECT
SET Status = 'Completed',
    ActualCompletionDate = CAST(SYSDATETIME() AS DATE),
    FinalCheckResult = 'Passed',
    FinalCheckDate = CAST(SYSDATETIME() AS DATE),
    FinalCheckNotes = 'All dyno telemetry, fluid pressures, and road tests verified.'
WHERE ProjectID = 204;


/* ==========================================================================
   SECTION C: PROJECT STAGES, QUOTES & STAFF ASSIGNMENT
   ========================================================================== */

-- Q11: View all stages for a project with assigned Mechanic and Engineer names
SELECT ps.StageID, ps.StageNumber, ps.StageName, ps.EstimatedCost,
       ps.QuoteStatus, ps.QuoteDecisionDate, ps.Status, ps.StartDate, ps.EndDate,
       mech.FullName AS AssignedMechanic,
       eng.FullName AS AssignedEngineer
FROM PROJECT_STAGE ps
LEFT JOIN USER_ACCOUNT mech ON ps.AssignedMechanicID = mech.UserID
LEFT JOIN USER_ACCOUNT eng  ON ps.AssignedEngineerID = eng.UserID
WHERE ps.ProjectID = 201
ORDER BY ps.StageNumber ASC;

-- Q12: Customer approves or rejects a pending stage quote
UPDATE PROJECT_STAGE
SET QuoteStatus = 'Approved',
    QuoteDecisionDate = CAST(SYSDATETIME() AS DATE),
    Status = 'In Progress',
    StartDate = CAST(SYSDATETIME() AS DATE)
WHERE StageID = 306 AND QuoteStatus = 'Pending';

-- Q13: View active workload (assigned stages) for a specific mechanic or engineer
SELECT ps.StageID, up.ProjectID, up.Title AS ProjectTitle,
       cc.Brand + ' ' + cc.Model AS Vehicle,
       ps.StageNumber, ps.StageName, ps.Status, ps.StartDate
FROM PROJECT_STAGE ps
JOIN UPGRADE_PROJECT up ON ps.ProjectID = up.ProjectID
JOIN CUSTOMER_CAR cc ON up.CarID = cc.CarID
WHERE (ps.AssignedMechanicID = 4 OR ps.AssignedEngineerID = 2)
  AND ps.Status IN ('Pending', 'In Progress')
ORDER BY ps.StartDate ASC;


/* ==========================================================================
   SECTION D: PARTS CATALOG, SUBTYPES, INVENTORY & SUPPLIER PROCUREMENT
   ========================================================================== */

-- Q14: Browse complete parts catalog with supplier info and subtype specifications
SELECT cp.PartID, cp.PartNumber, cp.PartName, cp.Brand, cp.PartType,
       cp.StockQuantity, cp.ReorderLevel, cp.UnitCost, cp.IsCustom, cp.CustomSpec,
       ps.SupplierName, ps.LeadTimeDays,
       ep.PartCategory AS EngineCategory, ep.CompatibleEngine, ep.HorsePowerBoostRating,
       sbp.ComponentType AS SuspensionComponent, sbp.LoadRatingKg, sbp.MaterialType,
       ehp.ComponentType AS EVComponent, ehp.VoltageCapacity, ehp.BatteryKWh, ehp.RangeGainKm
FROM CAR_PART cp
JOIN PART_SUPPLIER ps ON cp.SupplierID = ps.SupplierID
LEFT JOIN ENGINE_PART ep ON cp.PartID = ep.PartID
LEFT JOIN SUSPENSION_BODY_PART sbp ON cp.PartID = sbp.PartID
LEFT JOIN ELECTRIC_HYBRID_PART ehp ON cp.PartID = ehp.PartID
ORDER BY cp.PartType, cp.PartName;

-- Q15: Low-stock inventory alert (parts at or below reorder threshold)
SELECT cp.PartID, cp.PartNumber, cp.PartName, cp.PartType,
       cp.StockQuantity, cp.ReorderLevel, cp.UnitCost,
       ps.SupplierName, ps.Email AS SupplierEmail, ps.LeadTimeDays
FROM CAR_PART cp
JOIN PART_SUPPLIER ps ON cp.SupplierID = ps.SupplierID
WHERE cp.StockQuantity <= cp.ReorderLevel
ORDER BY (cp.ReorderLevel - cp.StockQuantity) DESC;

-- Q16: Filter engine upgrade parts compatible with Petrol vehicles and sort by HP gain
SELECT cp.PartID, cp.PartNumber, cp.PartName, cp.Brand, cp.UnitCost, cp.StockQuantity,
       ep.PartCategory, ep.CompatibleEngine, ep.HorsePowerBoostRating
FROM CAR_PART cp
JOIN ENGINE_PART ep ON cp.PartID = ep.PartID
WHERE ep.FuelTypeCompatibility IN ('Petrol', 'All')
  AND cp.StockQuantity > 0
ORDER BY ep.HorsePowerBoostRating DESC;

-- Q17: Place a new supplier restock order
INSERT INTO PART_ORDER (SupplierID, PartID, OrderDate, Quantity, UnitCost, OrderStatus)
SELECT SupplierID, PartID, CAST(SYSDATETIME() AS DATE), 5, UnitCost, 'Pending'
FROM CAR_PART
WHERE PartNumber = 'VLT-MTR-AXL-04';

-- Q18: Mark a supplier order as Delivered and increment part stock quantity
BEGIN TRANSACTION;
UPDATE PART_ORDER
SET OrderStatus = 'Delivered'
WHERE OrderID = 503 AND OrderStatus <> 'Delivered';

UPDATE cp
SET cp.StockQuantity = cp.StockQuantity + po.Quantity
FROM CAR_PART cp
JOIN PART_ORDER po ON cp.PartID = po.PartID
WHERE po.OrderID = 503;
COMMIT TRANSACTION;


/* ==========================================================================
   SECTION E: PART INSTALLATION & STAGE INVOICING
   ========================================================================== */

-- Q19: Install a part into a project stage and deduct stock atomically
BEGIN TRANSACTION;
INSERT INTO INSTALLED_PART (StageID, PartID, QuantityUsed, HoursSpent, InstallationDate, UnitPriceAtInstall)
SELECT 304, PartID, 1, 4.50, CAST(SYSDATETIME() AS DATE), UnitCost
FROM CAR_PART
WHERE PartNumber = 'TRB-OIL-992-07' AND StockQuantity >= 1;

UPDATE CAR_PART
SET StockQuantity = StockQuantity - 1
WHERE PartNumber = 'TRB-OIL-992-07' AND StockQuantity >= 1;
COMMIT TRANSACTION;

-- Q20: List all parts installed on a given project with parts cost and labor hours
SELECT up.ProjectID, up.Title AS ProjectTitle, ps.StageNumber, ps.StageName,
       cp.PartNumber, cp.PartName, ip.QuantityUsed, ip.UnitPriceAtInstall,
       (ip.QuantityUsed * ip.UnitPriceAtInstall) AS LinePartsTotal,
       ip.HoursSpent, ip.InstallationDate
FROM INSTALLED_PART ip
JOIN PROJECT_STAGE ps ON ip.StageID = ps.StageID
JOIN UPGRADE_PROJECT up ON ps.ProjectID = up.ProjectID
JOIN CAR_PART cp ON ip.PartID = cp.PartID
WHERE up.ProjectID = 201
ORDER BY ps.StageNumber, ip.InstallationDate;

-- Q21: View all stage invoices with customer, vehicle, and payment status
SELECT si.InvoiceID, si.IssueDate, si.DueDate, si.Subtotal, si.TaxAmount, si.TotalAmount,
       si.PaymentStatus, si.PaidDate, si.PaymentMethod, si.TransactionRef,
       ps.StageName, up.Title AS ProjectTitle,
       u.FullName AS CustomerName, u.Email AS CustomerEmail
FROM STAGE_INVOICE si
JOIN PROJECT_STAGE ps ON si.StageID = ps.StageID
JOIN UPGRADE_PROJECT up ON ps.ProjectID = up.ProjectID
JOIN CUSTOMER_CAR cc ON up.CarID = cc.CarID
JOIN USER_ACCOUNT u ON cc.OwnerID = u.UserID
ORDER BY si.PaymentStatus DESC, si.DueDate ASC;

-- Q22: Record payment on an unpaid stage invoice
UPDATE STAGE_INVOICE
SET PaymentStatus = 'Paid',
    PaidDate = CAST(SYSDATETIME() AS DATE),
    PaymentMethod = 'Card',
    TransactionRef = 'TXN-900999'
WHERE InvoiceID = 4 AND PaymentStatus = 'Unpaid';


/* ==========================================================================
   SECTION F: SPEED / DYNO TESTING, ECU TUNES & DEFECT TRACKING
   ========================================================================== */

-- Q23: Log a new dyno or track speed test run
INSERT INTO SPEED_TEST_RUN (ProjectID, EngineerID, TestType, TestDate, Horsepower, TopSpeedKmh, TorqueNm, SafetyCheckPassed, Notes)
VALUES (202, 3, 'Dyno', CAST(SYSDATETIME() AS DATE), 478, 298.50, 565, 1,
        'Post-calibration pull; AFR 11.8 at WOT, oil temp 102C.');

-- Q24: View all test runs and active ECU tune files for a project
SELECT up.ProjectID, up.Title, str.TestType, str.TestDate, str.Horsepower, str.TorqueNm, str.TopSpeedKmh,
       str.SafetyCheckPassed, eng.FullName AS TestedBy
FROM SPEED_TEST_RUN str
JOIN UPGRADE_PROJECT up ON str.ProjectID = up.ProjectID
JOIN USER_ACCOUNT eng ON str.EngineerID = eng.UserID
WHERE up.ProjectID = 201
ORDER BY str.TestDate DESC;

-- Q25: Upload a new active ECU tune version and deactivate previous versions for that project
BEGIN TRANSACTION;
UPDATE SOFTWARE_TUNE_FILE
SET IsActive = 0
WHERE ProjectID = 203 AND IsActive = 1;

INSERT INTO SOFTWARE_TUNE_FILE (ProjectID, EngineerID, ProfileName, VersionNumber, FileBlobURL, Description, UploadDate, IsActive, Notes)
VALUES (203, 2, 'GR Supra Stage2 Safe', 'v1.0',
        'https://storage.perfgarage.eg/tunes/p203_v1_0.bin',
        'Production Stage 2 calibration after dyno verification.',
        CAST(SYSDATETIME() AS DATE), 1, 'Released for customer delivery.');
COMMIT TRANSACTION;

-- Q26: View all open/investigating defect reports with full audit trail history
SELECT dr.ReportID, dr.ProjectID, up.Title AS ProjectTitle, dr.IssueType, dr.Status,
       dr.ReportDate, rep.FullName AS ReportedBy,
       cp.PartName AS AffectedPart,
       dsh.OldStatus, dsh.NewStatus, dsh.ChangedAt, dsh.Note, chg.FullName AS ChangedBy
FROM DEFECT_REPORT dr
JOIN UPGRADE_PROJECT up ON dr.ProjectID = up.ProjectID
JOIN USER_ACCOUNT rep ON dr.ReporterID = rep.UserID
LEFT JOIN INSTALLED_PART ip ON dr.InstallID = ip.InstallID
LEFT JOIN CAR_PART cp ON ip.PartID = cp.PartID
LEFT JOIN DEFECT_STATUS_HISTORY dsh ON dr.ReportID = dsh.ReportID
LEFT JOIN USER_ACCOUNT chg ON dsh.ChangedBy = chg.UserID
WHERE dr.Status IN ('Open', 'Investigating')
ORDER BY dr.ReportDate DESC, dsh.ChangedAt ASC;

-- Q27: Resolve a defect report (automatically triggers trg_Defect_LogStatusChange)
UPDATE DEFECT_REPORT
SET Status = 'Resolved',
    ResolvedDate = CAST(SYSDATETIME() AS DATE),
    ResolutionNotes = 'Replaced wheel speed sensor harness and cleared ABS fault codes.'
WHERE ReportID = 2 AND Status <> 'Resolved';


/* ==========================================================================
   SECTION G: MANAGERIAL ANALYTICS & REPORTING QUERIES
   ========================================================================== */

-- Q28: Financial revenue summary grouped by invoice payment status
SELECT PaymentStatus,
       COUNT(*) AS InvoiceCount,
       SUM(Subtotal) AS TotalSubtotal,
       SUM(TaxAmount) AS TotalTax,
       SUM(TotalAmount) AS GrandTotal
FROM STAGE_INVOICE
GROUP BY PaymentStatus
ORDER BY GrandTotal DESC;

-- Q29: Top-performing projects ranked by peak recorded Horsepower & Torque
SELECT TOP 10
       up.ProjectID, up.Title,
       cc.Brand + ' ' + cc.Model AS Vehicle,
       cc.FuelType,
       MAX(str.Horsepower) AS PeakHP,
       MAX(str.TorqueNm) AS PeakTorqueNm,
       MAX(str.TopSpeedKmh) AS PeakSpeedKmh
FROM UPGRADE_PROJECT up
JOIN CUSTOMER_CAR cc ON up.CarID = cc.CarID
JOIN SPEED_TEST_RUN str ON up.ProjectID = str.ProjectID
GROUP BY up.ProjectID, up.Title, cc.Brand, cc.Model, cc.FuelType
ORDER BY PeakHP DESC;

-- Q30: Staff productivity & billable labor summary across completed/active stages
SELECT u.UserID, u.FullName, u.Role, sp.Specialty, sp.SkillLevel, sp.HourlyRate,
       COUNT(DISTINCT ps.StageID) AS AssignedStages,
       ISNULL(SUM(ip.HoursSpent), 0) AS TotalLoggedHours,
       CAST(ISNULL(SUM(ip.HoursSpent), 0) * sp.HourlyRate AS DECIMAL(12,2)) AS EstimatedLaborValue
FROM USER_ACCOUNT u
JOIN STAFF_PROFILE sp ON u.UserID = sp.UserID
LEFT JOIN PROJECT_STAGE ps ON (u.UserID = ps.AssignedMechanicID OR u.UserID = ps.AssignedEngineerID)
LEFT JOIN INSTALLED_PART ip ON ps.StageID = ip.StageID
GROUP BY u.UserID, u.FullName, u.Role, sp.Specialty, sp.SkillLevel, sp.HourlyRate
ORDER BY EstimatedLaborValue DESC;

-- Q31: Supplier spend and order fulfillment breakdown
SELECT ps.SupplierID, ps.SupplierName, ps.LeadTimeDays,
       COUNT(po.OrderID) AS TotalOrders,
       SUM(po.Quantity) AS TotalUnitsOrdered,
       SUM(po.Quantity * po.UnitCost) AS TotalProcurementSpend,
       SUM(CASE WHEN po.OrderStatus = 'Delivered' THEN 1 ELSE 0 END) AS DeliveredOrders
FROM PART_SUPPLIER ps
LEFT JOIN PART_ORDER po ON ps.SupplierID = po.SupplierID
GROUP BY ps.SupplierID, ps.SupplierName, ps.LeadTimeDays
ORDER BY TotalProcurementSpend DESC;

-- Q32: Defect frequency by part category and issue type
SELECT ISNULL(cp.PartType, 'General / Non-Part') AS Category,
       dr.IssueType,
       COUNT(*) AS TotalDefects,
       SUM(CASE WHEN dr.Status IN ('Resolved', 'Closed') THEN 1 ELSE 0 END) AS ResolvedCount,
       SUM(CASE WHEN dr.Status IN ('Open', 'Investigating') THEN 1 ELSE 0 END) AS ActiveCount
FROM DEFECT_REPORT dr
LEFT JOIN INSTALLED_PART ip ON dr.InstallID = ip.InstallID
LEFT JOIN CAR_PART cp ON ip.PartID = cp.PartID
GROUP BY cp.PartType, dr.IssueType
ORDER BY TotalDefects DESC;
GO
