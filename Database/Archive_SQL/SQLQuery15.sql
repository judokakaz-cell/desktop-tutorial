USE tourismagency;
GO

INSERT INTO dbo.Complaints
    (BookingID, ComplaintDate, Category, Description,
     Severity, ResponsibleEmployeeID,
     ResolutionDeadline, ClosureDate, Status)
VALUES
    (1, '2026-10-21', N'Отель',
     N'Замечания по уборке номера',
     N'Низкая', 1, '2026-10-28', '2026-10-21', N'Закрыта'),

    (2, '2026-10-21', N'Транспорт',
     N'Задержка трансфера',
     N'Средняя', 2, '2026-10-28', NULL, N'В работе'),

    (3, '2026-10-21', N'Обслуживание',
     N'Долгое ожидание ответа менеджера',
     N'Низкая', 3, '2026-10-28', NULL, N'Открыта');
GO

SELECT * FROM dbo.Complaints;
GO