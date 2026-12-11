/* ==========================================================================
   05_schema_fixes.sql  -  PerformanceGarageDB
   Brings the existing tables in line with the Final EER report.
   RUN ORDER:
     1) db CREATOR.SQL
     2) Member 1, Member 2, Member 3 scripts
     3) INSERT.sql
     4) 05_schema_fixes.sql   (this file)
     5) 06_triggers.sql
     6) 07_queries.sql
   Safe to run more than once.
   ========================================================================== */
USE PerformanceGarageDB;
GO

/* 1. CAR_PART: columns that are in the report but were missing */
IF COL_LENGTH('dbo.CAR_PART', 'IsCustom') IS NULL
    ALTER TABLE dbo.CAR_PART ADD IsCustom BIT NOT NULL
        CONSTRAINT DF_CarPart_IsCustom DEFAULT 0;
GO
IF COL_LENGTH('dbo.CAR_PART', 'CustomSpec') IS NULL
    ALTER TABLE dbo.CAR_PART ADD CustomSpec NVARCHAR(500) NULL;
GO

/* 2. CAR_PART.PartType: use the report's three values, NOT NULL + CHECK */
UPDATE dbo.CAR_PART
SET PartType = CASE PartType
                   WHEN 'Suspension & Body' THEN 'SuspensionBody'
                   WHEN 'Electric/Hybrid'   THEN 'ElectricHybrid'
                   ELSE PartType
               END;
GO
ALTER TABLE dbo.CAR_PART ALTER COLUMN PartType NVARCHAR(50) NOT NULL;
GO
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = 'CK_CarPart_PartType')
    ALTER TABLE dbo.CAR_PART ADD CONSTRAINT CK_CarPart_PartType
        CHECK (PartType IN ('Engine', 'ElectricHybrid', 'SuspensionBody'));
GO

/* 3. ENGINE_PART: column name must match the report */
IF COL_LENGTH('dbo.ENGINE_PART', 'Compatible_Engine') IS NOT NULL
    EXEC sp_rename 'dbo.ENGINE_PART.Compatible_Engine', 'CompatibleEngine', 'COLUMN';
GO

/* 4. USER_ACCOUNT.Role: restrict to the known roles (assumed role list) */
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = 'CK_User_Role')
    ALTER TABLE dbo.USER_ACCOUNT ADD CONSTRAINT CK_User_Role
        CHECK (Role IN ('Admin', 'Manager', 'Engineer', 'Mechanic', 'Customer'));
GO

/* 5. STAGE_INVOICE: consistency checks */
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = 'CK_Invoice_Total')
    ALTER TABLE dbo.STAGE_INVOICE ADD CONSTRAINT CK_Invoice_Total
        CHECK (TotalAmount = Subtotal + TaxAmount);
GO
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = 'CK_Invoice_Status')
    ALTER TABLE dbo.STAGE_INVOICE ADD CONSTRAINT CK_Invoice_Status
        CHECK (PaymentStatus IN ('Unpaid', 'Paid', 'Overdue'));
GO
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = 'CK_Invoice_PaidDate')
    ALTER TABLE dbo.STAGE_INVOICE ADD CONSTRAINT CK_Invoice_PaidDate
        CHECK (PaymentStatus <> 'Paid' OR PaidDate IS NOT NULL);
GO

/* 6. Auto-numbering for the tables that were created without IDENTITY.
      IDENTITY cannot be added with ALTER, so each table gets a SEQUENCE used
      as the column default. The sequence starts after the highest existing ID,
      so the app can INSERT without supplying an ID. */
DECLARE @t TABLE (Tbl SYSNAME, Col SYSNAME, Seq SYSNAME);
INSERT INTO @t VALUES
    ('USER_ACCOUNT',   'UserID',    'seq_UserID'),
    ('CUSTOMER_CAR',   'CarID',     'seq_CarID'),
    ('UPGRADE_PROJECT','ProjectID', 'seq_ProjectID'),
    ('PROJECT_STAGE',  'StageID',   'seq_StageID'),
    ('PART_ORDER',     'OrderID',   'seq_OrderID');

DECLARE @Tbl SYSNAME, @Col SYSNAME, @Seq SYSNAME, @sql NVARCHAR(MAX), @next INT;
DECLARE cur CURSOR LOCAL FAST_FORWARD FOR SELECT Tbl, Col, Seq FROM @t;
OPEN cur;
FETCH NEXT FROM cur INTO @Tbl, @Col, @Seq;
WHILE @@FETCH_STATUS = 0
BEGIN
    IF OBJECT_ID('dbo.' + @Seq, 'SO') IS NULL
    BEGIN
        SET @sql = N'SELECT @n = ISNULL(MAX(' + QUOTENAME(@Col) + N'), 0) + 1 FROM dbo.' + QUOTENAME(@Tbl);
        EXEC sp_executesql @sql, N'@n INT OUTPUT', @n = @next OUTPUT;

        SET @sql = N'CREATE SEQUENCE dbo.' + QUOTENAME(@Seq)
                 + N' AS INT START WITH ' + CAST(@next AS NVARCHAR(12)) + N' INCREMENT BY 1;';
        EXEC (@sql);

        SET @sql = N'ALTER TABLE dbo.' + QUOTENAME(@Tbl)
                 + N' ADD CONSTRAINT ' + QUOTENAME('DF_' + @Tbl + '_' + @Col)
                 + N' DEFAULT (NEXT VALUE FOR dbo.' + QUOTENAME(@Seq) + N') FOR ' + QUOTENAME(@Col) + N';';
        EXEC (@sql);
    END;
    FETCH NEXT FROM cur INTO @Tbl, @Col, @Seq;
END;
CLOSE cur;
DEALLOCATE cur;
GO

/* Optional cleanup (only if you drop tables with DROP.SQL but keep the database):
   DROP SEQUENCE IF EXISTS seq_UserID, seq_CarID, seq_ProjectID, seq_StageID, seq_OrderID;  */
