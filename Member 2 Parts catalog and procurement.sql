USE PerformanceGarageDB;
GO

CREATE TABLE USER_ACCOUNT (
    UserID       INT PRIMARY KEY,
    Username     VARCHAR(50) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    Email        VARCHAR(150) NOT NULL UNIQUE,
    FullName     VARCHAR(120) NOT NULL,
    Phone        VARCHAR(30),
    Address      VARCHAR(255),
    Role         VARCHAR(30) NOT NULL,
    IsActive     BIT NOT NULL DEFAULT 1,
    CreatedAt    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,)
    GO
CREATE TABLE STAFF_PROFILE (
    UserID     INT PRIMARY KEY,
    Specialty  VARCHAR(100) NOT NULL,
    SkillLevel VARCHAR(50) NOT NULL,
    HourlyRate DECIMAL(10, 2) NOT NULL CHECK (HourlyRate >= 0),
    HireDate   DATE NOT NULL,
    CONSTRAINT fk_staff_profile_user
        FOREIGN KEY (UserID) REFERENCES USER_ACCOUNT(UserID))
GO

CREATE TABLE CUSTOMER_CAR (
    CarID        INT PRIMARY KEY,
    OwnerID      INT NOT NULL,
    Brand        VARCHAR(60) NOT NULL,
    Model        VARCHAR(60) NOT NULL,
    Year         INT NOT NULL CHECK (Year >= 1886),
    LicensePlate VARCHAR(30) NOT NULL UNIQUE,
    VIN          VARCHAR(30) NOT NULL UNIQUE,
    FuelType     VARCHAR(30) NOT NULL,
    Color        VARCHAR(40),
    CONSTRAINT fk_customer_car_owner
        FOREIGN KEY (OwnerID) REFERENCES USER_ACCOUNT(UserID))
GO

CREATE TABLE UPGRADE_PROJECT (
    ProjectID            INT PRIMARY KEY,
    CarID                INT NOT NULL,
    ManagerID            INT NOT NULL,
    Title                VARCHAR(150) NOT NULL,
    GoalDescription      VARCHAR(500),
    RequestDate          DATE NOT NULL,
    StartDate            DATE,
    TargetCompletionDate DATE,
    ActualCompletionDate DATE,
    Status               VARCHAR(40) NOT NULL,
    TotalEstimate        DECIMAL(12, 2) CHECK (TotalEstimate >= 0),
    FinalCheckResult     VARCHAR(50),
    FinalCheckDate       DATE,
    FinalCheckNotes      VARCHAR(500),
    CONSTRAINT fk_upgrade_project_car
        FOREIGN KEY (CarID) REFERENCES CUSTOMER_CAR(CarID),
    CONSTRAINT fk_upgrade_project_manager
        FOREIGN KEY (ManagerID) REFERENCES USER_ACCOUNT(UserID))
GO


CREATE TABLE PROJECT_STAGE (
    StageID            INT PRIMARY KEY,
    ProjectID          INT NOT NULL,
    StageNumber        INT NOT NULL CHECK (StageNumber > 0),
    StageName          VARCHAR(120) NOT NULL,
    Description        VARCHAR(500),
    EstimatedCost      DECIMAL(12, 2) CHECK (EstimatedCost >= 0),
    QuoteStatus        VARCHAR(40),
    QuoteDecisionDate  DATE,
    Status             VARCHAR(40) NOT NULL,
    StartDate          DATE,
    EndDate            DATE,
    AssignedMechanicID INT NULL,
    AssignedEngineerID INT NULL,
    CONSTRAINT uq_project_stage_number
        UNIQUE (ProjectID, StageNumber),
    CONSTRAINT fk_project_stage_project
        FOREIGN KEY (ProjectID) REFERENCES UPGRADE_PROJECT(ProjectID),
    CONSTRAINT fk_project_stage_mechanic
        FOREIGN KEY (AssignedMechanicID) REFERENCES USER_ACCOUNT(UserID),
    CONSTRAINT fk_project_stage_engineer
        FOREIGN KEY (AssignedEngineerID) REFERENCES USER_ACCOUNT(UserID)
)
GO