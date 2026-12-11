USE PerformanceGarageDB;
GO

CREATE TABLE USER_ACCOUNT (
    UserID       INT IDENTITY(1,1) PRIMARY KEY,
    Username     NVARCHAR(50) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(255) NOT NULL,
    Email        NVARCHAR(150) NOT NULL UNIQUE,
    FullName     NVARCHAR(120) NOT NULL,
    Phone        NVARCHAR(30),
    Address      NVARCHAR(255),
    Role         NVARCHAR(30) NOT NULL
        CHECK (Role IN ('Customer', 'Mechanic', 'Engineer', 'Manager', 'Admin')),
    IsActive     BIT NOT NULL DEFAULT 1,
    CreatedAt    DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

CREATE TABLE STAFF_PROFILE (
    UserID     INT PRIMARY KEY,
    Specialty  NVARCHAR(100) NOT NULL,
    SkillLevel NVARCHAR(50) NOT NULL
        CHECK (SkillLevel IN ('Junior', 'Mid', 'Senior', 'Master')),
    HourlyRate DECIMAL(10,2) NOT NULL CHECK (HourlyRate >= 0),
    HireDate   DATE NOT NULL,
    CONSTRAINT fk_staff_profile_user
        FOREIGN KEY (UserID) REFERENCES USER_ACCOUNT(UserID)
);
GO

CREATE TABLE CUSTOMER_CAR (
    CarID        INT IDENTITY(1,1) PRIMARY KEY,
    OwnerID      INT NOT NULL,
    Brand        NVARCHAR(60) NOT NULL,
    Model        NVARCHAR(60) NOT NULL,
    Year         INT NOT NULL CHECK (Year >= 1886 AND Year <= 2030),
    LicensePlate NVARCHAR(30) NOT NULL UNIQUE,
    VIN          NVARCHAR(30) NOT NULL UNIQUE,
    FuelType     NVARCHAR(30) NOT NULL
        CHECK (FuelType IN ('Petrol', 'Diesel', 'Hybrid', 'Electric')),
    Color        NVARCHAR(40),
    CONSTRAINT fk_customer_car_owner
        FOREIGN KEY (OwnerID) REFERENCES USER_ACCOUNT(UserID)
);
GO

CREATE TABLE UPGRADE_PROJECT (
    ProjectID            INT IDENTITY(1,1) PRIMARY KEY,
    CarID                INT NOT NULL,
    ManagerID            INT NOT NULL,
    Title                NVARCHAR(150) NOT NULL,
    GoalDescription      NVARCHAR(500),
    RequestDate          DATE NOT NULL,
    StartDate            DATE NULL,
    TargetCompletionDate DATE NULL,
    ActualCompletionDate DATE NULL,
    Status               NVARCHAR(40) NOT NULL DEFAULT 'Requested'
        CHECK (Status IN ('Requested', 'Quoted', 'Approved', 'In Progress', 'Testing', 'Completed', 'Cancelled')),
    TotalEstimate        DECIMAL(12,2) CHECK (TotalEstimate >= 0),
    FinalCheckResult     NVARCHAR(50),
    FinalCheckDate       DATE NULL,
    FinalCheckNotes      NVARCHAR(500),
    CONSTRAINT chk_project_dates
        CHECK (ActualCompletionDate IS NULL OR StartDate IS NULL OR ActualCompletionDate >= StartDate),
    CONSTRAINT fk_upgrade_project_car
        FOREIGN KEY (CarID) REFERENCES CUSTOMER_CAR(CarID),
    CONSTRAINT fk_upgrade_project_manager
        FOREIGN KEY (ManagerID) REFERENCES USER_ACCOUNT(UserID)
);
GO

CREATE TABLE PROJECT_STAGE (
    StageID            INT IDENTITY(1,1) PRIMARY KEY,
    ProjectID          INT NOT NULL,
    StageNumber        INT NOT NULL CHECK (StageNumber > 0),
    StageName          NVARCHAR(120) NOT NULL,
    Description        NVARCHAR(500),
    EstimatedCost      DECIMAL(10,2) CHECK (EstimatedCost >= 0),
    QuoteStatus        NVARCHAR(40)
        CHECK (QuoteStatus IS NULL OR QuoteStatus IN ('Pending', 'Approved', 'Rejected')),
    QuoteDecisionDate  DATE NULL,
    Status             NVARCHAR(40) NOT NULL DEFAULT 'Pending'
        CHECK (Status IN ('Pending', 'In Progress', 'Completed', 'On Hold', 'Cancelled')),
    StartDate          DATE NULL,
    EndDate            DATE NULL,
    AssignedMechanicID INT NULL,
    AssignedEngineerID INT NULL,
    CONSTRAINT uq_project_stage_number
        UNIQUE (ProjectID, StageNumber),
    CONSTRAINT chk_stage_dates
        CHECK (EndDate IS NULL OR StartDate IS NULL OR EndDate >= StartDate),
    CONSTRAINT fk_project_stage_project
        FOREIGN KEY (ProjectID) REFERENCES UPGRADE_PROJECT(ProjectID),
    CONSTRAINT fk_project_stage_mechanic
        FOREIGN KEY (AssignedMechanicID) REFERENCES USER_ACCOUNT(UserID),
    CONSTRAINT fk_project_stage_engineer
        FOREIGN KEY (AssignedEngineerID) REFERENCES USER_ACCOUNT(UserID)
);
GO

CREATE TABLE STAGE_INVOICE (
    InvoiceID      INT IDENTITY(1,1) PRIMARY KEY,
    StageID        INT NOT NULL,
    IssueDate      DATE NOT NULL,
    DueDate        DATE NOT NULL,
    Subtotal       DECIMAL(12,2) NOT NULL CHECK (Subtotal >= 0),
    TaxAmount      DECIMAL(12,2) NOT NULL CHECK (TaxAmount >= 0),
    TotalAmount    AS (Subtotal + TaxAmount) PERSISTED,
    PaymentStatus  NVARCHAR(30) NOT NULL DEFAULT 'Unpaid'
        CHECK (PaymentStatus IN ('Unpaid', 'Paid', 'Overdue', 'Cancelled')),
    PaidDate       DATE NULL,
    PaymentMethod  NVARCHAR(40) NULL,
    TransactionRef NVARCHAR(100) NULL,
    CONSTRAINT chk_invoice_dates CHECK (DueDate >= IssueDate),
    CONSTRAINT fk_invoice_stage
        FOREIGN KEY (StageID) REFERENCES PROJECT_STAGE(StageID)
);
GO