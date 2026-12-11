



USE PerformanceGarageDB;
GO
DROP TABLE IF EXISTS DEFECT_STATUS_HISTORY;
DROP TABLE IF EXISTS DEFECT_REPORT;
DROP TABLE IF EXISTS SOFTWARE_TUNE_FILE;
DROP TABLE IF EXISTS SPEED_TEST_RUN;
DROP TABLE IF EXISTS INSTALLED_PART;
DROP TABLE IF EXISTS STAGE_INVOICE;
DROP TABLE IF EXISTS PROJECT_STAGE;
DROP TABLE IF EXISTS UPGRADE_PROJECT;
DROP TABLE IF EXISTS CUSTOMER_CAR;
DROP TABLE IF EXISTS STAFF_PROFILE;
DROP TABLE IF EXISTS USER_ACCOUNT;
DROP TABLE IF EXISTS SUSPENSION_BODY_PART;
DROP TABLE IF EXISTS ELECTRIC_HYBRID_PART;
DROP TABLE IF EXISTS ENGINE_PART;
DROP TABLE IF EXISTS PART_ORDER;
DROP TABLE IF EXISTS CAR_PART;
DROP TABLE IF EXISTS PART_SUPPLIER;
GO


CREATE TABLE PART_SUPPLIER (
    SupplierID    INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName  NVARCHAR(150) NOT NULL,
    ContactPerson NVARCHAR(120),
    Phone         NVARCHAR(30),
    Email         NVARCHAR(150),
    Address       NVARCHAR(255),
    LeadTimeDays  INT CHECK (LeadTimeDays >= 0)
);
GO

CREATE TABLE CAR_PART (
    PartID        INT IDENTITY(1,1) PRIMARY KEY,
    SupplierID    INT NOT NULL,
    PartName      NVARCHAR(150) NOT NULL,
    PartNumber    NVARCHAR(150) NOT NULL UNIQUE,
    Brand         NVARCHAR(100),
    PartType      NVARCHAR(50),
    Description   NVARCHAR(MAX),
    StockQuantity INT NOT NULL DEFAULT 0 CHECK (StockQuantity >= 0),
    ReorderLevel  INT NOT NULL DEFAULT 0 CHECK (ReorderLevel >= 0),
    UnitCost      DECIMAL(10,2) NOT NULL CHECK (UnitCost >= 0),
    CONSTRAINT fk_car_part_supplier
        FOREIGN KEY (SupplierID) REFERENCES PART_SUPPLIER(SupplierID)
);
GO

CREATE TABLE PART_ORDER (
    OrderID     INT IDENTITY(1,1) PRIMARY KEY,
    SupplierID  INT NOT NULL,
    PartID      INT NOT NULL,
    OrderDate   DATE NOT NULL,
    Quantity    INT NOT NULL CHECK (Quantity > 0),
    UnitCost    DECIMAL(10,2) NOT NULL CHECK (UnitCost >= 0),
    OrderStatus NVARCHAR(40) NOT NULL DEFAULT 'Pending'
        CHECK (OrderStatus IN ('Pending', 'Shipped', 'Delivered', 'Cancelled')),
    CONSTRAINT fk_part_order_supplier
        FOREIGN KEY (SupplierID) REFERENCES PART_SUPPLIER(SupplierID),
    CONSTRAINT fk_part_order_part
        FOREIGN KEY (PartID) REFERENCES CAR_PART(PartID)
);
GO

CREATE TABLE ENGINE_PART (
PartID INT PRIMARY KEY,
PartCategory NVARCHAR(20) NOT NULL,
Compatible_Engine NVARCHAR(20) NOT NULL,
HorsePowerBoostRating DECIMAL  (6,2) NOT NULL CHECK (HorsepowerBoostRating >= 0),
FuelTypeCompatibility NVARCHAR(30) CHECK (FuelTypeCompatibility IN
        ('Petrol','Diesel','Hybrid','Electric','All','Non-Compatible')),
    CONSTRAINT fk_engine_part_car_part
        FOREIGN KEY (PartID) REFERENCES CAR_PART(PartID)

);
GO
CREATE TABLE ELECTRIC_HYBRID_PART (
    PartID          INT PRIMARY KEY,
    ComponentType   NVARCHAR(50) NOT NULL,
    VoltageCapacity DECIMAL(8,2) NOT NULL CHECK (VoltageCapacity >= 0),
    BatteryKWh      DECIMAL(8,2) NOT NULL CHECK (BatteryKWh >= 0),
    RangeGainKm     DECIMAL(8,2) NOT NULL CHECK (RangeGainKm >= 0),
    CONSTRAINT fk_electric_hybrid_part_car_part
        FOREIGN KEY (PartID) REFERENCES CAR_PART(PartID)
);

GO
CREATE TABLE SUSPENSION_BODY_PART (
    PartID        INT PRIMARY KEY,
    ComponentType NVARCHAR(50) NOT NULL,
    LoadRatingKg  DECIMAL(8,2) NOT NULL CHECK (LoadRatingKg >= 0),
    WeightKg      DECIMAL(8,2) NOT NULL CHECK (WeightKg >= 0),
    MaterialType  NVARCHAR(50) NOT NULL,
    CONSTRAINT fk_suspension_body_part_car_part
        FOREIGN KEY (PartID) REFERENCES CAR_PART(PartID)
);
GO


