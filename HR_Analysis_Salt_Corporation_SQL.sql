USE salt_corporation;
SELECT * FROM hr_data LIMIT 10;
SHOW COLUMNS FROM hr_data;

-- CHAPTER 1
-- Q1: How many employees work in each department?
SELECT Department, COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Department
ORDER BY Total_Employees DESC;

/* 
Q2:  What is the gender Distribution
Shows the split between male and female employees
including percentage of total workforce
*/
SELECT Gender, COUNT(*) AS Total,
ROUND(COUNT(*) * 100.0 / 1000, 1) AS Percentage
FROM hr_data
GROUP BY Gender;

-- Q3: Average age of employees
SELECT ROUND(AVG(Age), 1) AS Average_Age,
MIN(Age) AS Youngest,
MAX(Age) AS Oldest
FROM hr_data;

-- Q4: Average years of service
SELECT ROUND(AVG(Years_of_Service), 1) AS Avg_Years,
MIN(Years_of_Service) AS Min_Years,
MAX(Years_of_Service) AS Max_Years
FROM hr_data;

-- Q5: Which positions are most common?
SELECT Position, COUNT(*) AS Total
FROM hr_data
GROUP BY Position
ORDER BY Total DESC;

-- Q6: How many employees started each year?
SELECT YEAR(Joining_Date) AS Year_Joined,
COUNT(*) AS Total_Hired
FROM hr_data
GROUP BY YEAR(Joining_Date)
ORDER BY Year_Joined;

-- Q6: Employees hired per year
SELECT 
    RIGHT(Joining_Date, 4) AS Year_Joined,
    COUNT(*) AS Total_Hired
FROM hr_data
GROUP BY RIGHT(Joining_Date, 4)
ORDER BY Year_Joined;

-- Q6: Employees hired per year
SELECT 
    YEAR(DATE_ADD('1899-12-30', INTERVAL Joining_Date DAY)) AS Year_Joined,
    COUNT(*) AS Total_Hired
FROM hr_data
GROUP BY YEAR(DATE_ADD('1899-12-30', INTERVAL Joining_Date DAY))
ORDER BY Year_Joined;

-- ============================================
-- SALT CORPORATION HR ANALYSIS
-- Author: [Your Name]
-- Date: March 2026
-- Tool: MySQL Workbench 8.0
-- ============================================

USE salt_corporation;

-- ============================================
-- CHAPTER 1: WHO ARE OUR EMPLOYEES?
-- Goal: Understand the workforce composition
-- ============================================

-- Q1: How many employees work in each department?
-- Finding: Finance is the largest dept (218), Marketing the smallest (187)
SELECT Department, COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Department
ORDER BY Total_Employees DESC;

-- Q2: What is the gender distribution?
-- Finding: Fairly balanced — Male(335), Female(313), Other(352)
SELECT Gender, COUNT(*) AS Total,
ROUND(COUNT(*) * 100.0 / 1000, 1) AS Percentage
FROM hr_data
GROUP BY Gender;

-- Q3: How old are employees on average?
-- Finding: Avg age is 36.1 years, ranging from 24 to 61
SELECT ROUND(AVG(Age), 1) AS Average_Age,
MIN(Age) AS Youngest,
MAX(Age) AS Oldest
FROM hr_data;

-- Q4: How long do employees typically stay?
-- Finding: Avg tenure is only 4.5 years — indicates retention challenges
SELECT ROUND(AVG(Years_of_Service), 1) AS Avg_Years,
MIN(Years_of_Service) AS Min_Years,
MAX(Years_of_Service) AS Max_Years
FROM hr_data;

-- Q5: Which positions are most common?
-- Finding: Assistants(214) most common, Managers(186) least common
SELECT Position, COUNT(*) AS Total
FROM hr_data
GROUP BY Position
ORDER BY Total DESC;

-- Q6: How many employees were hired each year?
-- Finding: Hiring peaked in 2020 (232 employees)
SELECT 
    YEAR(DATE_ADD('1899-12-30', INTERVAL Joining_Date DAY)) AS Year_Joined,
    COUNT(*) AS Total_Hired
FROM hr_data
GROUP BY YEAR(DATE_ADD('1899-12-30', INTERVAL Joining_Date DAY))
ORDER BY Year_Joined;

-- ============================================
-- CHAPTER 1 SUMMARY:
-- * 1,000 employees across 5 departments
-- * Balanced gender distribution
-- * Young workforce with average age of 36
-- * Short average tenure of 4.5 years
-- * Assistants are the most common role
-- * Hiring has grown each year peaking in 2020
-- ============================================

-- CHAPTER 2
-- Q1: What is the average salary in the company?
SELECT 
    ROUND(AVG(Salary), 0) AS Average_Salary,
    MIN(Salary) AS Lowest_Salary,
    MAX(Salary) AS Highest_Salary
FROM hr_data;

-- Q2: Average salary per department
SELECT Department,
    ROUND(AVG(Salary), 0) AS Average_Salary
FROM hr_data
GROUP BY Department
ORDER BY Average_Salary DESC;

-- Q3: Average salary by performance score
SELECT Performance_Score,
    ROUND(AVG(Salary), 0) AS Average_Salary,
    COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Performance_Score
ORDER BY Average_Salary DESC;

-- Check performance score values
SELECT DISTINCT Performance_Score
FROM hr_data
ORDER BY Performance_Score;

-- Q16: Do high performers earn more?
SELECT 
    CASE 
        WHEN Performance_Score >= 80 THEN 'A - High Performer'
        WHEN Performance_Score >= 60 THEN 'B - Good Performer'
        WHEN Performance_Score >= 40 THEN 'C - Average Performer'
        WHEN Performance_Score >= 20 THEN 'D - Below Average'
        ELSE 'F - Low Performer'
    END AS Performance_Band,
    ROUND(AVG(Salary), 0) AS Average_Salary,
    COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Performance_Band
ORDER BY Average_Salary DESC;

-- Q4: Average salary by gender
SELECT Gender,
    ROUND(AVG(Salary), 0) AS Average_Salary,
    COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Gender
ORDER BY Average_Salary DESC;

-- ============================================
-- CHAPTER 2: COMPENSATION & FAIRNESS
-- Goal: Understand salary distribution and equity
-- ============================================

-- Q1: Overall average salary
-- Finding: Average salary is ~60,197 ranging from 50,000 to 70,000
SELECT 
    ROUND(AVG(Salary), 0) AS Average_Salary,
    MIN(Salary) AS Lowest_Salary,
    MAX(Salary) AS Highest_Salary
FROM hr_data;

-- Q2: Which department has the highest salaries?
-- Finding: Sales highest (60,993), IT lowest (59,713) — very small difference
SELECT Department,
    ROUND(AVG(Salary), 0) AS Average_Salary
FROM hr_data
GROUP BY Department
ORDER BY Average_Salary DESC;

-- Q3: Do high performers earn more?
-- Finding: Salary compression detected! Only 787 difference between 
-- highest and lowest performing groups — serious retention risk!
SELECT 
    CASE 
        WHEN Performance_Score >= 80 THEN 'A - High Performer'
        WHEN Performance_Score >= 60 THEN 'B - Good Performer'
        WHEN Performance_Score >= 40 THEN 'C - Average Performer'
        WHEN Performance_Score >= 20 THEN 'D - Below Average'
        ELSE 'F - Low Performer'
    END AS Performance_Band,
    ROUND(AVG(Salary), 0) AS Average_Salary,
    COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Performance_Band
ORDER BY Average_Salary DESC;

-- Q4: Gender pay gap analysis
-- Finding: Minimal gap — Female(60,646), Other(60,067), Male(59,956)
-- Difference of only 690 between highest and lowest — relatively fair!
SELECT Gender,
    ROUND(AVG(Salary), 0) AS Average_Salary,
    COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Gender
ORDER BY Average_Salary DESC;

-- ============================================
-- CHAPTER 2 SUMMARY:
-- * Average salary is ~60,197
-- * Sales dept pays highest, IT pays lowest
-- * Salary compression detected — high performers
--   earn almost the same as low performers
-- * Gender pay gap is minimal — relatively fair
-- * Compensation structure needs urgent review
-- ============================================

-- CHAPTER 3
-- Q1: Overall job satisfaction distribution
SELECT Job_Satisfaction,
    COUNT(*) AS Total_Employees,
    ROUND(COUNT(*) * 100.0 / 1000, 1) AS Percentage
FROM hr_data
GROUP BY Job_Satisfaction
ORDER BY Job_Satisfaction;

-- Q2: Average job satisfaction by department
SELECT Department,
    ROUND(AVG(Job_Satisfaction), 2) AS Avg_Satisfaction,
    COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Department
ORDER BY Avg_Satisfaction DESC;

-- Q3: Job satisfaction by employment status
SELECT Employment_Status,
    ROUND(AVG(Job_Satisfaction), 2) AS Avg_Satisfaction,
    COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Employment_Status
ORDER BY Avg_Satisfaction DESC;

-- ============================================
-- CHAPTER 3: SATISFACTION & ENGAGEMENT
-- Goal: Understand employee happiness levels
-- ============================================

-- Q6: Overall job satisfaction distribution
-- Finding: 43.2% dissatisfied, only 38.6% satisfied — company wide crisis!
SELECT Job_Satisfaction,
    COUNT(*) AS Total_Employees,
    ROUND(COUNT(*) * 100.0 / 1000, 1) AS Percentage
FROM hr_data
GROUP BY Job_Satisfaction
ORDER BY Job_Satisfaction;

-- Q19: Which department has the best satisfaction?
-- Finding: Marketing highest (3.01), Finance lowest (2.72)
-- Finance also has highest attrition — strong connection!
SELECT Department,
    ROUND(AVG(Job_Satisfaction), 2) AS Avg_Satisfaction,
    COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Department
ORDER BY Avg_Satisfaction DESC;

-- Q20: Satisfaction by employment type
-- Finding: No meaningful difference across employment types
-- Dissatisfaction is a company wide issue not role specific
SELECT Employment_Status,
    ROUND(AVG(Job_Satisfaction), 2) AS Avg_Satisfaction,
    COUNT(*) AS Total_Employees
FROM hr_data
GROUP BY Employment_Status
ORDER BY Avg_Satisfaction DESC;

-- ============================================
-- CHAPTER 3 SUMMARY:
-- * 43.2% of employees are dissatisfied
-- * Only 38.6% are satisfied or very satisfied
-- * Finance dept has lowest satisfaction (2.72)
-- * Dissatisfaction is equal across all employment types
-- * Company wide intervention urgently needed
-- ============================================

-- CHAPTER 4
-- Q1: Overall attrition count and rate
SELECT Attrition,
    COUNT(*) AS Total_Employees,
    ROUND(COUNT(*) * 100.0 / 1000, 1) AS Percentage
FROM hr_data
GROUP BY Attrition;

-- Q2: Attrition by job satisfaction level
SELECT Job_Satisfaction,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Left_Company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS Attrition_Rate
FROM hr_data
GROUP BY Job_Satisfaction
ORDER BY Job_Satisfaction;

-- Q3: Attrition by years of service
SELECT Years_of_Service,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Left_Company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS Attrition_Rate
FROM hr_data
GROUP BY Years_of_Service
ORDER BY Years_of_Service;

-- ============================================
-- CHAPTER 4: RETENTION & ATTRITION
-- Goal: Understand who is leaving and why
-- ============================================

-- Q1: Overall attrition count and rate
-- Finding: 392 employees left (39.2%) — 3x industry average!
SELECT Attrition,
    COUNT(*) AS Total_Employees,
    ROUND(COUNT(*) * 100.0 / 1000, 1) AS Percentage
FROM hr_data
GROUP BY Attrition;

-- Q2: Are satisfied employees less likely to leave?
-- Finding: CRITICAL! Very dissatisfied = 58.7% attrition
-- Very satisfied = only 25.6% attrition — 2.3x difference!
-- Satisfaction is the #1 driver of attrition!
SELECT Job_Satisfaction,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Left_Company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS Attrition_Rate
FROM hr_data
GROUP BY Job_Satisfaction
ORDER BY Job_Satisfaction;

-- Q3: Does tenure affect attrition?
-- Finding: High attrition across ALL years of service
-- No loyalty curve — even 7 year employees leave at 41.7%!
SELECT Years_of_Service,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Left_Company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS Attrition_Rate
FROM hr_data
GROUP BY Years_of_Service
ORDER BY Years_of_Service;

-- ============================================
-- CHAPTER 4 SUMMARY:
-- * 39.2% attrition rate — 3x industry average
-- * Satisfaction is #1 driver of attrition
-- * Very dissatisfied employees leave at 58.7%
-- * Very satisfied employees leave at only 25.6%
-- * High attrition across ALL years of service
-- * No loyalty curve detected — systemic problem
-- ============================================

-- CHAPTER 5
-- Q1: How many sick days do employees take on average?
SELECT 
    ROUND(AVG(Sick_Days_Taken), 1) AS Avg_Sick_Days,
    MIN(Sick_Days_Taken) AS Min_Sick_Days,
    MAX(Sick_Days_Taken) AS Max_Sick_Days
FROM hr_data;

-- Q2: How much vacation time is unused?
    SELECT
    ROUND(AVG(Vacation_Days_Remaining), 1) AS Avg_Unused_Vacation,
    MIN(Vacation_Days_Remaining) AS Min_Unused,
    MAX(Vacation_Days_Remaining) AS Max_Unused
FROM hr_data;

-- Q3: What percentage of employees are enrolled in benefits?
SELECT Benefits_Enrolled,
    COUNT(*) AS Total_Employees,
    ROUND(COUNT(*) * 100.0 / 1000, 1) AS Percentage
FROM hr_data
GROUP BY Benefits_Enrolled;

-- Q4: Performance score distribution
SELECT 
    CASE 
        WHEN Performance_Score >= 80 THEN 'A - High Performer'
        WHEN Performance_Score >= 60 THEN 'B - Good Performer'
        WHEN Performance_Score >= 40 THEN 'C - Average Performer'
        WHEN Performance_Score >= 20 THEN 'D - Below Average'
        ELSE 'F - Low Performer'
    END AS Performance_Band,
    COUNT(*) AS Total_Employees,
    ROUND(COUNT(*) * 100.0 / 1000, 1) AS Percentage
FROM hr_data
GROUP BY Performance_Band
ORDER BY Performance_Band;

-- Q5: How much training do employees get?
SELECT 
    ROUND(AVG(Training_Hours), 1) AS Avg_Training_Hours,
    MIN(Training_Hours) AS Min_Hours,
    MAX(Training_Hours) AS Max_Hours
FROM hr_data;

-- ============================================
-- CHAPTER 5: WELLNESS & DEVELOPMENT
-- Goal: Understand HR program effectiveness
-- ============================================

-- Q1: Average sick days taken
-- Finding: Avg 1.4 sick days — relatively low
-- Some null values present in data
SELECT 
    ROUND(AVG(Sick_Days_Taken), 1) AS Avg_Sick_Days,
    MIN(Sick_Days_Taken) AS Min_Sick_Days,
    MAX(Sick_Days_Taken) AS Max_Sick_Days
FROM hr_data;

-- Q2: Unused vacation days
-- Finding: Avg 4 unused days — employees not using full vacation
-- May indicate overworked staff or fear of taking time off
SELECT 
    ROUND(AVG(Vacation_Days_Remaining), 1) AS Avg_Unused_Vacation,
    MIN(Vacation_Days_Remaining) AS Min_Unused,
    MAX(Vacation_Days_Remaining) AS Max_Unused
FROM hr_data;

-- Q3: Benefits enrollment rate
-- Finding: Only 42.9% enrolled — 57.1% NOT enrolled!
-- Major gap in HR program engagement
SELECT Benefits_Enrolled,
    COUNT(*) AS Total_Employees,
    ROUND(COUNT(*) * 100.0 / 1000, 1) AS Percentage
FROM hr_data
GROUP BY Benefits_Enrolled;

-- Q4: Performance score distribution
-- Finding: 79.9% are A or B performers — talented workforce!
-- Yet attrition is 39.2% — talented people are leaving!
SELECT 
    CASE 
        WHEN Performance_Score >= 80 THEN 'A - High Performer'
        WHEN Performance_Score >= 60 THEN 'B - Good Performer'
        WHEN Performance_Score >= 40 THEN 'C - Average Performer'
        WHEN Performance_Score >= 20 THEN 'D - Below Average'
        ELSE 'F - Low Performer'
    END AS Performance_Band,
    COUNT(*) AS Total_Employees,
    ROUND(COUNT(*) * 100.0 / 1000, 1) AS Percentage
FROM hr_data
GROUP BY Performance_Band
ORDER BY Performance_Band;

-- Q5: Training hours per employee
-- Finding: Avg 13.7 hours per year — roughly 1 hour per month
-- Low training investment may contribute to dissatisfaction
SELECT 
    ROUND(AVG(Training_Hours), 1) AS Avg_Training_Hours,
    MIN(Training_Hours) AS Min_Hours,
    MAX(Training_Hours) AS Max_Hours
FROM hr_data;

-- ============================================
-- CHAPTER 5 SUMMARY:
-- * Only 42.9% enrolled in benefits — major gap!
-- * 79.9% are high performers yet attrition is 39.2%
-- * Average 13.7 training hours per year — too low
-- * 4 unused vacation days on average
-- * Talented workforce being lost due to poor HR programs
-- ============================================

-- ============================================
-- MASTER SUMMARY: KEY METRICS AT A GLANCE
-- ============================================
SELECT
    COUNT(*) AS Total_Employees,
    ROUND(AVG(Age), 1) AS Avg_Age,
    ROUND(AVG(Salary), 0) AS Avg_Salary,
    ROUND(AVG(Job_Satisfaction), 2) AS Avg_Satisfaction,
    ROUND(AVG(Years_of_Service), 1) AS Avg_Tenure,
    ROUND(AVG(Training_Hours), 1) AS Avg_Training_Hours,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Total_Left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS Attrition_Rate,
    SUM(CASE WHEN Benefits_Enrolled = 'Yes' THEN 1 ELSE 0 END) AS Benefits_Enrolled,
    ROUND(SUM(CASE WHEN Benefits_Enrolled = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS Benefits_Rate
FROM hr_data;

