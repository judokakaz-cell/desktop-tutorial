SELECT
    ClientCode,
    COUNT(*) AS DuplicateCount
FROM dbo.Clients
GROUP BY ClientCode
HAVING COUNT(*) > 1;