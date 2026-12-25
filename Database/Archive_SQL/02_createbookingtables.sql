USE [TourismAgency];
GO

CREATE TABLE dbo.Tours (
    TourID INT IDENTITY(1,1) PRIMARY KEY,
    OperatorID INT NOT NULL,
    DestinationID INT NOT NULL,
    HotelID INT NOT NULL,
    TourName NVARCHAR(200) NOT NULL,
    HolidayType NVARCHAR(100),
    Transport NVARCHAR(50),
    DurationDays INT NOT NULL CHECK (DurationDays > 0),
    BasePrice DECIMAL(12,2) NOT NULL CHECK (BasePrice >= 0),
    Description NVARCHAR(500),
    IsActive BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (OperatorID) REFERENCES dbo.TourOperators(OperatorID),
    FOREIGN KEY (DestinationID) REFERENCES dbo.Destinations(DestinationID),
    FOREIGN KEY (HotelID) REFERENCES dbo.Hotels(HotelID)
);
GO

CREATE TABLE dbo.TourDepartures (
    DepartureID INT IDENTITY(1,1) PRIMARY KEY,
    TourID INT NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    DepartureCity NVARCHAR(100) NOT NULL,
    Capacity INT NOT NULL CHECK (Capacity > 0),
    PricePerPerson DECIMAL(12,2) NOT NULL CHECK (PricePerPerson >= 0),
    Status NVARCHAR(30) NOT NULL DEFAULT N'Открыт',
    FOREIGN KEY (TourID) REFERENCES dbo.Tours(TourID),
    CHECK (EndDate >= StartDate)
);
GO

CREATE TABLE dbo.Bookings (
    BookingID INT IDENTITY(1,1) PRIMARY KEY,
    BookingNumber NVARCHAR(30) NOT NULL UNIQUE,
    BookingDate DATE NOT NULL DEFAULT GETDATE(),
    ClientID INT NOT NULL,
    DepartureID INT NOT NULL,
    EmployeeID INT NOT NULL,
    TouristCount INT NOT NULL CHECK (TouristCount > 0),
    Discount DECIMAL(5,2) NOT NULL DEFAULT 0 CHECK (Discount BETWEEN 0 AND 100),
    TourCost DECIMAL(12,2) NOT NULL CHECK (TourCost >= 0),
    Status NVARCHAR(30) NOT NULL DEFAULT N'Новая',
    Comments NVARCHAR(500),
    FOREIGN KEY (ClientID) REFERENCES dbo.Clients(ClientID),
    FOREIGN KEY (DepartureID) REFERENCES dbo.TourDepartures(DepartureID),
    FOREIGN KEY (EmployeeID) REFERENCES dbo.Employees(EmployeeID)
);
GO

CREATE TABLE dbo.Tourists (
    TouristID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(200) NOT NULL,
    BirthDate DATE NOT NULL,
    Citizenship NVARCHAR(100),
    DocumentNumber NVARCHAR(100),
    DocumentExpiry DATE,
    Phone NVARCHAR(30),
    Email NVARCHAR(150)
);
GO

CREATE UNIQUE INDEX UX_Tourists_Document
ON dbo.Tourists(DocumentNumber)
WHERE DocumentNumber IS NOT NULL;
GO

CREATE TABLE dbo.BookingTourists (
    BookingID INT NOT NULL,
    TouristID INT NOT NULL,
    IsPrimaryTourist BIT NOT NULL DEFAULT 0,
    VisaRequired BIT NOT NULL DEFAULT 0,
    DocumentStatus NVARCHAR(30) NOT NULL DEFAULT N'Не проверен',
    PRIMARY KEY (BookingID, TouristID),
    FOREIGN KEY (BookingID) REFERENCES dbo.Bookings(BookingID),
    FOREIGN KEY (TouristID) REFERENCES dbo.Tourists(TouristID)
);
GO

SELECT N'Следующие 5 таблиц: код подготовлен' AS Result;
GO