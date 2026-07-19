-- 1. Update Performance Sub-Factors (Averages from Level 3)
UPDATE performance_subfactor SET Score = (SELECT AVG(Score) FROM lcp) WHERE Sub_Factor_ID = 'P1';
UPDATE performance_subfactor SET Score = (SELECT AVG(Score) FROM tbt) WHERE Sub_Factor_ID = 'P2';
UPDATE performance_subfactor SET Score = (SELECT AVG(Score) FROM cls) WHERE Sub_Factor_ID = 'P3';
UPDATE performance_subfactor SET Score = (SELECT AVG(Score) FROM fcp) WHERE Sub_Factor_ID = 'P4';
UPDATE performance_subfactor SET Score = (SELECT AVG(Score) FROM speed_index) WHERE Sub_Factor_ID = 'P5';

-- 2. Update Accessibility Sub-Factors (Averages from Level 3)
UPDATE accessibility_subfactor SET Score = (SELECT AVG(Score) FROM document_structure) WHERE Sub_Factor_ID = 'A1';
UPDATE accessibility_subfactor SET Score = (SELECT AVG(Score) FROM color_contrast) WHERE Sub_Factor_ID = 'A2';
UPDATE accessibility_subfactor SET Score = (SELECT AVG(Score) FROM image_media) WHERE Sub_Factor_ID = 'A3';
UPDATE accessibility_subfactor SET Score = (SELECT AVG(Score) FROM aria_attributes) WHERE Sub_Factor_ID = 'A4';

-- 3. Update Best Practices Sub-Factors (Averages from Level 3)
UPDATE best_practices_subfactor SET Score = (SELECT AVG(Score) FROM deprecated_apis) WHERE Sub_Factor_ID = 'B1';
UPDATE best_practices_subfactor SET Score = (SELECT AVG(Score) FROM console_health) WHERE Sub_Factor_ID = 'B2';
UPDATE best_practices_subfactor SET Score = (SELECT AVG(Score) FROM image_asset_optimization) WHERE Sub_Factor_ID = 'B3';
UPDATE best_practices_subfactor SET Score = (SELECT AVG(Score) FROM trust_safety) WHERE Sub_Factor_ID = 'B4';

-- 4. Update SEO Sub-Factors (Averages from Level 3)
UPDATE seo_subfactor SET Score = (SELECT AVG(Score) FROM structured_data) WHERE Sub_Factor_ID = 'S1';
UPDATE seo_subfactor SET Score = (SELECT AVG(Score) FROM document_meta_data) WHERE Sub_Factor_ID = 'S2';
UPDATE seo_subfactor SET Score = (SELECT AVG(Score) FROM crawlability_indexing) WHERE Sub_Factor_ID = 'S3';
UPDATE seo_subfactor SET Score = (SELECT AVG(Score) FROM mobile_friendliness) WHERE Sub_Factor_ID = 'S4';





end......



   


