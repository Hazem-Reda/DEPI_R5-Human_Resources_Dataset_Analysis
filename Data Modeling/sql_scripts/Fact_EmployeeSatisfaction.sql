
CREATE TABLE dbo.Fact_EmployeeSatisfaction (
    EmpSatisfactionID INT IDENTITY(1,1) PRIMARY KEY,
    PerformanceID VARCHAR(20) NOT NULL,
    EmployeeID VARCHAR(20) NOT NULL,
    SatisfactionType VARCHAR(50) NOT NULL,
    SatisfactionID INT NOT NULL
);

INSERT INTO dbo.Fact_EmployeeSatisfaction (PerformanceID, EmployeeID, SatisfactionType, SatisfactionID)
SELECT
    PerformanceID,
    EmployeeID,
    SatisfactionType,
    SatisfactionID
FROM
    (SELECT
        PerformanceID,
        EmployeeID,
        EnvironmentSatisfaction,
        JobSatisfaction,
        RelationshipSatisfaction,
        WorkLifeBalance
     FROM dbo.Fact_PerformanceRating) AS SourceTable
UNPIVOT
    (SatisfactionID FOR SatisfactionType IN
        (EnvironmentSatisfaction, JobSatisfaction, RelationshipSatisfaction, WorkLifeBalance)
    ) AS UnpivotedTable;