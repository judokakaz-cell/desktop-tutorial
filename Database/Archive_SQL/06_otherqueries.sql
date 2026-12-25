USE [TourismAgency];
GO

INSERT INTO dbo.Employees
    (PersonnelNumber, FullName, PositionName, Phone, Email)
VALUES
    (N'EMP-001', N'Анна Смирнова', N'Менеджер по туризму',
     N'+7-900-444-11-22', N'anna@example.com'),
    (N'EMP-002', N'Иван Петров', N'Старший менеджер',
     N'+7-900-555-22-33', N'ivan@example.com'),
    (N'EMP-003', N'Мария Соколова', N'Менеджер по бронированию',
     N'+7-900-666-33-44', N'maria@example.com');
GO

SELECT EmployeeID, FullName, PositionName
FROM dbo.Employees
ORDER BY EmployeeID;
GO