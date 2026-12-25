USE [TourismAgency];
GO

SELECT
    t.name AS Таблица,
    SUM(p.rows) AS КоличествоЗаписей
FROM sys.tables t
LEFT JOIN sys.partitions p
    ON t.object_id = p.object_id
    AND p.index_id IN (0, 1)
GROUP BY t.name
ORDER BY t.name;
GO