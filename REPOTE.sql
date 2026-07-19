-- 1. Create your specific database
CREATE DATABASE WHATSAPP_WEB_AUDIT_DB;

-- 2. Select it so the tables go to the right place
USE WHATSAPP_WEB_AUDIT_DB;


Final_Category_Scores level-1
CREATE TABLE Final_Category_Scores (           
    Category_ID VARCHAR(10) PRIMARY KEY,
    Category_Name VARCHAR(100) NOT NULL,
    Weight DECIMAL(5,2) NOT NULL,
    Score DECIMAL(5,2),
    Status VARCHAR(50)  
);

INSERT INTO Final_Category_Scores (Category_ID, Category_Name, Weight, Score, Status)
VALUES 
('C1', 'Performance', 0.25, 53.13, 'Poor'),
('C2', 'Accessibility', 0.25, 95.00, 'Excellent'),
('C3', 'Best Practices', 0.25, 95.00, 'Excellent'),
('C4', 'SEO', 0.25, 100.00, 'Excellent')
('OVR', 'Overall Score', 1.00, 85.78, 'Good');

SELECT * FROM Final_Category_Scores;


level-1
CREATE TABLE performance_subfactor (
    Sub_Factor_ID VARCHAR(10) PRIMARY KEY,
    Category_ID VARCHAR(10) NOT NULL,
    Sub_Factor_Name VARCHAR(150) NOT NULL,
    Weight DECIMAL(4,2) NOT NULL,
    Score DECIMAL(5,2)
);

INSERT INTO performance_subfactor (Sub_Factor_ID, Category_ID, Sub_Factor_Name, Weight, Score)
VALUES 
('P1', 'C1', 'Largest Contentful Paint (LCP)', 0.25, 57.09),
('P2', 'C1', 'Total Blocking Time (TBT)', 0.30, 21.03),
('P3', 'C1', 'Cumulative Layout Shift (CLS)', 0.25, 94.00),
('P4', 'C1', 'First Contentful Paint (FCP)', 0.10, 62.29),
('P5', 'C1', 'Speed Index (SI)', 0.10, 28.23);


SELECT * FROM performance_subfactor;



CREATE TABLE accessibility_subfactor (
    Sub_Factor_ID VARCHAR(10) PRIMARY KEY,
    Category_ID VARCHAR(10) NOT NULL,
    Sub_Factor_Name VARCHAR(150) NOT NULL,
    Weight DECIMAL(4,2) NOT NULL,
    Score DECIMAL(5,2)
);

INSERT INTO accessibility_subfactor (Sub_Factor_ID, Category_ID, Sub_Factor_Name, Weight, Score)
VALUES 
('A1', 'C2', 'List Structure (<li> tags)', 0.25, 80.00),
('A2', 'C2', 'Color Contrast', 0.25, 100.00),
('A3', 'C2', 'Image Alt Text', 0.25, 100.00),
('A4', 'C2', 'ARIA Attributes & Roles', 0.25, 100.00);




CREATE TABLE best_practices_subfactor (
    Sub_Factor_ID VARCHAR(10) PRIMARY KEY,
    Category_ID VARCHAR(10) NOT NULL,
    Sub_Factor_Name VARCHAR(150) NOT NULL,
    Weight DECIMAL(4,2) NOT NULL,
    Score DECIMAL(5,2)
);

INSERT INTO best_practices_subfactor (Sub_Factor_ID, Category_ID, Sub_Factor_Name, Weight, Score)
VALUES 
('B1', 'C3', 'Deprecated APIs', 0.25, 96.00),
('B2', 'C3', 'Console Errors', 0.25, 86.00),
('B3', 'C3', 'Image Resolution', 0.25, 98.00),
('B4', 'C3', 'Trust and Safety (CSP)', 0.25, 100.00);

SELECT * FROM best_practices_subfactor;



CREATE TABLE seo_subfactor (
    Sub_Factor_ID VARCHAR(10) PRIMARY KEY,
    Category_ID VARCHAR(10) NOT NULL,
    Sub_Factor_Name VARCHAR(150) NOT NULL,
    Weight DECIMAL(4,2) NOT NULL,
    Score DECIMAL(5,2)
);

INSERT INTO seo_subfactor (Sub_Factor_ID, Category_ID, Sub_Factor_Name, Weight, Score)
VALUES 
('S1', 'C4', 'Structured Data', 0.25, 100.00),
('S2', 'C4', 'Meta Titles & Descriptions', 0.25, 100.00),
('S3', 'C4', 'Crawlability (Robots.txt)', 0.25, 100.00),
('S4', 'C4', 'Mobile Friendliness', 0.25, 100.00);

SELECT * FROM seo_subfactor;




CREATE TABLE lcp (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO lcp (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F1.1', 'P1', 'Render-blocking requests', '110', 'ms', 'Lower', '50', 45.45, '<= 50 ms'),
('F1.2', 'P1', 'LCP load delay', '1', 'text', 'Zero', '0', 90.00, '0'),
('F1.3', 'P1', 'Improve image delivery', '5', 'KiB', 'Zero', '0', 50.00, '0 KiB'),
('F1.4', 'P1', 'Preload LCP image', 'No', 'Boolean', 'Boolean', '-', 100.00, 'Yes'),
('F1.5', 'P1', 'Missing explicit dimensions', '0', 'elements', 'Zero', '0', 100.00, '0 elements');

SELECT * FROM lcp;




CREATE TABLE tbt (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO tbt (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F2.1', 'P2', 'Reduce JS execution time', '5.2', 's', 'Lower', '2.0', 38.46, '<= 2.0 s'),
('F2.2', 'P2', 'Minimize main thread work', '6.6', 's', 'Lower', '2.0', 30.30, '<= 2.0 s'),
('F2.3', 'P2', 'Avoid long main thread tasks', '20', 'tasks', 'Zero', '0', 0.00, '0 tasks'),
('F2.4', 'P2', '3rd parties blocking main', 'True', 'Boolean', 'Boolean_Inverse', 'False', 0.00, 'False'),
('F2.5', 'P2', 'User Timing marks', '55', 'marks', 'Lower', '20', 36.36, '<= 20');

SELECT * FROM tbt;



CREATE TABLE cls (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO cls (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F3.1', 'P3', 'Layout shift culprits', '0', 'shifts', 'Zero', '0', 100.00, '0 shifts'),
('F3.2', 'P3', 'Non-composited animations', '2', 'elements', 'Zero', '0', 80.00, '0 elements'),
('F3.3', 'P3', 'Webfont load shifts', '0', 'fonts', 'Zero', '0', 100.00, '0'),
('F3.4', 'P3', 'Font load visibility', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F3.5', 'P3', 'Forced reflows', '1', 'warning', 'Zero', '0', 90.00, '0 warnings');

SELECT * FROM cls;

CREATE TABLE fcp (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO fcp (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F4.1', 'P4', 'Reduce unused CSS', '159', 'KiB', 'Lower', '50', 31.45, '<= 50 KiB'),
('F4.2', 'P4', 'Time to First Byte (TTFB)', '1', 's', 'Lower', '0.8', 100.00, '<= 0.8 s'),
('F4.3', 'P4', 'Render-blocking resources', '2', 'resources', 'Zero', '0', 80.00, '0'),
('F4.4', 'P4', 'Preconnect to required origins', 'False', 'Boolean', 'Boolean', 'True', 0.00, 'True'),
('F4.5', 'P4', 'Multiple page redirects', '0', 'redirects', 'Zero', '0', 100.00, '0');

SELECT * FROM fcp;

CREATE TABLE speed_index (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO speed_index (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F5.1', 'P5', 'Reduce unused JavaScript', '4551', 'KiB', 'Lower', '500', 10.99, '<= 500 KiB'),
('F5.2', 'P5', 'Enormous network payloads', '6636', 'KiB', 'Lower', '2000', 30.14, '<= 2000 KiB'),
('F5.3', 'P5', 'Legacy JavaScript', '28', 'KiB', 'Zero', '0', 0.00, '0'),
('F5.4', 'P5', 'Minify JavaScript', '0', 'KiB', 'Zero', '0', 100.00, '0 KiB'),
('F5.5', 'P5', 'Static assets with cache', 'False', 'Boolean', 'Boolean', 'True', 0.00, 'True');

SELECT * FROM speed_index;


CREATE TABLE document_structure (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO document_structure (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F1.1', 'A1', 'Lists contain only <li> elements', '10', 'elements', 'Zero', '0', 0.00, '0 elements'),
('F1.2', 'A1', 'Heading elements sequential', '0', 'errors', 'Zero', '0', 100.00, '0 errors'),
('F1.3', 'A1', 'Document has a <title>', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F1.4', 'A1', '<html> has a [lang] attribute', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F1.5', 'A1', '[lang] attributes are valid', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True');

-- A2: Color Contrast
CREATE TABLE color_contrast (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO color_contrast (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F2.1', 'A2', 'Background/foreground contrast', '4.5', 'ratio', 'Higher', '4.5', 100.00, '>= 4.5'),
('F2.2', 'A2', 'Large text contrast ratio', '3', 'ratio', 'Higher', '3', 100.00, '>= 3.0'),
('F2.3', 'A2', 'Incidental text contrast bypass', 'False', 'Boolean', 'Boolean_Inverse', 'False', 100.00, 'False'),
('F2.4', 'A2', '[user-scalable="no"] is used', 'False', 'Boolean', 'Boolean_Inverse', 'False', 100.00, 'False'),
('F2.5', 'A2', 'Max scale is restricted', 'False', 'Boolean', 'Boolean_Inverse', 'False', 100.00, 'False');

-- A3: Image Media
CREATE TABLE image_media (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO image_media (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F3.1', 'A3', 'Images have [alt] attributes', '0', 'elements', 'Zero', '0', 100.00, '0 elements'),
('F3.2', 'A3', '<video> elements have <track>', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F3.3', 'A3', '<object> elements have alt text', '0', 'elements', 'Zero', '0', 100.00, '0 elements'),
('F3.4', 'A3', '<input type="image"> have alt text', '0', 'elements', 'Zero', '0', 100.00, '0 elements'),
('F3.5', 'A3', 'Decorative images hide from ARIA', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True');

-- A4: ARIA Attributes
CREATE TABLE aria_attributes (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO aria_attributes (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F4.1', 'A4', '[aria-*] match their roles', '0', 'errors', 'Zero', '0', 100.00, '0 errors'),
('F4.2', 'A4', '[aria-hidden="true"] on focus', '0', 'elements', 'Zero', '0', 100.00, '0 elements'),
('F4.3', 'A4', 'ARIA IDs are unique', '0', 'elements', 'Zero', '0', 100.00, '0 elements'),
('F4.4', 'A4', 'Roles have required attributes', '0', 'elements', 'Zero', '0', 100.00, '0 elements'),
('F4.5', 'A4', 'ARIA toggle fields have names', '0', 'elements', 'Zero', '0', 100.00, '0 elements');




CREATE TABLE deprecated_apis (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO deprecated_apis (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F1.1', 'B1', 'Uses deprecated APIs', '1', 'warning', 'Zero', '0', 90.00, '0 warnings'),
('F1.2', 'B1', 'Avoids Application Cache', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F1.3', 'B1', 'Avoids WebSQL DB', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F1.4', 'B1', 'Avoids unload event listeners', 'False', 'Boolean', 'Boolean_Inverse', 'False', 100.00, 'False'),
('F1.5', 'B1', 'Avoids legacy JavaScript libraries', '1', 'warning', 'Zero', '0', 90.00, '0 warnings');

SELECT * FROM deprecated_apis;

CREATE TABLE console_health (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO console_health (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F2.1', 'B2', 'Browser errors logged to console', '4', 'errors', 'Zero', '0', 60.00, '0 errors'),
('F2.2', 'B2', 'Issues logged in Chrome DevTools', '2', 'issues', 'Zero', '0', 80.00, '0 issues'),
('F2.3', 'B2', 'Image decode errors', '0', 'errors', 'Zero', '0', 100.00, '0 errors'),
('F2.4', 'B2', 'Font loading failures', '0', 'errors', 'Zero', '0', 100.00, '0 errors'),
('F2.5', 'B2', 'Network request failures (4xx/5xx)', '1', 'error', 'Zero', '0', 90.00, '0 errors');

SELECT * FROM console_health;

CREATE TABLE image_asset_optimization (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO image_asset_optimization (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F3.1', 'B3', 'Serves images with low resolution', '1', 'warning', 'Zero', '0', 90.00, '0 warnings'),
('F3.2', 'B3', 'Images displayed with incorrect aspect ratio', '0', 'elements', 'Zero', '0', 100.00, '0 elements'),
('F3.3', 'B3', 'Avoids requesting the geolocation permission', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F3.4', 'B3', 'Avoids requesting the notification permission', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F3.5', 'B3', 'Allows users to paste into password fields', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True');

SELECT * FROM image_asset_optimization;

CREATE TABLE trust_safety (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO trust_safety (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F4.1', 'B4', 'Ensure CSP is effective against XSS', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F4.2', 'B4', 'Mitigate DOM-based XSS with Trusted Types', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F4.3', 'B4', 'Uses HTTPS', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F4.4', 'B4', 'Links to cross-origin destinations are safe', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F4.5', 'B4', 'Avoids front-end JavaScript vulnerabilities', '0', 'issues', 'Zero', '0', 100.00, '0 issues');

SELECT * FROM trust_safety;



CREATE TABLE structured_data (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO structured_data (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F1.1', 'S1', 'Structured data is valid', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F1.2', 'S1', 'Breadcrumb schema is present', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F1.3', 'S1', 'Organization schema is present', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F1.4', 'S1', 'SearchAction schema is present', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F1.5', 'S1', 'Microdata avoids parse errors', '0', 'errors', 'Zero', '0', 100.00, '0 errors');

SELECT * FROM structured_data;

CREATE TABLE document_meta_data (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO document_meta_data (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F2.1', 'S2', 'Document has a <title> element', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F2.2', 'S2', 'Document has a meta description', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F2.3', 'S2', 'Title length is optimal', '0', 'errors', 'Zero', '0', 100.00, '0 errors'),
('F2.4', 'S2', 'Description length is optimal', '0', 'errors', 'Zero', '0', 100.00, '0 errors'),
('F2.5', 'S2', 'Image elements have [alt] attributes', '0', 'elements', 'Zero', '0', 100.00, '0 elements');

SELECT * FROM document_meta_data;

CREATE TABLE crawlability_indexing (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO crawlability_indexing (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F3.1', 'S3', 'Page has successful HTTP status code', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F3.2', 'S3', 'Page is not blocked from indexing', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F3.3', 'S3', 'robots.txt is valid', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F3.4', 'S3', 'Document has a valid hreflang', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F3.5', 'S3', 'Document avoids plugins (e.g., Flash/Java)', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True');

SELECT * FROM crawlability_indexing;

CREATE TABLE mobile_friendliness (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    Sub_Factor_ID VARCHAR(10) NOT NULL,
    Factor VARCHAR(150) NOT NULL,
    Value VARCHAR(50),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    Threshold VARCHAR(50),
    Score DECIMAL(5,2),
    Good_Range VARCHAR(50)
);

INSERT INTO mobile_friendliness (Factor_ID, Sub_Factor_ID, Factor, Value, Unit, Type, Threshold, Score, Good_Range)
VALUES 
('F4.1', 'S4', 'Has a <meta name="viewport"> tag', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F4.2', 'S4', 'Tap targets are sized appropriately', '100', '%', 'Higher', '100', 100.00, '100%'),
('F4.3', 'S4', 'Content is sized correctly for the viewport', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F4.4', 'S4', 'Viewport scales properly on zoom', 'True', 'Boolean', 'Boolean', 'True', 100.00, 'True'),
('F4.5', 'S4', 'Font sizes are legible', '100', '%', 'Higher', '100', 100.00, '100%');

SELECT * FROM mobile_friendliness;



-- ==========================================
-- LEVEL 4: PERFORMANCE SUGGESTIONS
-- ==========================================
CREATE TABLE performance_suggestions (
    Suggestion_ID VARCHAR(10) PRIMARY KEY,
    Factor_ID VARCHAR(50) NOT NULL,
    Issue VARCHAR(150) NOT NULL,
    Raw_Metric VARCHAR(150),
    Optimization_Suggestion TEXT,
    Est_Dev_Effort VARCHAR(50)
);

INSERT INTO performance_suggestions (Suggestion_ID, Factor_ID, Issue, Raw_Metric, Optimization_Suggestion, Est_Dev_Effort)
VALUES 
('PS-1', 'F5.1', 'Reduce unused JavaScript', '4,551 KiB', 'Code Splitting & Tree-Shaking: Your JS bundles are massive. Configure your bundler (Webpack/Vite) to code-split dynamic imports. Audit third-party scripts and remove unused libraries.', 'High'),
('PS-2', 'F2.1 & F2.2', 'Reduce JS execution time & Minimize main thread work', '5.2s execution / 6.6s main thread', 'Defer & Delegate: Delay the loading of non-critical third-party scripts (like analytics or chat widgets) until after the page loads. Move heavy UI blocking calculations to Web Workers.', 'High'),
('PS-3', 'F5.2', 'Avoid enormous network payloads', '6,636 KiB', 'Compression & Lazy Loading: Implement GZIP or Brotli text compression on your server. Convert all images to WebP/AVIF formats. Implement loading="lazy" on all images and iframes below the fold.', 'Medium'),
('PS-4', 'F4.1', 'Reduce unused CSS', '159 KiB', 'Extract Critical CSS: Use a tool like PurgeCSS to strip dead code from your stylesheets. Inline your "critical" (above-the-fold) CSS directly in the <head> and load the rest asynchronously.', 'Medium'),
('PS-5', 'F3.2', 'Avoid non-composited animations', '2 animated elements', 'GPU Acceleration: You are animating layout properties (like width, height, margin, or top/left), which causes heavy browser repaints. Change your CSS to only animate transform and opacity.', 'Low'),
('PS-6', 'F2.3', 'Avoid long main thread tasks', '20 long tasks', 'Yield to Main Thread: Break up long-running JavaScript functions into smaller, asynchronous tasks using setTimeout or requestAnimationFrame so the browser UI doesn''t freeze.', 'High');


-- ==========================================
-- LEVEL 4: ACCESSIBILITY SUGGESTIONS
-- ==========================================
CREATE TABLE accessibility_suggestions (
    Suggestion_ID VARCHAR(10) PRIMARY KEY,
    Factor_ID VARCHAR(50) NOT NULL,
    Issue VARCHAR(150) NOT NULL,
    Raw_Metric VARCHAR(150),
    Optimization_Suggestion TEXT,
    Est_Dev_Effort VARCHAR(50)
);

INSERT INTO accessibility_suggestions (Suggestion_ID, Factor_ID, Issue, Raw_Metric, Optimization_Suggestion, Est_Dev_Effort)
VALUES 
('AS-1', 'F1.1', 'Lists do not contain only <li> elements', '10 elements', 'Fix List Hierarchy: This is your primary failing audit. Inspect your <ul> and <ol> tags. Screen readers break if a <div>, <a>, or <p> is placed directly inside a list. All content must be wrapped inside an <li> tag.', 'Low'),
('AS-2', 'F2.1 & F2.2', 'Background/Foreground low contrast', '4.5 ratio', 'Adjust Brand Colors: Ensure normal text has a contrast ratio of at least 4.5:1, and large text (18pt+) is 3.0:1 against its background. Use a WCAG contrast checker tool to slightly darken/lighten text colors.', 'Low'),
('AS-3', 'F3.1', 'Image elements lack alt attributes', '0 elements', 'Add Descriptive Text: Screen readers cannot interpret images. Add descriptive alt="description" text to all meaningful <img /> tags. If an image is purely for visual decoration, use alt="" so screen readers know to skip it.', 'Low'),
('AS-4', 'F5.1', 'Form elements missing labels', '0 elements', 'Bind Inputs to Labels: Ensure every <input>, <select>, and <textarea> is explicitly associated with a <label>. This is best done by matching the for attribute on the label to the id of the input field.', 'Medium'),
('AS-5', 'F4.1', '[aria-*] attributes do not match their roles', '0 errors', 'Validate ARIA Usage: Developers often misuse ARIA tags. Ensure you are only using ARIA attributes that are valid for the element''s specific role (e.g., do not use aria-checked on an element unless its role is checkbox, radio, or switch).', 'Medium'),
('AS-6', 'F5.5', 'Controls are not keyboard focusable', '0 elements', 'Enable Keyboard Navigation: Users with motor disabilities navigate using the Tab key. Ensure custom dropdowns, buttons, or interactive <div>s have a tabindex="0" attribute and can be triggered using the Enter or Space keys.', 'High');


-- ==========================================
-- LEVEL 4: BEST PRACTICES SUGGESTIONS
-- ==========================================
CREATE TABLE best_practices_suggestions (
    Suggestion_ID VARCHAR(10) PRIMARY KEY,
    Factor_ID VARCHAR(50) NOT NULL,
    Issue VARCHAR(150) NOT NULL,
    Raw_Metric VARCHAR(150),
    Optimization_Suggestion TEXT,
    Est_Dev_Effort VARCHAR(50)
);

INSERT INTO best_practices_suggestions (Suggestion_ID, Factor_ID, Issue, Raw_Metric, Optimization_Suggestion, Est_Dev_Effort)
VALUES 
('BS-1', 'F1.1', 'Uses deprecated APIs', '1 warning', 'Update Legacy Code: A feature on your page relies on an outdated browser API (like document.write or synchronous XHR). Check the Lighthouse report for the specific API and update it to the modern web standard equivalent.', 'Medium'),
('BS-2', 'F2.1', 'Browser errors logged to console', '4 errors', 'Debug JS Exceptions: Open Chrome DevTools and check the Console tab. Fix unhandled JavaScript exceptions, missing variables, or failing third-party scripts that are breaking execution.', 'Medium'),
('BS-3', 'F2.2', 'Issues logged in Chrome DevTools', '2 issues', 'Resolve DevTools Warnings: These are usually related to SameSite cookie configurations, missing CORS headers, or minor Content Security Policy violations. Check the DevTools "Issues" tab and apply the recommended fixes.', 'Low'),
('BS-4', 'F2.5', 'Network request failures', '1 error', 'Fix Broken Assets: A resource requested by your page (an image, font, or API call) is returning a 404 (Not Found) or 500 (Server Error). Locate the broken URL in the Network tab and update or remove the reference.', 'Low'),
('BS-5', 'F3.1', 'Serves images with low resolution', '1 warning', 'Provide High-DPI Images: An image on your site looks pixelated on high-resolution (Retina) screens. Use the srcset attribute on your <img> tags to serve 2x or 3x resolution variants to devices that support them.', 'Low');


-- ==========================================
-- LEVEL 4: SEO SUGGESTIONS
-- ==========================================
CREATE TABLE seo_suggestions (
    Suggestion_ID VARCHAR(10) PRIMARY KEY,
    Factor_ID VARCHAR(50) NOT NULL,
    Issue VARCHAR(150) NOT NULL,
    Raw_Metric VARCHAR(150),
    Optimization_Suggestion TEXT,
    Est_Dev_Effort VARCHAR(50)
);

INSERT INTO seo_suggestions (Suggestion_ID, Factor_ID, Issue, Raw_Metric, Optimization_Suggestion, Est_Dev_Effort)
VALUES 
('SS-1', 'F5.1', 'Structured data is valid', 'Manual Check', 'Validate JSON-LD: Lighthouse only checks if structured data exists. Run your URLs through Google''s Rich Results Test tool manually to ensure your Schema.org markup (like Articles, Products, or Organizations) is eligible for enhanced search snippets.', 'Medium'),
('SS-2', 'F1.1 & F1.2', 'Meta Titles & Descriptions', 'Passed', 'Optimize for CTR: Ensure content editors keep <title> tags under 60 characters and <meta name="description"> under 160 characters so they do not truncate in Google Search results.', 'Low'),
('SS-3', 'F2.3', 'robots.txt is valid', 'Passed', 'Environment Separation: Maintain strict configuration management. Ensure your staging environments strictly use Disallow: / to prevent indexing test data, while production remains fully open to crawlers.', 'Low'),
('SS-4', 'F4.2', 'Links are crawlable', 'Passed', 'Avoid JS Routing Traps: As you build new features (especially in React/Single Page Apps), ensure all navigation elements use standard <a> tags with an href attribute. Googlebot cannot consistently crawl buttons that rely solely on onClick JavaScript events for routing.', 'Medium'),
('SS-5', 'F3.3', 'Content sized for viewport', 'Passed', 'Prevent Horizontal Scroll: When adding new tables, large images, or complex UI elements, strictly test on mobile devices to ensure they do not break the max-width: 100vw boundary, which causes penalizing horizontal scrolling.', 'Low');





-- 1. Turn off Safe Update Mode
SET SQL_SAFE_UPDATES = 0;

-- 2. Run the Level 3 Performance Score Calculations
UPDATE lcp SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE tbt SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE cls SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE fcp SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE speed_index SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

-- 3. Turn Safe Update Mode back on (keeps your database secure!)
SET SQL_SAFE_UPDATES = 1;

SET SQL_SAFE_UPDATES = 0;

UPDATE document_structure SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE color_contrast SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE image_media SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE aria_attributes SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

SET SQL_SAFE_UPDATES = 1;

SET SQL_SAFE_UPDATES = 0;

UPDATE deprecated_apis SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE console_health SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE image_asset_optimization SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE trust_safety SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

SET SQL_SAFE_UPDATES = 1;

SET SQL_SAFE_UPDATES = 0;

UPDATE structured_data SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE document_meta_data SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE crawlability_indexing SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE mobile_friendliness SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

SET SQL_SAFE_UPDATES = 1;