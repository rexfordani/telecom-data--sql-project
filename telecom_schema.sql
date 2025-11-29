
CREATE DATABASE IF NOT EXISTS TelecomDB;
USE TelecomDB;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    PhoneNumber VARCHAR(20),
    City VARCHAR(50),
    SignupDate DATE
);

CREATE TABLE Plans (
    PlanID INT PRIMARY KEY AUTO_INCREMENT,
    PlanName VARCHAR(50),
    MonthlyFee DECIMAL(10,2),
    DataLimitGB DECIMAL(10,2)
);

CREATE TABLE CustomerPlans (
    CustomerPlanID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    PlanID INT,
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (PlanID) REFERENCES Plans(PlanID)
);

CREATE TABLE CustomerUsage (
    UsageID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    UsageDate DATE,
    CallMinutes INT,
    DataUsedGB DECIMAL(5,2),
    SMSUsed INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE customerBilling (
    BillID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    BillMonth DATE,
    AmountDue DECIMAL(10,2),
    AmountPaid DECIMAL(10,2),
    PaymentDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
