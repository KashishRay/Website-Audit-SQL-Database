--Before Test the query output is as followed:--

SELECT * FROM Final_Category_Scores;

	Status	Value	Score
	BEFORE TEST	110	45.45
	BEFORE TEST	1	90.00
	BEFORE TEST	5	50.00
	BEFORE TEST	No	0.00
	BEFORE TEST	0	100.00

for testing purpose only
    -- STEP 1: View your CURRENT scores before we change anything
SELECT 'BEFORE TEST' AS Status, Score, Status FROM Final_Category_Scores WHERE Category_ID = 'C1';
SELECT 'BEFORE TEST' AS Status, Value, Score FROM lcp;

-- STEP 2: Let's pretend your website suddenly got very slow. 
-- We will change the LCP Value to a terrible 8000 (8 seconds).
SET SQL_SAFE_UPDATES = 0;
UPDATE lcp SET Value = '8000';

-- STEP 3: Trigger the domino effect! Recalculate Level 3, then Level 2, then Level 1.
-- Recalculate Level 3 (LCP)
UPDATE lcp SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

-- Recalculate Level 2 (Performance Sub-Factor P1)
UPDATE performance_subfactor SET Score = (SELECT AVG(Score) FROM lcp) WHERE Sub_Factor_ID = 'P1';

-- Recalculate Level 1 (Main Performance Category C1)
UPDATE Final_Category_Scores SET Score = (SELECT SUM(Score * Weight) FROM performance_subfactor) WHERE Category_ID = 'C1';

-- Recalculate Level 1 (Grand Overall Score OVR)
UPDATE Final_Category_Scores 
SET Score = (
    SELECT SUM(Score * Weight) 
    FROM (SELECT * FROM Final_Category_Scores) AS temp 
    WHERE Category_ID IN ('C1', 'C2', 'C3', 'C4')
) WHERE Category_ID = 'OVR';

SET SQL_SAFE_UPDATES = 1;

-- STEP 4: View the NEW scores to prove the formulas worked!
SELECT 'AFTER TEST' AS Status, Score, Status FROM Final_Category_Scores WHERE Category_ID = 'C1';
SELECT 'AFTER TEST' AS Status, Value, Score FROM lcp;

--the output is change--
--after running the above query the output is as followed:--
output:
AFTER TEST	8000	0.63
AFTER TEST	8000	0.00
AFTER TEST	8000	0.00
AFTER TEST	8000	0.00
AFTER TEST	8000	0.00





--for back to acurate score..--

SET SQL_SAFE_UPDATES = 0;

-- 1. Put your real LCP value back here! (Replace 1200 with your actual number)
UPDATE lcp SET Value = '1200';

-- 2. Recalculate Level 3 (LCP)
UPDATE lcp SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

-- 3. Recalculate Level 2 (Performance Sub-Factor)
UPDATE performance_subfactor SET Score = (SELECT AVG(Score) FROM lcp) WHERE Sub_Factor_ID = 'P1';

-- 4. Recalculate Level 1 (Performance Category)
UPDATE Final_Category_Scores SET Score = (SELECT SUM(Score * Weight) FROM performance_subfactor) WHERE Category_ID = 'C1';

-- 5. Recalculate Overall Score
UPDATE Final_Category_Scores 
SET Score = (
    SELECT SUM(Score * Weight) 
    FROM (SELECT * FROM Final_Category_Scores) AS temp 
    WHERE Category_ID IN ('C1', 'C2', 'C3', 'C4')
) WHERE Category_ID = 'OVR';

-- 6. Update Status 
UPDATE Final_Category_Scores 
SET Status = CASE 
    WHEN Score >= 90 THEN 'Excellent'
    WHEN Score >= 50 AND Score < 90 THEN 'Good'
    ELSE 'Poor' 
END;

SET SQL_SAFE_UPDATES = 1;

...............for checking the final score after back to accurate score..

-- Check the LCP table to see if your original Value and Score are back
SELECT * FROM lcp;

-- Check the Final Scores to see if your Performance (C1) and Overall (OVR) scores are back up!
SELECT * FROM Final_Category_Scores;.