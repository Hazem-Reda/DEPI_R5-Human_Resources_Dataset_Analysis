USE HR_Analytics_Model;
GO

-- 1.Dim_Rating
ALTER TABLE dbo.Dim_Rating
ADD CONSTRAINT FK_DimRating_Employee
    FOREIGN KEY (EmployeeID) REFERENCES dbo.Fact_Employee(EmployeeID);
GO

ALTER TABLE dbo.Dim_Rating
ADD CONSTRAINT FK_DimRating_Performance
    FOREIGN KEY (PerformanceID) REFERENCES dbo.Fact_PerformanceRating(PerformanceID);
GO

ALTER TABLE dbo.Dim_Rating
ADD CONSTRAINT FK_DimRating_RatingLevel
    FOREIGN KEY (RatingID) REFERENCES dbo.Dim_RatingLevel(RatingID);
GO

-- 2.Fact_Employee
ALTER TABLE dbo.Fact_Employee
ADD CONSTRAINT FK_FactEmp_Education
    FOREIGN KEY (Education) REFERENCES dbo.Dim_EducationLevel(EducationLevelID);
GO

ALTER TABLE dbo.Fact_Employee
ADD CONSTRAINT FK_FactEmp_HireDate
    FOREIGN KEY (HireDate) REFERENCES dbo.Dim_Date([Date]);
GO

-- 3.Fact_EmployeeSatisfaction
ALTER TABLE dbo.Fact_EmployeeSatisfaction
ADD CONSTRAINT FK_FactSat_Employee
    FOREIGN KEY (EmployeeID) REFERENCES dbo.Fact_Employee(EmployeeID);
GO

ALTER TABLE dbo.Fact_EmployeeSatisfaction
ADD CONSTRAINT FK_FactSat_Performance
    FOREIGN KEY (PerformanceID) REFERENCES dbo.Fact_PerformanceRating(PerformanceID);
GO

ALTER TABLE dbo.Fact_EmployeeSatisfaction
ADD CONSTRAINT FK_FactSat_SatisfiedLevel
    FOREIGN KEY (SatisfactionID) REFERENCES dbo.Dim_SatisfiedLevel(SatisfactionID);
GO

-- 4.Fact_PerformanceRating
ALTER TABLE dbo.Fact_PerformanceRating
ADD CONSTRAINT FK_FactPerf_Employee
    FOREIGN KEY (EmployeeID) REFERENCES dbo.Fact_Employee(EmployeeID);
GO

ALTER TABLE dbo.Fact_PerformanceRating
ADD CONSTRAINT FK_FactPerf_ReviewDate
    FOREIGN KEY (ReviewDate) REFERENCES dbo.Dim_Date([Date]);
GO