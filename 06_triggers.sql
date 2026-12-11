/* ==========================================================================
   06_triggers.sql  -  PerformanceGarageDB
   Implements the integrity rules from section 7 of the Final EER report.
   Run AFTER INSERT.sql and 05_schema_fixes.sql.
   Requires SQL Server 2016 SP1+ (CREATE OR ALTER).
   ========================================================================== */
USE PerformanceGarageDB;
GO

/* Rule: STAFF_PROFILE exists only for non-customer roles */
CREATE OR ALTER TRIGGER trg_StaffProfile_NonCustomer
ON dbo.STAFF_PROFILE
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN dbo.USER_ACCOUNT u ON u.UserID = i.UserID
               WHERE u.Role = 'Customer')
    BEGIN
        RAISERROR('A staff profile cannot belong to a Customer account.', 16, 1);
        ROLLBACK TRANSACTION;
    END;
END;
GO

/* Same rule from the other side: a user with a profile cannot become a Customer */
CREATE OR ALTER TRIGGER trg_User_RoleChange
ON dbo.USER_ACCOUNT
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(Role)
       AND EXISTS (SELECT 1
                   FROM inserted i
                   JOIN dbo.STAFF_PROFILE sp ON sp.UserID = i.UserID
                   WHERE i.Role = 'Customer')
    BEGIN
        RAISERROR('Cannot change a user with a staff profile to the Customer role.', 16, 1);
        ROLLBACK TRANSACTION;
    END;
END;
GO

/* Rule: CAR_PART specialization is disjoint - subtype row must match PartType
         and a part can appear in only one subtype table. */
CREATE OR ALTER TRIGGER trg_EnginePart_Subtype
ON dbo.ENGINE_PART
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM inserted i JOIN dbo.CAR_PART c ON c.PartID = i.PartID
               WHERE c.PartType <> 'Engine')
       OR EXISTS (SELECT 1 FROM inserted i
                  WHERE EXISTS (SELECT 1 FROM dbo.ELECTRIC_HYBRID_PART e WHERE e.PartID = i.PartID)
                     OR EXISTS (SELECT 1 FROM dbo.SUSPENSION_BODY_PART s WHERE s.PartID = i.PartID))
    BEGIN
        RAISERROR('Part type mismatch: PartType must be Engine and the part may belong to one subtype only.', 16, 1);
        ROLLBACK TRANSACTION;
    END;
END;
GO

CREATE OR ALTER TRIGGER trg_ElectricHybridPart_Subtype
ON dbo.ELECTRIC_HYBRID_PART
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM inserted i JOIN dbo.CAR_PART c ON c.PartID = i.PartID
               WHERE c.PartType <> 'ElectricHybrid')
       OR EXISTS (SELECT 1 FROM inserted i
                  WHERE EXISTS (SELECT 1 FROM dbo.ENGINE_PART e WHERE e.PartID = i.PartID)
                     OR EXISTS (SELECT 1 FROM dbo.SUSPENSION_BODY_PART s WHERE s.PartID = i.PartID))
    BEGIN
        RAISERROR('Part type mismatch: PartType must be ElectricHybrid and the part may belong to one subtype only.', 16, 1);
        ROLLBACK TRANSACTION;
    END;
END;
GO

CREATE OR ALTER TRIGGER trg_SuspensionBodyPart_Subtype
ON dbo.SUSPENSION_BODY_PART
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM inserted i JOIN dbo.CAR_PART c ON c.PartID = i.PartID
               WHERE c.PartType <> 'SuspensionBody')
       OR EXISTS (SELECT 1 FROM inserted i
                  WHERE EXISTS (SELECT 1 FROM dbo.ENGINE_PART e WHERE e.PartID = i.PartID)
                     OR EXISTS (SELECT 1 FROM dbo.ELECTRIC_HYBRID_PART h WHERE h.PartID = i.PartID))
    BEGIN
        RAISERROR('Part type mismatch: PartType must be SuspensionBody and the part may belong to one subtype only.', 16, 1);
        ROLLBACK TRANSACTION;
    END;
END;
GO

/* Changing PartType of a part that already has a subtype row is not allowed */
CREATE OR ALTER TRIGGER trg_CarPart_TypeChange
ON dbo.CAR_PART
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(PartType)
       AND EXISTS (SELECT 1
                   FROM inserted i
                   WHERE (i.PartType <> 'Engine'         AND EXISTS (SELECT 1 FROM dbo.ENGINE_PART x WHERE x.PartID = i.PartID))
                      OR (i.PartType <> 'ElectricHybrid' AND EXISTS (SELECT 1 FROM dbo.ELECTRIC_HYBRID_PART x WHERE x.PartID = i.PartID))
                      OR (i.PartType <> 'SuspensionBody' AND EXISTS (SELECT 1 FROM dbo.SUSPENSION_BODY_PART x WHERE x.PartID = i.PartID)))
    BEGIN
        RAISERROR('PartType conflicts with the existing subtype row for this part.', 16, 1);
        ROLLBACK TRANSACTION;
    END;
END;
GO

/* Rule: if DEFECT_REPORT.InstallID is set, its stage must belong to the report's project */
CREATE OR ALTER TRIGGER trg_Defect_InstallMatchesProject
ON dbo.DEFECT_REPORT
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN dbo.INSTALLED_PART ip ON ip.InstallID = i.InstallID
               JOIN dbo.PROJECT_STAGE ps  ON ps.StageID = ip.StageID
               WHERE i.InstallID IS NOT NULL
                 AND ps.ProjectID <> i.ProjectID)
    BEGIN
        RAISERROR('The installed part does not belong to the project of this defect report.', 16, 1);
        ROLLBACK TRANSACTION;
    END;
END;
GO

/* Rule: a new defect report gets an initial history entry (status Open) */
CREATE OR ALTER TRIGGER trg_Defect_InitialHistory
ON dbo.DEFECT_REPORT
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.DEFECT_STATUS_HISTORY (ReportID, ChangedBy, OldStatus, NewStatus, Note)
    SELECT i.ReportID, i.ReporterID, NULL, i.Status, N'Report created.'
    FROM inserted i;
END;
GO

/* NOT enforced here: "every CAR_PART has exactly one subtype row" (totality).
   A trigger cannot require a row that is inserted after the parent, so the app
   must insert CAR_PART and its subtype row inside ONE transaction
   (see 07_queries.sql, section F: "Add part"). */
