USE tourismagency;
GO

INSERT INTO dbo.Payments
    (BookingID, PaymentDate, Amount, PaymentMethod,
     Status, Comments)
VALUES
    (1, '2026-10-21', 85000, N'Банковская карта', N'Оплачен', N'Тестовый платёж 1'),
    (2, '2026-10-21', 95000, N'Банковская карта', N'Оплачен', N'Тестовый платёж 2'),
    (3, '2026-10-21', 50000, N'Банковский перевод', N'Частично оплачен', N'Предоплата');

GO

SELECT * FROM dbo.Payments;