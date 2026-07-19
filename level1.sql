level 1 ......
SET SQL_SAFE_UPDATES = 0;

-- 1. Update Category 1: Performance
UPDATE Final_Category_Scores 
SET Score = (SELECT SUM(Score * Weight) FROM performance_subfactor) 
WHERE Category_ID = 'C1';

-- 2. Update Category 2: Accessibility
UPDATE Final_Category_Scores 
SET Score = (SELECT SUM(Score * Weight) FROM accessibility_subfactor) 
WHERE Category_ID = 'C2';

-- 3. Update Category 3: Best Practices
UPDATE Final_Category_Scores 
SET Score = (SELECT SUM(Score * Weight) FROM best_practices_subfactor) 
WHERE Category_ID = 'C3';

-- 4. Update Category 4: SEO
UPDATE Final_Category_Scores 
SET Score = (SELECT SUM(Score * Weight) FROM seo_subfactor) 
WHERE Category_ID = 'C4';

-- 5. Update Grand Overall Score (OVR)
UPDATE Final_Category_Scores 
SET Score = (
    SELECT SUM(Score * Weight) 
    FROM (SELECT * FROM Final_Category_Scores) AS temp 
    WHERE Category_ID IN ('C1', 'C2', 'C3', 'C4')
) 
WHERE Category_ID = 'OVR';

-- 6. Automatically assign Status based on the final Score
UPDATE Final_Category_Scores 
SET Status = CASE 
    WHEN Score >= 90 THEN 'Excellent'
    WHEN Score >= 50 AND Score < 90 THEN 'Good'
    ELSE 'Poor' 
END;

SET SQL_SAFE_UPDATES = 1;