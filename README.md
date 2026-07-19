 Automated Website Audit Database Engine (SQL)

# Project Overview
This project transforms a static, complex website performance audit spreadsheet into a fully automated, scalable relational SQL database. 

Originally, the audit logic lived in a massive Excel sheet with heavy, nested `=IF()` and `=AVERAGE()` formulas. While Excel is great for prototyping, it is not scalable for a real backend software application. To solve this, I engineered a SQL database engine capable of handling the mathematical heavy lifting. 

To test the logic and calculations, I used actual performance audit data from **WhatsApp Web**.

---

# Database Architecture & Data Flow

The database is built using **22 relational tables** that follow a strict 4-Level hierarchical flow. 

# The "Domino Effect" Flow
The core feature of this database is its automated calculation pipeline. Updating a single raw metric at the bottom triggers a cascade of calculations that updates the entire database upward:

1. Level 3 (Raw Metrics):Raw data (e.g., load speed in milliseconds, number of errors) is inserted into the 17 lowest-level tables. A SQL script converts these raw values into a standardized 0–100 score.
2. Level 2 (Sub-Factors):The database calculates the `AVERAGE()` of the Level 3 scores and passes them up to the 4 Sub-Factor tables (Performance, Accessibility, Best Practices, SEO).
3. Level 1 (Categories):The database multiplies the Level 2 scores by their assigned statistical `Weights` to generate the final Category scores.
4. Level 0 (Overall Score):All Category scores are summed up to generate the Grand Overall Score, and a dynamic Status (Excellent, Good, Poor) is automatically assigned.

---

#  Formula & Logic Explanation

Translating Excel's `IF` statements into SQL required advanced `UPDATE` queries using `CASE`, `GREATEST()`, and `LEAST()` functions. 

Because different metrics are measured differently, the database engine uses **five distinct formulas** to calculate the 0-100 scores. Here is how the SQL logic works:

# 1. "Lower is Better" (e.g., Load Time)
For metrics like Largest Contentful Paint (LCP), a lower number is better. 
* Formula: `(Threshold / Value) * 100`
* SQL Logic: 
  ```sql
  WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL) / CAST(Value AS DECIMAL)) * 100))
Explanation: We divide the target threshold by the actual value. We use LEAST(100, ...) to ensure the score never goes above 100 (even if the website is incredibly fast), and GREATEST(0, ...) to ensure the score never drops below 0.

2. "Higher is Better" (e.g., Contrast Ratio)
For metrics where bigger numbers indicate better performance.

Formula: (Value / Threshold) * 100

SQL Logic:

SQL
WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL) / CAST(Threshold AS DECIMAL)) * 100)
Explanation: We divide the actual value by the target threshold to get the percentage.

3. "Zero is Best" (e.g., Console Errors)
For metrics counting errors, warnings, or issues. The baseline is 100, and points are deducted for every error.

Formula: 100 - (Value * 10)

SQL Logic:

SQL
WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL) * 10))
Explanation: Every error subtracts 10 points from a perfect score of 100. GREATEST(0, ...) ensures that if a site has 15 errors, the score stops at 0 instead of dropping into negative numbers.

4. Boolean Logic (True/False)
For pass/fail checks (e.g., "Uses HTTPS").

SQL Logic:

SQL
WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
Explanation: Standard Boolean assigns 100 points for 'True'. Inverse Boolean assigns 100 points for 'False' (e.g., "Has Vulnerabilities? = False").

📂 Files in this Repository
audit_database.sql - The complete SQL script. This includes the CREATE TABLE schemas, data insertion, and the master UPDATE scripts that trigger the calculations.

Website_Audit.xlsx - The original Excel prototype. You can view this to see the initial complex formulas and architecture that inspired the database design.

🛠️ Tech Stack & Skills Highlighted
Database: MySQL

Key Skills: Relational Database Design, Data Normalization, Advanced Data Manipulation Language (DML), Mathematical SQL Logic, Backend Engineering.

