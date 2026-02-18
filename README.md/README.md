# Customer Segmentation using RFM Analysis (SQL + Power BI)

## 📌 Project Overview

Retail businesses often struggle to identify high-value customers and
design effective retention strategies.

This project applies **RFM (Recency, Frequency, Monetary) analysis** to
segment customers based on purchasing behavior and build a 3-page
interactive dashboard for executive decision-making.

The entire workflow was built using **MySQL for data processing** and
**Power BI for visualization**.

------------------------------------------------------------------------

## 🛠 Tools & Technologies

-   MySQL 8 (Data Cleaning & RFM Calculation)
-   Power BI (Dashboard & Visualization)
-   DAX (KPIs & Measures)

------------------------------------------------------------------------

## 📂 Dataset

Online Retail Dataset\
Source: UCI Machine Learning Repository

The dataset contains transactional data including: - Invoice Number -
Customer ID - Invoice Date - Quantity - Unit Price - Country

------------------------------------------------------------------------

## 🔄 Project Workflow

### 1️⃣ Data Cleaning (SQL)

-   Removed null Customer IDs
-   Removed negative quantities and invalid prices
-   Created a clean transactional dataset

### 2️⃣ RFM Metric Calculation

-   **Recency** → Days since last purchase
-   **Frequency** → Number of unique invoices
-   **Monetary** → Total revenue per customer

### 3️⃣ RFM Scoring

-   Applied quartile ranking using `NTILE(4)`
-   Assigned R_Score, F_Score, M_Score
-   Created customer segments using score combinations

### 4️⃣ Customer Segments Created

-   Champions
-   Loyal Customers
-   Potential Customers
-   New Customers
-   At Risk
-   Lost Customers

### 5️⃣ Dashboard Development (Power BI)

The dashboard consists of three pages:

#### 📊 Page 1 -- Executive Overview

-   Total Customers
-   Total Revenue
-   Champions Revenue
-   Champions Percentage
-   Revenue by Customer Segment
-   Customer Distribution by Segment

#### 📈 Page 2 -- Segmentation Insights

-   Segment comparison matrix
-   Customer distribution visualization
-   Average customer value per segment

#### 📉 Page 3 -- RFM Behavioral Analysis

-   Average Recency, Frequency, Monetary
-   Behavioral comparison across segments

------------------------------------------------------------------------

## 📊 Key Business Insights

-   Champions represent \~21% of customers but contribute the majority
    of total revenue.
-   The Potential segment is the largest group, indicating strong upsell
    opportunity.
-   Revenue is highly concentrated among high-frequency, high-monetary
    customers.
-   At Risk customers show strong historical value but declining recent
    activity.

------------------------------------------------------------------------

## 📁 Repository Structure

Customer-Segmentation-RFM/ │ ├── sql/ │ └── rfm_analysis.sql │ ├──
dashboard/ │ └── Customer_Segmentation.pbix │ ├── images/ │ ├──
page1.png │ ├── page2.png │ └── page3.png │ └── README.md

------------------------------------------------------------------------

## 💡 Why This Project Matters

This project demonstrates my ability to:

-   Perform end-to-end data analysis
-   Transform raw transactional data into actionable insights
-   Apply customer segmentation techniques
-   Build executive-level dashboards
-   Communicate insights clearly

------------------------------------------------------------------------

## 👩‍💻 Author

Harshitha\
Aspiring Data Analyst \| SQL \| Power BI \| Data Visualization
