CREATE DATABASE PerformanceGarageDB;
GO


USE PerformanceGarageDB;
GO

CREATE TABLE PART_SUPPLIER(
SupplierID INT Primary key,
SupplierName VARCHAR(150) NOT NULL,
    ContactPerson  VARCHAR(120),
    Phone          VARCHAR(30),
    Email          VARCHAR(150),
    Address        VARCHAR(255),
    LeadTimeDays   INT CHECK (LeadTimeDays >= 0)
)
GO

CREATE TABLE CAR_PART(
PartID INT PRIMARY KEY,
SuplierID INT NOT NULL, 
PartName VARCHAR(150) NOT NULL,
PartNumber varchar(150)    UNIQUE NOT NULL,
Brand VARCHAR(100) ,
Parttype VARCHAR(50),
Description TEXT,
StockQuantity INT NOT NULL DEFAULT 0 CHECK (StockQuantity >=0),
ReorderLevel int NOT NULL default 0 CHECK (Reorderlevel>=0),
UnitCost       DECIMAL(5,4) NOT NULL CHECK (UnitCost >= 0.0),)
GO
CREATE TABLE PART_ORDER (
    OrderID        INT PRIMARY KEY,
    SupplierID     INT NOT NULL,
    PartID         INT NOT NULL,
    OrderDate      DATE NOT NULL,
    Quantity       INT NOT NULL CHECK (Quantity > 0),
    UnitCost       DECIMAL(10, 2) NOT NULL CHECK (UnitCost >= 0),
    OrderStatus    VARCHAR(40) NOT NULL,
    CONSTRAINT fk_part_order_supplier
        FOREIGN KEY (SupplierID) REFERENCES PART_SUPPLIER(SupplierID),
    CONSTRAINT fk_part_order_part
        FOREIGN KEY (PartID) REFERENCES CAR_PART(PartID)
);
GO

CREATE TABLE ENGINE_PART (
PartID INT PRIMARY KEY,
PartCategory varchar(20) NOT NULL,
Compatible_Engine VARCHAR(20) NOT NULL,
HorsePowerBoostRating DECIMAL  (6,2) NOT NULL CHECK (HorsepowerBoostRating >= 0),
FuelTypeCompatibility VARCHAR(30)CHECK (FuelTypeCompatibility IN (
        'Petrol',
        'Diesel',
        'Hybrid',
        'Electric',
        'All',
        'Non-Compatible'
    ))
    CONSTRAINT fk_engine_part_car_part
        FOREIGN KEY (PartID) REFERENCES CAR_PART(PartID)

);
GO
CREATE TABLE ELECTRIC_HYBRID_PART (
    PartID          INT PRIMARY KEY,
    ComponentType   VARCHAR(50) NOT NULL,
    VoltageCapacity DECIMAL(8, 2) NOT NULL CHECK (VoltageCapacity >= 0),
    BatteryKWh      DECIMAL(8, 2) NOT NULL CHECK (BatteryKWh >= 0),
    RangeGainKm     DECIMAL(8, 2) NOT NULL CHECK (RangeGainKm >= 0),
    CONSTRAINT fk_electric_hybrid_part_car_part
        FOREIGN KEY (PartID) REFERENCES CAR_PART(PartID)
);
GO
CREATE TABLE SUSPENSION_BODY_PART (
    PartID        INT PRIMARY KEY,
    ComponentType VARCHAR(50) NOT NULL,
    LoadRatingKg  DECIMAL(8, 2) NOT NULL CHECK (LoadRatingKg >= 0),
    WeightKg      DECIMAL(8, 2) NOT NULL CHECK (WeightKg >= 0),
    MaterialType  VARCHAR(50) NOT NULL,
    CONSTRAINT fk_suspension_body_part_car_part
        FOREIGN KEY (PartID) REFERENCES CAR_PART(PartID)
);
GO