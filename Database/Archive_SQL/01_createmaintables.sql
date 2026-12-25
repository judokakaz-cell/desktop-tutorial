USE [TourismAgency];
GO

CREATE TABLE dbo.Clients (
    ClientID INT IDENTITY(1,1) PRIMARY KEY,
    ClientCode NVARCHAR(30) NOT NULL UNIQUE,
    FullName NVARCHAR(200) NOT NULL,
    Phone NVARCHAR(30),
    Email NVARCHAR(150),
    RegistrationDate DATE NOT NULL DEFAULT GETDATE(),
    Notes NVARCHAR(500),
    IsActive BIT NOT NULL DEFAULT 1
);
GO

CREATE TABLE dbo.Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    PersonnelNumber NVARCHAR(30) NOT NULL UNIQUE,
    FullName NVARCHAR(200) NOT NULL,
    PositionName NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(30),
    Email NVARCHAR(150),
    HireDate DATE NOT NULL DEFAULT GETDATE(),
    IsActive BIT NOT NULL DEFAULT 1
);
GO

CREATE TABLE dbo.TourOperators (
    OperatorID INT IDENTITY(1,1) PRIMARY KEY,
    RegistrationCode NVARCHAR(50) NOT NULL UNIQUE,
    OperatorName NVARCHAR(200) NOT NULL,
    Phone NVARCHAR(30),
    Email NVARCHAR(150),
    Website NVARCHAR(200),
    IsActive BIT NOT NULL DEFAULT 1
);
GO

CREATE TABLE dbo.Destinations (
    DestinationID INT IDENTITY(1,1) PRIMARY KEY,
    Country NVARCHAR(100) NOT NULL,
    City NVARCHAR(100) NOT NULL,
    Region NVARCHAR(100),
    Description NVARCHAR(500)
);
GO

CREATE TABLE dbo.Hotels (
    HotelID INT IDENTITY(1,1) PRIMARY KEY,
    DestinationID INT NOT NULL,
    HotelName NVARCHAR(200) NOT NULL,
    Stars INT CHECK (Stars BETWEEN 1 AND 5),
    Address NVARCHAR(300),
    MealPlan NVARCHAR(50),
    Description NVARCHAR(500),
    IsActive BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (DestinationID)
        REFERENCES dbo.Destinations(DestinationID)
);
GO

SELECT N'Первые 5 таблиц: код подготовлен' AS Result;
GO