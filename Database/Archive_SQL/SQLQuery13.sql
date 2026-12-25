USE tourismagency;
GO

INSERT INTO dbo.Reviews
    (BookingID, ReviewDate, Rating, Recommends, Comments)
VALUES
    (1, '2026-10-21', 5, 1, N'Отличный отдых, всё понравилось'),
    (2, '2026-10-21', 4, 1, N'Хороший отель и обслуживание'),
    (3, '2026-10-21', 3, 0, N'Есть замечания по организации');

GO

SELECT * FROM dbo.Reviews;