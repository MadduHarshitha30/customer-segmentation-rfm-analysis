-- =====================================================
-- CUSTOMER SEGMENTATION USING RFM ANALYSIS
-- Author: Harshitha
-- Tool: MySQL 8
-- =====================================================

-- 1️⃣ Create Database
CREATE DATABASE IF NOT EXISTS retail_project;
USE retail_project;

-- =====================================================
-- 2️⃣ Create Raw Table
-- =====================================================

DROP TABLE IF EXISTS online_retail;

CREATE TABLE online_retail (
    InvoiceNo VARCHAR(20),
    StockCode VARCHAR(20),
    Description TEXT,
    Quantity INT,
    InvoiceDate DATETIME,
    UnitPrice DECIMAL(12,2),
    CustomerID VARCHAR(20),
    Country VARCHAR(50)
);

-- =====================================================
-- 3️⃣ Load CSV Data
-- =====================================================

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/online_retail.csv'
INTO TABLE online_retail
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- =====================================================
-- 4️⃣ Data Cleaning
-- Remove NULL customers and invalid transactions
-- =====================================================

DROP TABLE IF EXISTS online_retail_clean;

CREATE TABLE online_retail_clean AS
SELECT *
FROM online_retail
WHERE CustomerID IS NOT NULL
  AND Quantity > 0
  AND UnitPrice > 0;

-- =====================================================
-- 5️⃣ Create RFM Base Table
-- =====================================================

DROP TABLE IF EXISTS rfm_base;

CREATE TABLE rfm_base AS
SELECT
    CustomerID,
    MAX(InvoiceDate) AS Last_Purchase_Date,
    COUNT(DISTINCT InvoiceNo) AS Frequency,
    SUM(Quantity * UnitPrice) AS Monetary
FROM online_retail_clean
GROUP BY CustomerID;

-- =====================================================
-- 6️⃣ Calculate Recency
-- =====================================================

ALTER TABLE rfm_base ADD Recency INT;

UPDATE rfm_base
SET Recency = DATEDIFF(
    (SELECT MAX(InvoiceDate) FROM online_retail_clean),
    Last_Purchase_Date
);

-- =====================================================
-- 7️⃣ Add R, F, M Scores using Quartiles (NTILE)
-- =====================================================

ALTER TABLE rfm_base
ADD R_Score INT,
ADD F_Score INT,
ADD M_Score INT;

-- Temporary scoring table
CREATE TABLE rfm_scored AS
SELECT
    CustomerID,
    NTILE(4) OVER (ORDER BY Recency DESC) AS R_Score,
    NTILE(4) OVER (ORDER BY Frequency) AS F_Score,
    NTILE(4) OVER (ORDER BY Monetary) AS M_Score
FROM rfm_base;

-- Update original table with scores
UPDATE rfm_base r
JOIN rfm_scored s
ON r.CustomerID = s.CustomerID
SET
    r.R_Score = s.R_Score,
    r.F_Score = s.F_Score,
    r.M_Score = s.M_Score;

DROP TABLE rfm_scored;

-- =====================================================
-- 8️⃣ Create Customer Segments
-- =====================================================

ALTER TABLE rfm_base ADD Customer_Segment VARCHAR(50);

UPDATE rfm_base
SET Customer_Segment =
CASE
    WHEN R_Score >= 4 AND F_Score >= 4 AND M_Score >= 4 THEN 'Champions'
    WHEN R_Score >= 3 AND F_Score >= 3 AND M_Score >= 3 THEN 'Loyal Customers'
    WHEN R_Score >= 4 AND F_Score <= 2 AND M_Score <= 2 THEN 'New Customers'
    WHEN R_Score <= 2 AND F_Score >= 3 AND M_Score >= 3 THEN 'At Risk'
    WHEN R_Score <= 2 AND F_Score <= 2 AND M_Score <= 2 THEN 'Lost Customers'
    ELSE 'Potential'
END;

-- =====================================================
-- 9️⃣ Final Check
-- =====================================================

SELECT Customer_Segment, COUNT(*) AS Customer_Count
FROM rfm_base
GROUP BY Customer_Segment
ORDER BY Customer_Count DESC;
