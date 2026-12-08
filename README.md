================================================================
HUMAN RESOURCES DATASET ANALYSIS -- DEPI - Round 5
================================================================

OVERVIEW
--------
This project analyzes a Human Resources dataset to uncover what
drives employee satisfaction, performance, and attrition. It follows
a full analytics lifecycle: data modeling and cleaning, analysis
question design, and a Tableau dashboard with a final report and
presentation.


OBJECTIVES
----------
- Build a clean data model and a cleaned, analysis-ready HR dataset.
- Define and answer the analysis questions that matter to HR
  decision makers.
- Deliver an interactive Tableau dashboard that visualizes the
  answers to all questions.
- Deliver a final report and presentation covering analysis, model
  development, and deployment.


DATASET
-------
The dataset consists of five CSV files:

- Employee.csv:           1,470 rows, 25 columns
                          One row per employee: demographics, job,
                          compensation, hire date, attrition, tenure
- PerformanceRating.csv:  6,709 rows, 11 columns
                          One row per performance review: satisfaction
                          scores, training, work-life balance, self and
                          manager ratings
- EducationLevel.csv:     5 rows  - education code and label
- RatingLevel.csv:        5 rows  - rating code and label
- SatisfiedLevel.csv:     5 rows  - satisfaction code and label

Key facts:
- Hire dates: 2012 to 2022. Review dates: 2013 to 2022.
- 1,280 of the 1,470 employees have at least one performance review.
- Attrition: 237 employees (16.1%) left; 1,233 did not.
- Departments: Technology, Sales, Human Resources.
- No missing values or duplicate rows in the raw files.



DATA MODEL
----------
Dimensional model with three fact tables and several dimensions:

- Fact_PerformanceRating:    performance and satisfaction observations
- Fact_Employee:             employee master data
- Fact_EmployeeSatisfaction: an intermediary table that links each review to its satisfaction
                             scores (one row per satisfaction type)
- Dim_HireDate:              hire-date calendar
- Dim_ReviewDate:            review-date calendar
- Dim_EducationLevel:        education code and label lookup
- Dim_RatingLevel:           rating code and label lookup
- Dim_SatisfiedLevel:        satisfaction code and label lookup
  
The ERD is available in the repo


TOOLS
-----
- Python (pandas, NumPy, seaborn) and Jupyter Notebook
- SQL
- Tableau
- MS PowerPoint
- GitHub



TEAM Members
----
- Hazem       - Project lead, data cleaning
- Eyad        - Data analysis (EDA)
- Ahmed       - Business question answering (SQL), Data Modeling
- Rehab       - Data visualization (Tableau dashboard)
- Omnia       - Data modeling
