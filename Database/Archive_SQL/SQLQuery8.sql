USE tourismagency;
GO

INSERT INTO dbo.Bookings
    (BookingNumber, BookingDate, ClientID, DepartureID,
     EmployeeID, TouristCount, Discount, TourCost, Status, Comments)
VALUES
    (N'BK-2027-001', '2026-10-21', 1, 1, 1, 1, 0, 85000, N'Подтверждена', N'Тестовое бронирование 1'),
    (N'BK-2027-002', '2026-10-21', 2, 2, 2, 1, 0, 95000, N'Подтверждена', N'Тестовое бронирование 2'),
    (N'BK-2027-003', '2026-10-21', 3, 3, 3, 1, 0, 125000, N'Новая', N'Тестовое бронирование 3');
GO

SELECT * FROM dbo.Bookings;