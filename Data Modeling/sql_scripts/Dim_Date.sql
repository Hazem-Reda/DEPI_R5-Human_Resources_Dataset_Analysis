
CREATE TABLE dbo.Dim_Date (
    [Date] DATE PRIMARY KEY,
    [Year] INT NOT NULL,
    MonthNumber INT NOT NULL,
    MonthName VARCHAR(20) NOT NULL,
    MonthShort VARCHAR(10) NOT NULL,
    QuarterNumber INT NOT NULL,
    QuarterName VARCHAR(10) NOT NULL,
    [Day] INT NOT NULL,
    DayName VARCHAR(20) NOT NULL,
    DayShort VARCHAR(10) NOT NULL,
    YearMonth VARCHAR(10) NOT NULL,
    DateKey INT NOT NULL,
    StartOfWeek DATE NOT NULL,
    [AgeInDays] INT NOT NULL
);

DECLARE @StartDate DATE = '2012-01-01';
DECLARE @EndDate DATE = '2022-12-31';

WHILE @StartDate <= @EndDate
BEGIN
    INSERT INTO dbo.Dim_Date (
        [Date],
        [Year],
        MonthNumber,
        MonthName,
        MonthShort,
        QuarterNumber,
        QuarterName,
        [Day],
        DayName,
        DayShort,
        YearMonth,
        DateKey,
        StartOfWeek,
        [AgeInDays]
    )
    VALUES (
        @StartDate,
        YEAR(@StartDate),
        MONTH(@StartDate),
        DATENAME(MONTH, @StartDate),
        LEFT(DATENAME(MONTH, @StartDate), 3),
        DATEPART(QUARTER, @StartDate),
        'Q' + CAST(DATEPART(QUARTER, @StartDate) AS VARCHAR(1)),
        DAY(@StartDate),
        DATENAME(WEEKDAY, @StartDate),
        LEFT(DATENAME(WEEKDAY, @StartDate), 3),
        FORMAT(@StartDate, 'yyyy-MM'),
        CAST(FORMAT(@StartDate, 'yyyyMMdd') AS INT),
        DATEADD(DAY, 1 - DATEPART(WEEKDAY, @StartDate), @StartDate),
        DATEDIFF(DAY, @StartDate, GETDATE())
    );

    SET @StartDate = DATEADD(DAY, 1, @StartDate);
END;