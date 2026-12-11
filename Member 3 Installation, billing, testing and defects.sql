USE PerformanceGarageDB;
GO

IF OBJECT_ID('dbo.INSTALLED_PART', 'U') IS NULL
BEGIN
    CREATE TABLE INSTALLED_PART (
        InstallID          INT IDENTITY(1,1) PRIMARY KEY,
        StageID            INT NOT NULL,
        PartID             INT NOT NULL,
        QuantityUsed       INT NOT NULL CHECK (QuantityUsed > 0),
        HoursSpent         DECIMAL(6,2) NOT NULL DEFAULT 0 CHECK (HoursSpent >= 0),
        InstallationDate   DATE NOT NULL DEFAULT CAST(SYSDATETIME() AS DATE),
        UnitPriceAtInstall DECIMAL(12,2) NOT NULL CHECK (UnitPriceAtInstall >= 0),
        CONSTRAINT UQ_Stage_Part UNIQUE (StageID, PartID),
        CONSTRAINT FK_InstalledPart_Stage FOREIGN KEY (StageID) REFERENCES PROJECT_STAGE(StageID),
        CONSTRAINT FK_InstalledPart_Part FOREIGN KEY (PartID) REFERENCES CAR_PART(PartID)
    );
END;
GO

IF OBJECT_ID('dbo.SPEED_TEST_RUN', 'U') IS NULL
BEGIN
    CREATE TABLE SPEED_TEST_RUN (
        TestID            INT IDENTITY(1,1) PRIMARY KEY,
        ProjectID         INT NOT NULL,
        EngineerID        INT NOT NULL,
        TestType          NVARCHAR(30) NOT NULL,
        TestDate          DATE NOT NULL DEFAULT CAST(SYSDATETIME() AS DATE),
        Horsepower        INT NULL CHECK (Horsepower IS NULL OR Horsepower >= 0),
        TopSpeedKmh       DECIMAL(6,2) NULL CHECK (TopSpeedKmh IS NULL OR TopSpeedKmh >= 0),
        TorqueNm          INT NULL CHECK (TorqueNm IS NULL OR TorqueNm >= 0),
        SafetyCheckPassed BIT NOT NULL DEFAULT 0,
        Notes             NVARCHAR(MAX),
        CONSTRAINT FK_SpeedTest_Project FOREIGN KEY (ProjectID) REFERENCES UPGRADE_PROJECT(ProjectID),
        CONSTRAINT FK_SpeedTest_Engineer FOREIGN KEY (EngineerID) REFERENCES USER_ACCOUNT(UserID)
    );
END;
GO

IF OBJECT_ID('dbo.SOFTWARE_TUNE_FILE', 'U') IS NULL
BEGIN
    CREATE TABLE SOFTWARE_TUNE_FILE (
        TuneID        INT IDENTITY(1,1) PRIMARY KEY,
        ProjectID     INT NOT NULL,
        EngineerID    INT NOT NULL,
        ProfileName   NVARCHAR(100) NOT NULL,
        VersionNumber NVARCHAR(30) NOT NULL,
        FileBlobURL   NVARCHAR(500) NOT NULL,
        Description   NVARCHAR(MAX),
        UploadDate    DATE NOT NULL DEFAULT CAST(SYSDATETIME() AS DATE),
        IsActive      BIT NOT NULL DEFAULT 1,
        Notes         NVARCHAR(MAX),
        CONSTRAINT UQ_TuneFile_Project_Version UNIQUE (ProjectID, VersionNumber),
        CONSTRAINT FK_TuneFile_Project FOREIGN KEY (ProjectID) REFERENCES UPGRADE_PROJECT(ProjectID),
        CONSTRAINT FK_TuneFile_Engineer FOREIGN KEY (EngineerID) REFERENCES USER_ACCOUNT(UserID)
    );
END;
GO

IF OBJECT_ID('dbo.DEFECT_REPORT', 'U') IS NULL
BEGIN
    CREATE TABLE DEFECT_REPORT (
        ReportID        INT IDENTITY(1,1) PRIMARY KEY,
        ReporterID      INT NOT NULL,
        ProjectID       INT NOT NULL,
        InstallID       INT NULL,
        ReportDate      DATE NOT NULL DEFAULT CAST(SYSDATETIME() AS DATE),
        IssueType       NVARCHAR(60) NOT NULL,
        Description     NVARCHAR(MAX) NOT NULL,
        Status          NVARCHAR(30) NOT NULL DEFAULT 'Open',
        ResolvedDate    DATE NULL,
        ResolutionNotes NVARCHAR(MAX) NULL,
        CONSTRAINT FK_Defect_Reporter FOREIGN KEY (ReporterID) REFERENCES USER_ACCOUNT(UserID),
        CONSTRAINT FK_Defect_Project FOREIGN KEY (ProjectID) REFERENCES UPGRADE_PROJECT(ProjectID),
        CONSTRAINT FK_Defect_InstalledPart FOREIGN KEY (InstallID) REFERENCES INSTALLED_PART(InstallID),
        CONSTRAINT CHK_Defect_ResolvedDate CHECK (ResolvedDate IS NULL OR ResolvedDate >= ReportDate)
    );
END;
GO

IF OBJECT_ID('dbo.DEFECT_STATUS_HISTORY', 'U') IS NULL
BEGIN
    CREATE TABLE DEFECT_STATUS_HISTORY (
        HistoryID  INT IDENTITY(1,1) PRIMARY KEY,
        ReportID   INT NOT NULL,
        ChangedBy  INT NOT NULL,
        OldStatus  NVARCHAR(30) NULL,
        NewStatus  NVARCHAR(30) NOT NULL,
        ChangedAt  DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
        Note       NVARCHAR(MAX),
        CONSTRAINT FK_History_Defect FOREIGN KEY (ReportID) REFERENCES DEFECT_REPORT(ReportID) ON DELETE CASCADE,
        CONSTRAINT FK_History_User FOREIGN KEY (ChangedBy) REFERENCES USER_ACCOUNT(UserID)
    );
END;
GO
USE PerformanceGarageDB;
GO
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO