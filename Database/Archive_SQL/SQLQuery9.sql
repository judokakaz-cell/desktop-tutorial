USE tourismagency;
GO

INSERT INTO dbo.BookingTourists
    (BookingID, TouristID, IsPrimaryTourist)
VALUES
    (1, 1, 1),
    (2, 2, 1),
    (3, 3, 1);
GO

SELECT * FROM dbo.BookingTourists;