SELECT
    name,
    create_date,
    modify_date
FROM sys.procedures
WHERE name = N'usp_ОформитьБронированиеТура';