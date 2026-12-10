CREATE TABLE dbo.Dim_Rating (
    RatingEntryID INT IDENTITY(1,1) PRIMARY KEY,
    PerformanceID VARCHAR(20) NOT NULL,
    EmployeeID VARCHAR(20) NOT NULL,
    RatingType VARCHAR(50) NOT NULL,
    RatingID INT NOT NULL
);

INSERT INTO dbo.Dim_Rating (PerformanceID, EmployeeID, RatingType, RatingID)
SELECT
    PerformanceID,
    EmployeeID,
    RatingType,
    RatingID
FROM
    (SELECT
        PerformanceID,
        EmployeeID,
        SelfRating,
        ManagerRating
     FROM dbo.Fact_PerformanceRating) AS SourceTable
UNPIVOT
    (RatingID FOR RatingType IN
        (SelfRating, ManagerRating)
    ) AS UnpivotedTable;